# harnessd

Your back end lives here — the HTTP harness and its SQLite database
that your front end talks to. Tutorial back-end work and the back-end
half of every assignment branch are built in this directory.

`harnessd` runs on the Ubuntu server; see the course's server setup
guide for provisioning, and the assignment specs for what each
assignment adds.

- `selfsigned.cnf` — OpenSSL configuration for generating the server's
  self-signed HTTPS certificate. Replace `YOUR_SERVER_IP` in
  `subjectAltName` with your server's IP before running the
  `openssl req` command from the tutorial.
- `runners.toml` — the LLM runner configuration the harness loads. A
  runner's configuration includes its base URL, the environment
  variable holding its API key, and the models it serves.
- `runners-update.sh` — refreshes `runners.toml` from the FreeLLMAPI
  model catalog (adds providers and models, probes them, comments out
  the unresponsive ones). Export your providers' API keys, then run it from
  this directory.
