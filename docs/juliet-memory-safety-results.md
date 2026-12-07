# Juliet memory safety benchmark results

The [Juliet test inventory](juliet-test-inventory.md) lists all 118 CWE
folders and 64,123 cases in the Juliet C/C++ 1.3 manifest. This page
records available measurements for use-after-free (CWE-416, 459 cases)
and double free (CWE-415, 962 cases). The other categories are listed in
the inventory without measured scores.

For results beyond these two weaknesses, see the
[NIST SATE V per-CWE results](juliet-sate-v-results.md) on Juliet C/C++ 1.2.

## Published evaluation

[Hovhannisyan et al. reported results by tool name](hovhannisyan-static-analysis-study.md)
for Juliet use-after-free and double free, including IKOS, Frama-C, CBMC,
Symbiotic, CPAchecker, and KLEE.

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

[Original NIST SARD Juliet C/C++ 1.3 archive](https://samate.nist.gov/SARD/test-suites/112) ·
[Clang experiment method and case-level TSVs](https://github.com/unseon/qt-safe-coder/blob/132bb73/docs/juliet-uaf.md#clang-with-support-and-companion-definitions-visible) ·
[Clang comparison runner](https://github.com/unseon/qt-safe-coder/blob/132bb73/tests/juliet_clang_comparison.py)
