# Juliet memory safety benchmark results

This page covers use-after-free (CWE-416) and double free (CWE-415). In
the Juliet C/C++ 1.3 manifest, those categories contain 459 and 962
cases, respectively.

## Published evaluation

The study by Hovhannisyan et al. evaluated 11 publicly available tools
on Juliet and on real-world cases. Its abstract reports the following
Juliet true positive rates. The abstract leaves out the full per-tool
table and the case counts for these measurements.

| Language | Weakness | Tool | Reported true positive rate |
| --- | --- | --- | ---: |
| C | Use-after-free | Frama-C | 100% |
| C | Double free | CBMC, Symbiotic, CPAchecker | 100% each |
| C++ | Use-after-free | IKOS | 84.42% |
| C++ | Double free | KLEE | 98.63% |

The abstract also names SVF and Clang Static Analyzer with CodeChecker
when discussing the real-world evaluation. Its Juliet rates apply to
the specific language and weakness shown in each row.

[Study abstract in Crossref](https://api.crossref.org/works/10.2139/ssrn.7383641) ·
[DOI](https://doi.org/10.2139/ssrn.7383641)

## Clang Static Analyzer 19.1.7 on Juliet 1.3 CWE-416

This run used all 459 deliberately flawed entries and their 459 good
controls. Clang starts at the selected function and uses the default
checker set. A detected entry has at least one use-after-free diagnostic
from `cplusplus.NewDelete` or `unix.Malloc`.

| Analyzer input | UAF detections | Recall | Warnings on good entries |
| --- | ---: | ---: | ---: |
| Entry's defining translation unit | 210 / 459 | 45.8% | 0 / 459 |
| Original Juliet support definitions visible | 210 / 459 | 45.8% | 0 / 459 |
| Support and companion definitions visible in a joined translation unit | 243 / 459 | 52.9% | 0 / 459 |

The last configuration used temporary wrappers that include the original
support implementation and companion sources. It isolates the effect of
making those definitions visible in one translation unit. The additional
33 detections all came from multi-file cases. These runs used Clang
19.1.7 on Debian 13, while the current bootstrap image provides Clang 14
alongside the LLVM 14 toolchain required by IKOS 3.5.

[Juliet C/C++ 1.3 archive](https://samate.nist.gov/SARD/test-suites/112)
