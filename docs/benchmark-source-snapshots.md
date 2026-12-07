# Benchmark source snapshots

The sources below are stored under the local `datasets/` directory, which the
repository excludes from Git. The pinned revisions identify the checked-out
inputs and their upstream license information.

| Dataset | Local path | Upstream revision and scope |
| --- | --- | --- |
| SV-COMP | `datasets/sv-benchmarks/` | [`2e1723f`](https://github.com/sosy-lab/sv-benchmarks/tree/2e1723fde6aa65a250dcb677efa45edaa4b6b631), the seven C directories named by `c/MemSafety-Heap.set` plus `c/properties`. Task YAML files retain upstream verdicts. |
| Toyota ITC | `datasets/itc-benchmarks/` | [`7bfb56a`](https://github.com/regehr/itc-benchmarks/tree/7bfb56a941dd030e302be4cd775eddd4a4decd17), the full C and C++ corpus with support files, documentation, and `COPYING`. |
| Qt Safe Coder lifetime fixtures | `datasets/qt-safe-coder-lifetime/` | [`c26efcd`](https://github.com/unseon/qt-safe-coder/tree/c26efcde1b3e658159d9bb315f75949ed1f8fd1b/examples/lifetime-comparison), ten C++ fixtures and their paired IR files, copied with the upstream license. |

The SV-COMP memory-safety properties cover different kinds of errors. Use the
individual task properties and expected verdicts when selecting inputs for a
specific analysis such as use-after-free.
