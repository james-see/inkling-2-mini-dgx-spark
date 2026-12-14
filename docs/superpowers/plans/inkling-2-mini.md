# Inkling 2 Mini Implementation Plan

> **For agentic workers:** Use the executing-plans skill. Check each task before moving on.

**Goal:** A SojuFX-style launcher for official Inkling 2 Mini on one Spark.

**Architecture:** Fetch the immutable MiaAI recipe into `.recipe`, copy the selected environment file, and delegate to its prepare/start/stop scripts. The wrapper protects the production bind/port/container and keeps the upstream memory check enabled.

**Tech stack:** Bash, Git, Docker, TensorFold, DFlash2, Python stdlib smoke test.

## Global constraints

Keep `ornith` untouched. Use official checkpoint only. Default to loopback 8002 and one 32K slot. Do not publish weights or `.env`. Do not start a model without proven memory headroom.

- [ ] Build: pin `fa47a7e065de169688586a31c24e97284dd3bedd`, fetch to `.recipe`, verify exact HEAD, then delegate to `scripts/prepare.sh`. `./build.sh --checkout-only` must work without Docker.
- [ ] Start/stop: copy `.env` or `.env.example`, preserve `restart`, `DRY_RUN=1` and normal serve flags; exclude routing overrides. Check `bash -n` and run the real upstream dry run on the Spark.
- [ ] Smoke: check `/v1/models`, then deterministic chat, valid JSON and a forced harmless tool call; run against a local HTTP fixture before a live server exists.
- [ ] Live benchmark: only with approved headroom or a maintenance window, run the smoke check, then compare same-prompt sparkDash runs (code/prose at c1/c2/c4, 400 tokens, three warmed replicates). Record quality and throughput separately. No automatic cutover.
