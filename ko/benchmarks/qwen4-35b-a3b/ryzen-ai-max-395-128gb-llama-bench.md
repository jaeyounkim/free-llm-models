| model                          |       size |     params | backend    | ngl |  fa |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --: | --------------: | -------------------: |
| qwen4exp 35B.A3B Q4_K - Medium |  32.76 GiB |    56.38 B | ROCm       |  99 |   1 |           pp512 |      1209.81 ± 63.11 |
| qwen4exp 35B.A3B Q4_K - Medium |  32.76 GiB |    56.38 B | ROCm       |  99 |   1 |           tg128 |         40.80 ± 1.59 |
| qwen4exp 35B.A3B Q4_K - Medium |  32.76 GiB |    56.38 B | ROCm       |  99 |   1 |   pp512 @ d4096 |      1157.44 ± 24.99 |
| qwen4exp 35B.A3B Q4_K - Medium |  32.76 GiB |    56.38 B | ROCm       |  99 |   1 |   tg128 @ d4096 |         39.67 ± 0.73 |
| qwen4exp 35B.A3B Q4_K - Medium |  32.76 GiB |    56.38 B | ROCm       |  99 |   1 |  pp512 @ d32768 |       750.55 ± 12.27 |
| qwen4exp 35B.A3B Q4_K - Medium |  32.76 GiB |    56.38 B | ROCm       |  99 |   1 |  tg128 @ d32768 |         33.84 ± 0.78 |

build: 7b923e6 (1)
