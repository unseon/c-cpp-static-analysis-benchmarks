# NIST SATE V results on Juliet C/C++ 1.2

NIST's SATE V report evaluated eight tools, labeled A through H, on the
Juliet 1.2 C/C++ suite of 61,387 cases across 118 CWE categories. Table 66
publishes per-tool recall for 76 CWE categories. The table below includes
all 237 tool–CWE measurements from that table. A dash indicates that
Table 66 supplies no value. An explicit 0% is a value reported by NIST.

The other 42 Juliet 1.2 categories have no recall row in Table 66.
Appendix E, Table 64, lists the reported and unreported weakness classes.
These measurements use Juliet 1.2 and NIST's scoring. The repository's
[Juliet 1.3 inventory](juliet-test-inventory.md) and
[Juliet 1.3 measurements](juliet-memory-safety-results.md) use their
own documented inputs and methods.

[NIST SATE V report, Table 66, printed pages 146–152](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.500-326.pdf#page=157) ·
[Report DOI](https://doi.org/10.6028/NIST.SP.500-326)

| CWE | Weakness | Tool A | Tool B | Tool C | Tool D | Tool E | Tool F | Tool G | Tool H |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| CWE-23 | Relative Path Traversal | 11% | — | — | 20% | — | — | — | 10% | |
| CWE-36 | Absolute Path Traversal | 10% | — | — | — | — | — | — | 10% | |
| CWE-78 | OS Command Injection | 11% | 13% | 20% | — | — | — | 2% | 20% | |
| CWE-121 | Stack Based Buffer Overflow | 12% | 14% | 25% | 2% | 3% | 74% | 1% | 21% | |
| CWE-122 | Heap Based Buffer Overflow | 12% | 5% | 23% | 1% | 1% | 38% | — | 24% | |
| CWE-123 | Write What Where Condition | — | — | — | — | — | 79% | — | — | |
| CWE-124 | Buffer Underwrite | 21% | 5% | 9% | — | — | 61% | 0% | 9% | |
| CWE-126 | Buffer Overread | 7% | 7% | 24% | 0% | — | 60% | 0% | 2% | |
| CWE-127 | Buffer Underread | 13% | 14% | 17% | — | — | 61% | 0% | 9% | |
| CWE-134 | Uncontrolled Format String | 19% | 26% | 25% | 42% | — | — | 2% | 42% | |
| CWE-188 | Reliance on Data Memory Layout | 50% | 47% | — | — | — | — | 14% | 50% | |
| CWE-190 | Integer Overflow | 21% | — | — | 0% | — | 40% | — | — | |
| CWE-191 | Integer Underflow | 18% | — | — | 0% | — | — | — | — | |
| CWE-194 | Unexpected Sign Extension | 72% | 24% | — | — | 7% | — | — | 63% | |
| CWE-195 | Signed to Unsigned Conversion Error | 87% | 32% | — | — | 11% | — | — | 59% | |
| CWE-196 | Unsigned to Signed Conversion Error | 100% | — | — | — | — | — | 6% | — | |
| CWE-197 | Numeric Truncation Error | 25% | — | — | — | — | — | 2% | — | |
| CWE-242 | Use of Inherently Dangerous Function | — | — | 100% | — | 100% | — | 6% | 100% | |
| CWE-252 | Unchecked Return Value | 40% | 34% | 14% | — | — | — | 7% | 11% | |
| CWE-253 | Incorrect Check of Function Return Value | — | 5% | 13% | — | — | — | — | — | |
| CWE-338 | Weak PRNG | — | — | — | — | — | — | 6% | — | |
| CWE-367 | TOC TOU | — | 100% | 100% | — | — | — | — | 50% | |
| CWE-369 | Divide by Zero | 31% | 19% | — | 1% | 6% | 79% | 1% | — | |
| CWE-377 | Insecure Temporary File | — | 38% | — | — | 13% | — | — | 38% | |
| CWE-390 | Error Without Action | — | — | 20% | 20% | — | — | — | — | |
| CWE-396 | Catch Generic Exception | — | 33% | — | — | — | — | — | — | |
| CWE-398 | Poor Code Quality | — | — | — | 20% | — | — | 2% | — | |
| CWE-400 | Resource Exhaustion | — | 54% | 5% | — | — | — | — | 24% | |
| CWE-401 | Memory Leak | 29% | 54% | 0% | — | 31% | — | 1% | 67% | |
| CWE-404 | Improper Resource Shutdown | — | 3% | — | — | — | — | 2% | 4% | |
| CWE-415 | Double Free | 35% | 44% | — | 2% | 41% | — | 1% | 48% | |
| CWE-416 | Use After Free | 55% | 70% | 0% | — | 33% | — | 2% | 67% | |
| CWE-426 | Untrusted Search Path | — | — | 50% | — | — | — | — | — | |
| CWE-427 | Uncontrolled Search Path Element | 27% | 32% | — | 20% | — | — | — | 12% | |
| CWE-457 | Use of Uninitialized Variable | 17% | 43% | 0% | 15% | 43% | 59% | 2% | 15% | |
| CWE-459 | Incomplete Cleanup | — | 50% | — | — | — | — | — | — | |
| CWE-467 | Use of sizeof on Pointer Type | 100% | 100% | — | — | — | — | 22% | — | |
| CWE-468 | Incorrect Pointer Scaling | — | 51% | — | 49% | — | — | 30% | 3% | |
| CWE-469 | Use of Pointer Subtraction to Determine Size | — | — | — | — | — | — | 28% | — | |
| CWE-475 | Undefined Behavior for Input to API | — | — | — | — | — | — | 28% | — | |
| CWE-476 | NULL Pointer Dereference | 55% | 60% | — | 20% | 52% | 78% | 4% | 47% | |
| CWE-478 | Missing Default Case in Switch | — | — | — | — | — | — | 39% | — | |
| CWE-480 | Use of Incorrect Operator | — | 100% | — | — | — | — | 6% | — | |
| CWE-481 | Assigning Instead of Comparing | — | 100% | — | 100% | — | — | 39% | — | |
| CWE-482 | Comparing Instead of Assigning | — | 100% | — | — | — | — | 39% | — | |
| CWE-483 | Incorrect Block Delimitation | — | 95% | — | 5% | — | — | 45% | — | |
| CWE-484 | Omitted Break Statement in Switch | — | 100% | — | — | — | — | 39% | — | |
| CWE-500 | Public Static Field Not Final | — | — | 100% | — | — | — | — | — | |
| CWE-506 | Embedded Malicious Code | — | — | 22% | — | — | — | — | — | |
| CWE-511 | Logic Time Bomb | — | — | 50% | — | — | — | — | — | |
| CWE-526 | Info Exposure Environment Variables | — | — | — | — | — | — | — | 100% | |
| CWE-561 | Dead Code | 100% | 50% | — | — | — | — | 50% | 50% | |
| CWE-562 | Return of Stack Variable Address | 33% | 67% | — | 33% | 100% | 67% | 67% | — | |
| CWE-563 | Unused Variable | 64% | — | 5% | — | 36% | — | 5% | 43% | |
| CWE-570 | Expression Always False | 56% | 13% | — | 6% | — | — | 38% | — | |
| CWE-571 | Expression Always True | 50% | 19% | — | 6% | — | — | 38% | — | |
| CWE-587 | Assignment of Fixed Address to Pointer | — | — | — | 100% | — | — | 39% | — | |
| CWE-588 | Attempt to Access Child of Non Structure Pointer | — | 15% | — | — | 9% | — | — | — | |
| CWE-590 | Free Memory Not on Heap | — | 37% | — | — | 27% | — | 0% | 7% | |
| CWE-606 | Unchecked Loop Condition | — | 32% | — | — | — | — | 4% | — | |
| CWE-665 | Improper Initialization | — | — | — | — | — | — | — | 1% | |
| CWE-667 | Improper Locking | — | 6% | — | — | — | — | — | — | |
| CWE-672 | Operation on Resource After Expiration or Release | 91% | — | — | — | — | — | — | — | |
| CWE-674 | Uncontrolled Recursion | — | — | — | — | — | — | 100% | — | |
| CWE-675 | Duplicate Operations on Resource | — | 67% | — | — | — | — | — | 2% | |
| CWE-676 | Use of Potentially Dangerous Function | — | — | — | — | — | — | — | 100% | |
| CWE-680 | Integer Overflow to Buffer Overflow | 30% | 49% | 17% | — | — | — | — | 60% | |
| CWE-685 | Function Call With Incorrect Number of Arguments | — | 100% | 100% | — | — | — | — | — | |
| CWE-688 | Function Call With Incorrect Variable or Reference as Argument | — | 100% | 100% | — | — | — | 39% | — | |
| CWE-690 | NULL Deref From Return | — | 2% | 15% | — | — | — | — | 59% | |
| CWE-758 | Undefined Behavior | — | — | — | — | — | — | 1% | — | |
| CWE-761 | Free Pointer Not at Start of Buffer | — | — | — | — | 28% | — | — | — | |
| CWE-762 | Mismatched Memory Management Routines | 25% | 58% | 14% | 2% | 47% | — | — | — | |
| CWE-773 | Missing Reference to Active File Descriptor or Handle | — | 51% | — | — | — | — | — | 53% | |
| CWE-775 | Missing Release of File Descriptor or Handle | — | 51% | — | — | — | — | — | 53% | |
| CWE-789 | Uncontrolled Mem Alloc | 20% | 26% | — | — | — | — | — | — | |
