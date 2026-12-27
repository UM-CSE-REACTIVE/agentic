#!/usr/bin/env bash
# runners-update — regenerate the `[runners]` and `[embed]` candidate blocks in
# harnessd/runners.toml from FreeLLMAPI's model catalog, expanding `[apis]`
# with any table provider the section doesn't define yet. Every operator-
# maintained line (above the DO NOT EDIT marker, plus pre-existing [apis]
# entries) stays byte-identical.
#
# Usage: runners-update.sh [--reweight]
#   Validation live-probes generated runner entries whose provider has
#   a key (env var set, or keyless); entries failing the probe are
#   commented out with a dated `# DOWN` note (429 counts as responsive:
#   key valid, quota exhausted). Keyless providers are probed without an
#   Authorization header. Entries already carrying a `# lat` timing (or a
#   same-day `# DOWN`) are skipped — the timing stamp is undated, so
#   --reweight is the only path that re-times and re-weights them.
#
# State model for generated runner lines:
#   active    usable now (keyless, or env var set and not probed-down)
#   commented env var unset (setting the key + rerun activates it), or a
#             DOWN verdict (a rerun re-judges and can revive)
#   "# off"   operator pin: comment the line out and append `# off`; it is
#             preserved verbatim and never probed
#
# Catalog: https://api.freellmapi.co/v1/latest (FreeLLMAPI, anonymous GET).
# [apis] is marker-managed like the other sections: entries above the
# marker are operator-maintained and take precedence (a table platform
# already defined there is not regenerated).
set -euo pipefail

REWEIGHT=0
while [ $# -gt 0 ]; do
  case "$1" in
    --reweight) REWEIGHT=1; shift ;;  # full-court weight reprobe (default: only new models weighted)
    *) echo "usage: runners-update.sh [--reweight]" >&2; exit 2 ;;
  esac
done

# default: the runners.toml that ships beside this script in the repo clone;
# export RUNNERS_TOML to target a config installed elsewhere
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RUNNERS_TOML="${RUNNERS_TOML:-$SCRIPT_DIR/runners.toml}"
[ -f "$RUNNERS_TOML" ] || { echo "runners.toml not found beside $0" >&2; exit 1; }

# catalog freshness: conditional GET against the endpoint's version-stamped
# ETag ("monthly-2026.12.15.…"). Body + etag live in a script-owned cache
# (~/.cache/runners-update/): a 304 answer reuses the cached catalog without
# re-downloading ~800 KB, an offline failure falls back to it with a warning.
# Nothing here is manually managed.
CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/runners-update"
CACHE_JSON="$CACHE_DIR/catalog.json"; CACHE_META="$CACHE_DIR/catalog.meta"
mkdir -p "$CACHE_DIR"
rm -f "$CACHE_DIR"/tmp-* 2>/dev/null  # sweep temps leaked by killed runs
HDRS=()
[ -s "$CACHE_META" ] && HDRS+=("-H" "If-None-Match: $(cat "$CACHE_META")")
CATALOG_FILE="$CACHE_DIR/tmp-catalog.$$"
HFILE="$CACHE_DIR/tmp-h.$$"
trap 'rm -f "$CATALOG_FILE" "$HFILE"' EXIT
CODE=$(curl -sS --max-time 60 ${HDRS[@]+"${HDRS[@]}"} -D "$HFILE" -o "$CATALOG_FILE" \
       -w '%{http_code}' https://api.freellmapi.co/v1/latest 2>/dev/null || true)
if [ "$CODE" = "304" ] && [ -s "$CACHE_JSON" ]; then
  cp "$CACHE_JSON" "$CATALOG_FILE"   # unchanged since the last run
  echo "catalog: unchanged (304, cached)"
elif [ "$CODE" = "200" ]; then
  awk 'tolower($1) == "etag:" {sub(/\r$/, "", $2); print $2; exit}' "$HFILE" > "$CACHE_META"
  cp "$CATALOG_FILE" "$CACHE_JSON"
  echo "catalog: fetched (200)"
elif [ -s "$CACHE_JSON" ]; then
  cp "$CACHE_JSON" "$CATALOG_FILE"
  echo "catalog: offline (HTTP $CODE) — using cached" >&2
else
  echo "catalog fetch failed (HTTP $CODE) and no cache exists" >&2
  exit 1
fi

python3 - "$RUNNERS_TOML" "$CATALOG_FILE" "$(date +%F)" "1" "$REWEIGHT" <<'PYEOF'
import json, os, re, socket, sys, tempfile, threading, urllib.error, urllib.request
import random, time as _time
from datetime import date
from statistics import median

runners_path, catalog_path, today, validate, reweight = (sys.argv[1], sys.argv[2],
    sys.argv[3], sys.argv[4] == "1", sys.argv[5] == "1")

# platform, OpenAI-compat base URL (harnessd appends /v1/chat/completions),
# API-key env var ("" = keyless), provenance, probe timeout (s). URLs are the
# freellmapi adapters' BASE_URL constants minus the trailing /v1, so the
# harnessd append reproduces the adapter path exactly. Google carries 60 s:
# its reasoning/Gemma variants take 20-60 s to first byte on a cold route.
# Excluded by policy: native-wire adapters (aihorde, aclide, freeai, jamai,
# moondream, speechify, rime, freetts, cloudflare), paid-only (ainative,
# reka), locked-free (opencode), search/speech-only adapters.
PROVIDERS = [
    ("google",         "https://generativelanguage.googleapis.com/v1beta/openai", "GEMINI_API_KEY", 60),
    ("groq",           "https://api.groq.com/openai",                             "GROQ_API_KEY", 20),
    ("cerebras",       "https://api.cerebras.ai",                                 "CEREBRAS_API_KEY", 20),
    ("mistral",        "https://api.mistral.ai",                                  "MISTRAL_API_KEY", 20),
    ("nvidia",         "https://integrate.api.nvidia.com",                        "NVIDIA_API_KEY", 20),
    ("openrouter",     "https://openrouter.ai/api",                               "OPENROUTER_API_KEY", 20),
    ("huggingface",    "https://router.huggingface.co",                           "HUGGINGFACE_API_KEY", 20),
    ("electronhub",    "https://api.electronhub.ai",                              "ELECTRONHUB_API_KEY", 20),
    ("inferbase",      "https://api.inferbase.ai",                                "INFERBASE_API_KEY", 20),
    ("airforce",       "https://api.airforce",                                    "AIRFORCE_API_KEY", 20),
    ("cohere",         "https://api.cohere.ai/compatibility",                     "COHERE_API_KEY", 20),
    ("dreamprompting", "https://dreamprompting.com/api",                          "DREAMPROMPTING_API_KEY", 20),
    ("modelscope",     "https://api-inference.modelscope.cn",                     "MODELSCOPE_API_KEY", 20),
    ("waterfall",      "https://api.getwaterfall.org",                            "WATERFALL_API_KEY", 20),
    ("kenari",         "https://kenari.id",                                       "KENARI_API_KEY", 20),
    ("router9",        "https://api.router9.com",                                 "ROUTER9_API_KEY", 20),
    ("routeway",       "https://api.routeway.ai",                                 "ROUTEWAY_API_KEY", 20),
    ("sealion",        "https://api.sea-lion.ai",                                 "SEALION_API_KEY", 20),
    ("septor",         "https://api.septorlabs.com",                              "SEPTOR_API_KEY", 20),
    ("aion",           "https://api.aionlabs.ai",                                 "AION_API_KEY", 20),
    ("requesty",       "https://router.requesty.ai",                              "REQUESTY_API_KEY", 20),
    ("agnes",          "https://apihub.agnes-ai.com",                             "AGNES_API_KEY", 20),
    ("llmtr",          "https://llmtr.com",                                       "LLMTR_API_KEY", 20),
    ("blockrun",       "https://api.blockrun.ai",                                 "BLOCKRUN_API_KEY", 20),
    ("blaze",          "https://api.blazeapi.org/paid",                           "BLAZE_API_KEY", 20),
    ("bazaarlink",     "https://bazaarlink.ai/api",                               "BAZAARLINK_API_KEY", 20),
    ("kiosapi",        "https://api.kiosapi.id",                                  "KIOSAPI_API_KEY", 20),
    ("novai",          "https://aiapi-pro.com",                                   "NOVAI_API_KEY", 20),
    ("unorouter",      "https://api.unorouter.com",                               "UNOROUTER_API_KEY", 20),
    ("radeon",         "https://developer.amd.com.cn/radeon/api",                 "RADEON_API_KEY", 20),
    ("clod",           "https://api.clod.io",                                     "CLOD_API_KEY", 20),
    ("logfare",        "https://logfare.ai",                                      "LOGFARE_API_KEY", 20),
    ("gizmo",          "https://api.gizmoplatforms.com/api",                      "GIZMO_API_KEY", 20),
    ("plugsky",        "https://plugsky.com",                                     "PLUGSKY_API_KEY", 20),
    ("simplellm",      "https://api.simplellm.eu",                                "SIMPLELLM_API_KEY", 20),
    ("xkiro",          "https://api.xkiro.com",                                   "XKIRO_API_KEY", 20),
    ("typhoon",        "https://api.opentyphoon.ai",                              "TYPHOON_API_KEY", 20),
    ("pollinations",   "https://gen.pollinations.ai",                             "POLLINATIONS_API_KEY", 20),
    ("nabh",           "https://api.nabh.cloud",                                  "NABH_API_KEY", 20),
    ("freemodel",      "https://freemodel.in",                                    "FREEMODEL_API_KEY", 20),
    ("freeinference",  "https://freeinference.org",                               "FREEINFERENCE_API_KEY", 20),
    ("powertokens",    "https://api.powertokens.ai",                              "POWERTOKENS_API_KEY", 20),
    ("zro",            "https://zro.moonmath.ai",                                 "ZRO_API_KEY", 20),
    ("kilo",           "https://api.kilo.ai/api/gateway",                         "", 20),
    ("ovh",            "https://oai.endpoints.kepler.ai.cloud.ovh.net",           "", 20),
]
PROV = {r[0]: (r[1], r[2], r[3]) for r in PROVIDERS}

MARKER_RE = re.compile(r"^### DO NOT EDIT, AUTOGENERATED (\d{4}-\d{2}-\d{2}) ###$")
# non-chat rows the catalog keeps in its text-models array; harnessd only
# speaks chat/completions
NONCHAT_RE = re.compile(r"tts|live|embed|robotics|image|speech|whisper|transcribe", re.I)
ENTRY_RE = re.compile(r"\{\s*api = \"([^\"]+)\", model = \"([^\"]+)\"")
DOWN_RE = re.compile(r"\s*# DOWN \d{4}-\d{2}-\d{2}: .*$")

catalog = json.load(open(catalog_path))

def has_key(platform):
    env = PROV[platform][1]
    return env == "" or bool(os.environ.get(env))

def runner_lines():
    out = []
    for platform, url, env, _t in PROVIDERS:
        models = [m for m in catalog.get("models", [])
                  if m.get("platform") == platform and m.get("enabled", True)
                  and not NONCHAT_RE.search(m.get("modelId", ""))]
        if not models:
            continue
        out.append("")
        out.append(f"# {platform} · key: {env or '(keyless)'}")
        for m in models:
            out.append(f'    {{ api = "{platform}", model = "{m["modelId"]}", weight = 0.1 }},')
    return out

def embed_lines():
    out = []
    for e in catalog.get("embeddings", []):
        if e.get("platform") not in PROV or not e.get("enabled", True):
            continue
        dim = e.get("dimensions")
        if not dim:  # a wrong dim breaks the vector index silently — omit instead
            continue
        # stays commented: an [embed] table admits one api/model/dim triple
        out.append(f'# api = "{e["platform"]}", model = "{e["modelId"]}", dim = {dim}')
    return out

LAT_RE = re.compile(r"# lat ((?:[a-z]{2}=[\d.]+ ?)+)")

def lat_parse(ln):
    """Per-model timing cache from the line's `# lat wd=… we=…` comment."""
    m = LAT_RE.search(ln)
    return {b: float(v) for b, v in re.findall(r"([a-z]{2})=([\d.]+)", m.group(1))} if m else {}

def off_pins(old_body):
    pins = {}
    for ln in old_body:
        m = ENTRY_RE.search(ln)
        if m and "# off" in ln:
            pins[(m.group(1), m.group(2))] = ln
    return pins

def splice(text, section, generated, entry_re):
    """Return (new_text, n_entries, n_active)."""
    lines = text.split("\n")
    if section == "runners":
        # runners is a root-table key, not a [runners] header — the region
        # runs from start of file to the first [table] header ([apis])
        bounds = (0, next((i for i, ln in enumerate(lines) if ln.startswith("[")), len(lines)))
    else:
        starts = [i for i, ln in enumerate(lines) if ln.strip() == f"[{section}]"]
        if not starts:
            print(f"[{section}]: section not found, skipped", file=sys.stderr)
            return text, 0, 0
        s = starts[0]
        bounds = (s + 1, next((i for i in range(s + 1, len(lines)) if lines[i].startswith("[")), len(lines)))
    s, e = bounds
    body = lines[s:e]
    mi = next((i for i, ln in enumerate(body) if MARKER_RE.match(ln)), None)
    pins = off_pins(body) if mi is not None else {}
    # timing cache + weight carry-over: harvested from the generated block,
    # carried across the regeneration splice so per-model EWMA buckets and
    # A-Res weights survive catalog refreshes
    lat_map = {}
    weight_map = {}
    if mi is not None:
        for ln in body[mi + 1:]:
            m = ENTRY_RE.search(ln)
            if not m:
                continue
            lat = LAT_RE.search(ln)
            if lat:
                lat_map[(m.group(1), m.group(2))] = lat.group(0)
            wm = re.search(r"weight = ([0-9.]+)", ln)
            if wm:
                weight_map[(m.group(1), m.group(2))] = wm.group(1)
    block = [f"# usable entries are active; to pin one off, comment it out and append \"# off\""]
    for ln in generated:
        m = ENTRY_RE.search(ln)
        if m:
            pin = pins.pop((m.group(1), m.group(2)), None)
            if pin is not None:
                block.append(pin)  # operator-pinned: verbatim, never probed
                continue
            if not ln.startswith("#") and section == "runners" and not has_key(m.group(1)):
                ln = "#" + ln  # no key: inactive until the env var exists
            key2 = (m.group(1), m.group(2))
            if section == "runners":
                carried = lat_map.pop(key2, None)
                if carried:
                    ln = ln + "  " + carried
                cached_w = weight_map.pop(key2, None)
                if cached_w:
                    ln = re.sub(r"weight = [0-9.]+", f"weight = {cached_w}", ln, count=1)
        block.append(ln)
    new_body = (body if mi is None else body[:mi]) + \
               [f"### DO NOT EDIT, AUTOGENERATED {today} ###"] + block + [""]
    lines[s:e] = new_body
    entries = [ln for ln in block if entry_re.search(ln) and "# off" not in ln]
    return "\n".join(lines), len(entries), sum(1 for ln in entries if not ln.lstrip().startswith("#"))

def section_body(lines, header):
    starts = [i for i, ln in enumerate(lines) if ln.strip() == f"[{header}]"]
    if not starts:
        return []
    s = starts[0]
    e = next((i for i in range(s + 1, len(lines)) if lines[i].startswith("[")), len(lines))
    return lines[s + 1:e]

def apis_splice(text):
    """Marker-managed [apis]: operator entries above the marker stay;
    below it the table's catalog-active providers regenerate each run."""
    lines = text.split("\n")
    starts = [i for i, ln in enumerate(lines) if ln.strip() == "[apis]"]
    if not starts:
        print("[apis]: section not found, skipped", file=sys.stderr)
        return text, 0
    s = starts[0]
    e = next((i for i in range(s + 1, len(lines)) if lines[i].startswith("[")), len(lines))
    body = lines[s + 1:e]
    mi = next((i for i, ln in enumerate(body) if MARKER_RE.match(ln)), None)
    if mi is None:
        # migration: a pre-marker legacy group emitted by an earlier version
        # (its banner names this script) is script state, not operator state
        legacy = next((i for i, ln in enumerate(body)
                       if ln.startswith("# --- added by runners-update.sh")), None)
        manual = body if legacy is None else body[:legacy]
    else:
        manual = body[:mi]
    existing = {m.group(1) for ln in manual
                if (m := re.match(r"\s*([A-Za-z0-9_]+)\s*=\s*\{", ln))}
    chat_platforms = {m.get("platform") for m in catalog.get("models", [])
                      if m.get("enabled", True) and not NONCHAT_RE.search(m.get("modelId", ""))}
    add = [r for r in PROVIDERS
           if r[0] in chat_platforms and r[0] not in existing and r[0] in PROV]
    block = []
    for platform, url, env, _t in add:
        block.append(f'{platform} = {{ url = "{url}", key = "{env}" }}')
    new_body = manual + [f"### DO NOT EDIT, AUTOGENERATED {today} ###"] + block + [""]
    lines[s + 1:e] = new_body
    return "\n".join(lines), len(add)

text = open(runners_path).read()
# pre-run state for the final report: providers defined in [apis], and the
# platforms already present in the generated [runners] block (below its marker
# in the root region)
old_lines = text.split("\n")
old_apis = {m.group(1) for ln in section_body(old_lines, "apis")
            if (m := re.match(r"\s*([A-Za-z0-9_]+)\s*=\s*\{", ln))}
_rfirst = next((i for i, ln in enumerate(old_lines) if ln.startswith("[")), len(old_lines))
_rmi = max((i for i, ln in enumerate(old_lines[:_rfirst]) if MARKER_RE.match(ln)), default=None)
old_runner_platforms = ({m.group(1) for ln in old_lines[_rmi + 1:_rfirst]
                         if (m := ENTRY_RE.search(ln))}
                        if _rmi is not None else set())
text, n_apis = apis_splice(text)
text, n_runners, n_active = splice(text, "runners", runner_lines(), ENTRY_RE)
text, n_embed, _ = splice(text, "embed", embed_lines(), re.compile(r"^# api = "))

probed = downed = 0
if validate:
    # collect active work items grouped by provider (same verdict logic as
    # before; only the scheduling around the probe call changes)
    lines = text.split("\n")
    in_gen = False
    work = {}          # provider -> [(line_idx, model)]
    item_key = {}      # line_idx -> bearer key ("" = keyless)
    n_cached = 0
    for i, ln in enumerate(lines):
        if MARKER_RE.match(ln):
            in_gen = True
            continue
        if not in_gen:
            continue
        if ln.startswith("["):
            in_gen = False
            continue
        if "# off" in ln:
            continue  # operator pin: never probed
        if not reweight:
            # verdict cache: ANY `# lat` comment is trusted as current
            # regardless of age — the timing stamp is undated, so entries
            # carrying one are never re-probed and timings go stale
            # silently; --reweight is the only refresh path. Recovery from
            # a DOWN dated before today stays automatic (its note is dated).
            if "# lat" in ln:
                n_cached += 1
                continue
            dmd = re.search(r"# DOWN (\d{4}-\d{2}-\d{2}):", ln)
            if dmd and dmd.group(1) == today:
                n_cached += 1
                continue
        m = ENTRY_RE.search(ln)
        if not m or m.group(1) not in PROV:
            continue
        api, model = m.group(1), m.group(2)
        _url, env, _pt = PROV[api]
        key = "" if env == "" else os.environ.get(env, "")
        if env != "" and not key:
            continue  # no key is never evidence a model is down
        if ln.lstrip().startswith("#") and "# DOWN" not in ln:
            continue  # embed candidates stay commented; nothing else qualifies
        work.setdefault(api, []).append((i, model))
        item_key[i] = key

    # per-provider probe spacing from the catalog's published per-model rpm:
    # the quota pool is per key, so the most constrained model bounds it
    prov_rpm = {}
    model_rpd = {}   # per-model daily capacity, published per catalog row
    for m in catalog.get("models", []):
        p = m.get("platform")
        rpm = (m.get("limits") or {}).get("rpm")
        if p in PROV and rpm:
            prov_rpm[p] = min(prov_rpm.get(p, rpm), rpm)
        rpd = (m.get("limits") or {}).get("rpd")
        if p in PROV and rpd:
            model_rpd[(p, m.get("modelId"))] = rpd

    def provider_gap(p, last):
        rpm = prov_rpm.get(p)
        if rpm:
            return max(60.0 / rpm, 2.0)
        # unpublished limits: conservative 20 s-mean tail when this is the
        # only provider left (empirically grounded, see plan); otherwise a
        # small default gap — 2026-12-13 runs showed zero 429s unspaced
        return random.uniform(10.0, 30.0) if last else 2.0

    pending = {p: list(items) for p, items in work.items()}
    next_avail = {}       # provider -> monotonic time its gap ends
    results = {}          # line_idx -> (status, latency_s)
    state = threading.Lock()
    out_lock = threading.Lock()
    total = sum(len(v) for v in work.values())
    with out_lock:
        print(f"probing {total} models across {len(work)} providers "
              + f"(workers: {min(len(work), 8)})", flush=True)

    def worker():
        while True:
            with state:
                if not pending:
                    return
                avail = [p for p in pending
                         if pending[p] and _time.monotonic() >= next_avail.get(p, 0.0)]
                if not avail:
                    earliest = min(next_avail.get(p, 0.0) for p in pending if pending[p])
                    wait = min(max(earliest - _time.monotonic(), 0.05), 1.0)
                else:
                    wait = 0.0
                    p = random.choice(avail)  # random draw spaces same-provider probes
                    idx, model = pending[p].pop(0)
                    if not pending[p]:
                        del pending[p]
                    remaining = [q for q in pending if pending[q]]
                    last = len(remaining) == 1 and p in remaining
                    next_avail[p] = _time.monotonic() + provider_gap(p, last)
            if wait:
                _time.sleep(wait)
                continue
            url, _env, probe_timeout = PROV[p]
            with out_lock:
                print(f"→ {p}/{model}", flush=True)
            key = item_key[idx]
            headers = {"Content-Type": "application/json"}
            if key:
                headers["Authorization"] = f"Bearer {key}"

            def probe(url=url, model=model, key=key, headers=headers, timeout=probe_timeout):
                req = urllib.request.Request(url + "/v1/chat/completions", method="POST",
                    data=json.dumps({"model": model,
                                     "messages": [{"role": "user", "content": "ping"}],
                                     "max_tokens": 1}).encode(),
                    headers=headers)
                try:
                    urllib.request.urlopen(req, timeout=timeout)
                    return 200
                except urllib.error.HTTPError as ex:
                    return ex.code
                except (socket.timeout, TimeoutError):
                    return "timeout"
                except urllib.error.URLError as ex:
                    if isinstance(getattr(ex, "reason", None), (socket.timeout, TimeoutError)):
                        return "timeout"
                    return "conn-error"

            t0 = _time.monotonic()
            try:
                status = probe()
                if status == "timeout":
                    # the first hit may be a cold start; retry judges the warm route
                    status = probe()
            except Exception:
                status = "conn-error"  # a worker must never die holding its item
            latency = _time.monotonic() - t0
            with out_lock:
                mark = "ok" if status in (200, 429) else "DOWN"
                print(f"← {p}/{model} {status} {mark} {latency:.2f}s", flush=True)
            with state:
                results[idx] = (status, latency)

    threads = [threading.Thread(target=worker, daemon=True) for _ in range(min(len(work), 8))]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    probed = len(results)

    # timing cache + responsiveness weights. Every probe updates the per-model
    # EWMA in the current time bucket (wd=Mon-Fri, we=Sat/Sun, α=0.75); weights
    # are recomputed only for new models, or for all on --reweight — a weekend
    # reweight and a business-hours reweight keep separate buckets, so neither
    # regime's numbers clobber the other's.
    bucket = "we" if date.today().weekday() >= 5 else "wd"
    ewma, is_new = {}, {}
    for idx, (status, latency) in results.items():
        if status not in (200, 429):
            continue
        old = lat_parse(lines[idx])
        ewma[idx] = 0.75 * latency + 0.25 * old[bucket] if bucket in old else latency
        is_new[idx] = "# lat" not in lines[idx]  # first timing: needs a weight
    weighted_idx = [i for i in ewma if is_new[i] or reweight]
    # daily-quota factor: a model whose published rpd is small relative to the
    # weighted set's median burns its day early and should carry less traffic;
    # unpublished rpd is neutral (we cannot know) — empirically the dominant
    # constraint (InferBase rpd email, google's 20/day)
    item_api = {idx: api for api, items in work.items() for idx, _m in items}
    item_model = {idx: mdl for _a, items in work.items() for idx, mdl in items}
    rpds = [model_rpd[(item_api[i], item_model[i])] for i in weighted_idx
            if (item_api[i], item_model[i]) in model_rpd]
    rpd_ref = median(rpds) if rpds else None
    def quota_w(i):
        r = model_rpd.get((item_api[i], item_model[i]))
        if not r or not rpd_ref:
            return 1.0
        return max(0.25, min(2.0, r / rpd_ref))
    t_med = median([ewma[i] for i in weighted_idx]) if weighted_idx else None
    weighted_set = set(weighted_idx)
    for idx, (status, latency) in results.items():
        ln = lines[idx]
        old = lat_parse(ln)
        if status in (200, 429):
            base = LAT_RE.sub("", DOWN_RE.sub("", ln)).rstrip()
            pairs = dict(old)
            pairs[bucket] = round(ewma[idx], 2)
            base = base + "  # lat " + " ".join(f"{b}={pairs[b]:.2f}" for b in sorted(pairs))
            if idx in weighted_set and t_med:
                w = max(0.02, min(0.4, 0.1 * (t_med / ewma[idx]) ** 0.5 * quota_w(idx)))
                base = re.sub(r"weight = [0-9.]+", f"weight = {w:.2f}", base)
            lines[idx] = base
        else:
            base = LAT_RE.sub("", DOWN_RE.sub("", ln)).rstrip()  # a DOWN verdict carries no timing
            if not base.lstrip().startswith("#"):
                base = "#" + base
            lines[idx] = base + f"  # DOWN {today}: {status}"
            downed += 1
    text = "\n".join(lines)

if text != open(runners_path).read():
    mode = os.stat(runners_path).st_mode & 0o777
    fd, tmp = tempfile.mkstemp(dir=os.path.dirname(runners_path))
    with os.fdopen(fd, "w") as f:
        f.write(text if text.endswith("\n") else text + "\n")
    os.chmod(tmp, mode)  # mkstemp is 0600; keep the operator's file mode
    os.replace(tmp, runners_path)

print(f"[apis]: +{n_apis} · [runners]: {n_runners} candidates, {n_active} active · "
      + f"catalog {catalog.get('version', '?')}"
      + f" · [embed]: {n_embed} candidates"
      + (f" · validate: {probed} probed ({n_cached} carried), {downed} down" if validate else ""),
      flush=True)
if validate and ewma:
    if t_med:
        print(f"weights: bucket {bucket} · t_med {t_med:.2f}s · "
              + f"weighted {len(weighted_set)}/{len(ewma)} "
              + f"(new {sum(is_new[i] for i in weighted_set)} · reweight {sum(not is_new[i] for i in weighted_set)}) "
              + f"· carried {len(ewma) - len(weighted_set)}", flush=True)
    else:
        print(f"weights: bucket {bucket} · carried {len(ewma)} (nothing to weight; "
              + "use --reweight for a full-court reprobe)")

# final report vs the fresh catalog
catalog_platforms = {m.get("platform") for m in catalog.get("models", [])}
stale = sorted(p for p in old_apis
               if p in PROV and p not in catalog_platforms)
if stale:
    print("no longer available: " + ", ".join(stale))
new_lines = text.split("\n")
_nrfirst = next((i for i, ln in enumerate(new_lines) if ln.startswith("[")), len(new_lines))
_nrmi = max((i for i, ln in enumerate(new_lines[:_nrfirst]) if MARKER_RE.match(ln)), default=None)
new_platforms = {}
for ln in new_lines[_nrmi + 1 if _nrmi is not None else 0:_nrfirst]:
    m = ENTRY_RE.search(ln)
    if m:
        new_platforms[m.group(1)] = new_platforms.get(m.group(1), 0) + 1
added = sorted(p for p in new_platforms if p not in old_runner_platforms)
if added:
    print("new in [runners]: " + ", ".join(f"{p} ({new_platforms[p]})" for p in added))
PYEOF
