# .agents/ — the coding agent's configuration

The files in this directory are read by your coding agent. They are
part of the course workflow — **do not remove or rename them**.

```
agentic/
├── README.md            ← you are here
├── AGENTS-EXEC.md       the verified-execution protocol. The /exec command
│                        loads it; otherwise, the agent only writes code but
│                        never builds, runs, tests, and validates it.
├── AGENTS-VOICE.md      the prose register your agent follows when it
│                        writes the design documents and wiki pages.
├── skills/              you never invoked the following directly
    ├── comprehension/   the EGM naive-reader auditor persona: part of /grill
    ├── design-critic/   the EGM hostile risk auditor persona: part of /grill
    │                    You adjudicate its findings; recorded to `plans/reports/`.
    └── {go,py,rs,ts,kotlin,swift}-style/  
                         the style guides your agent loads before writing 
                         or reviewing code in each language.
```
