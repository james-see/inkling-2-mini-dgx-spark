# Inkling 2 Mini on one DGX Spark

A SojuFX-style launcher for the official Thinking Machines Inkling 2 Mini checkpoint with TensorFold and DFlash2. Upstream build, patch, checksum, and readiness logic comes from [MiaAI-Lab](https://github.com/MiaAI-Lab/Inkling-2-Mini-DGX-Spark-TensorFold) at the revision pinned in `scripts/common.sh`; its checkout includes its LICENSE, NOTICE, and credits. The interaction pattern follows [SojuFX Flash-Next](https://github.com/sojufx/sojufx-Qwen3.8-Flash-Next); the model patches do not.

On the Spark:

```bash
cp .env.example .env
./build.sh --checkout-only
DRY_RUN=1 ./start.sh
./build.sh                 # NVIDIA container build + verified weight downloads
./start.sh                 # idempotent; ./start.sh restart restarts only Inkling
python3 scripts/smoke.py
./stop.sh
```

As in SojuFX, `start.sh` copies `.env` (or falls back to `.env.example`) into `.recipe`, forwards arguments unchanged except for protected routing flags, and hands off to upstream. Shell environment overrides still work for tuning, e.g. `CONTEXT=65536 DRY_RUN=1 ./start.sh`. `build.sh` accepts upstream `--rebuild` and `--rehash`.

The test route is fixed at `127.0.0.1:8002/v1`, model `inkling-2-mini`. Defaults are four 256K slots, FP8 KV, stock weights, DFlash2 and vision, greedy sampling and thinking off. The expected serving footprint is not a verified coexistence budget: the wrapper requires at least 40 GiB MemAvailable and keeps the upstream memory check enabled. It never stops `ornith`; schedule a window if memory is tight. The recipe does not change Tailscale or Hermes routing.

## Tailnet access

On `spark-d013`, start with `./start.sh --allowed-host spark-d013.tail5eb1c0.ts.net`. Pass the hostname only, without scheme, port, or `/v1`. After the local smoke test passes, use `tailscale serve --bg --https=8443 http://127.0.0.1:8002` if that HTTPS port is free. This gives `https://spark-d013.tail5eb1c0.ts.net:8443/v1` and leaves the existing HTTPS 443 route untouched. Use Serve, not Funnel. `--allowed-host` validates the HTTP Host header; it is not API-key authentication.

See [benchmark protocol](benchmarks/README.md) before making performance claims or changing the active model.
