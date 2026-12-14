# Benchmark protocol

Current baseline: repository `sojufx/sojufx-Qwen3.8-Flash-Next` at `1443abe`, configured `ornith`. Its published 1/2/4 stream code rates are 153.0/241.4/402.6 tok/s; prose 72.8/103.0/142.6. These are reference results, not measurements from this repo.

On the same Spark, use the same sparkDash version, loopback, prompts, thinking mode, sampling, token cap, context and concurrency. Warm each lane, then alternate model order across three runs of 400 output tokens at c1/c2/c4. Raise Inkling parallelism for c2/c4 only when headroom permits. Report median and range for decode, cold and warm TTFT separately, and whether the output token cap was reached. For quality, score both models on the same held-out coding tasks (pass tests) and tool requests (exact tool and parsed arguments). Save actual settings with results. Do not mix upstream published throughput and local measurements.

No head-to-head result yet.
