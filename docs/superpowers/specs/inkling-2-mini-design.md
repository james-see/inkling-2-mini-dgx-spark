# Inkling 2 Mini on one DGX Spark

Build a standalone recipe for `james-see/inkling-2-mini-dgx-spark`, using the SojuFX Flash-Next recipe's build/start layout and MiaAI-Lab's Inkling-specific TensorFold implementation. Preserve upstream licensing and credits. Do not copy the Flash-Next model patches.

## Pinned inputs

| Role | Repository | Revision |
|---|---|---|
| Upstream recipe | `MiaAI-Lab/Inkling-2-Mini-DGX-Spark-TensorFold` | `fa47a7e065de169688586a31c24e97284dd3bedd` |
| Official checkpoint | `thinkingmachines/Inkling-2-Mini` | `7a67ae2314b44ef05c87fd1d4d311c58aaeb18f6` |
| Draft model | `incoai/Inkling-2-Mini-DFlash2` | `4f9088ea66c21f2b99ed657d1941c306b03e84d2` |

## Serving and verification

- Separate build and start entry points, `.env.example`, dry run, and smoke checks. Bind the experimental OpenAI-compatible server to loopback port 8002; no Tailscale or Hermes routing changes.
- Check the model ID, basic chat, structured output, and a harmless tool call. Treat a model-list response as connectivity only, not proof of working inference.
- Keep `ornith` running. Check headroom before a launch; the Spark had 28 GiB available with the current service running. If safe coexistence cannot be demonstrated, stop before launching and ask for a maintenance window.
- Compare official Mini against the live Flash-Next baseline with identical prompt sets, sampling controls, output limits, and concurrency. Report first-token latency, decode throughput, tool-call correctness and task completion separately. Do not present published numbers from different harnesses as head-to-head results.
- No production cutover without reviewed results. No model weights, credentials, or host-specific secrets in Git.
