# C/C++ Static Analysis Benchmarks

Reproducible benchmarks for C and C++ static analyzers across multiple datasets.

[NIST SATE V results](docs/juliet-sate-v-results.md) lists published recall
for 76 CWE categories on Juliet C/C++ 1.2.

[Published results by tool name](docs/hovhannisyan-static-analysis-study.md)
covers Hovhannisyan et al.’s UAF and double-free study.

[Juliet memory safety results](docs/juliet-memory-safety-results.md)
includes the Clang visibility experiment.

[Full Juliet test inventory](docs/juliet-test-inventory.md) lists all 118 CWE folders and their case counts.

## Get Juliet C/C++ 1.3

Run from the repository root with Python 3.11 or newer.

```sh
python3 scripts/fetch_juliet.py
```

The command downloads the [original NIST SARD archive](https://samate.nist.gov/SARD/test-suites/112),
checks its pinned SHA-256, and extracts it under `datasets/juliet-c-cpp-1.3`.
Pass `--archive /path/to/juliet.zip` to verify and reuse a local copy.
The Juliet C/C++ manifest is at `datasets/juliet-c-cpp-1.3/C/manifest.xml`.

## Prepare the analyzers

Build one Docker target per analyzer. The targets provide Clang Static
Analyzer 14, Debian 12 Frama-C, and IKOS 3.5. IKOS is built from a checksum-verified revision
against LLVM 14. Record the installed versions with the commands below
when saving benchmark results.

```sh
bash scripts/build_analyzers.sh
docker run --rm static-bench-clang clang --version
docker run --rm static-bench-frama-c frama-c -version
docker run --rm static-bench-ikos ikos --version
```

The build script needs Bash, Docker, curl, and sha256sum. Pass a tool name
to build it individually, for example `bash scripts/build_analyzers.sh ikos`.

For an interactive shell with the downloaded dataset mounted read-only:

```sh
docker run --rm -it \
  --mount "type=bind,src=$PWD/datasets,dst=/bench/datasets,readonly" \
  static-bench-clang bash
```

Clang and IKOS support C and C++. This environment includes the standard
Frama-C C frontend and Eva. Frama-Clang is a separate plugin for evaluating
C++ support. Benchmark runners and scoring rules will record each tool's
input scope separately.

## Upstream projects

- [Clang Static Analyzer](https://clang.llvm.org/docs/ClangStaticAnalyzer.html)
- [Frama-C](https://www.frama-c.com/) and [Frama-Clang](https://www.frama-c.com/fc-plugins/frama-clang.html)
- [NASA IKOS](https://github.com/NASA-SW-VnV/ikos)
