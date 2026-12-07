# Named static analyzer results for use-after-free and double free

Hripsime Hovhannisyan, Gayane Mirakyan, Edgar Khachatryan, and Hayk
Aslanyan (2026), *An Empirical Study of Publicly Available Static Analysis
Tools for Detecting Use-After-Free and Double-Free Vulnerabilities*.
[Paper DOI](https://doi.org/10.2139/ssrn.7383641) ·
[Author abstract and metadata in Crossref](https://api.crossref.org/works/10.2139/ssrn.7383641)

## Juliet results

The study evaluated 11 openly accessible static analysis tools. The
public abstract identifies the following tool-specific true positive
rates on Juliet.

| Language | Juliet weakness | Tool | True positive rate |
| --- | --- | --- | ---: |
| C | CWE-416 Use-after-free | Frama-C | 100% |
| C | CWE-415 Double free | CBMC | 100% |
| C | CWE-415 Double free | Symbiotic | 100% |
| C | CWE-415 Double free | CPAchecker | 100% |
| C++ | CWE-416 Use-after-free | IKOS | 84.42% |
| C++ | CWE-415 Double free | KLEE | 98.63% |

The abstract reports a false positive rate below 9.3% across the tools
on the test cases. It provides no per-tool false positive rates, Juliet
release number, exact case counts, or complete list of tools in the
evaluation.

## Real-world evaluation

The study also evaluated 37 real-world CVEs. Across all tools, the
reported detection rates were 39% for use-after-free and 20% for double
free. The abstract names the top-performing tool for each weakness.

| Weakness | Tool | Reported detection rate |
| --- | --- | ---: |
| Use-after-free | Clang Static Analyzer with CodeChecker | 27.7% |
| Double free | SVF | 10% |
