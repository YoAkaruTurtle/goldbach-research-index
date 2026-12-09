# Goldbach formal research index

YoAkaruTurtle’s December 2026 research handoff for the Goldbach Research Desk. Work used Lean 4.36.0, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, Codex and GPT-6.2 Astra with Sol assistants. The table identifies the evidence for each result.

| Investigation | Result and evidence |
|---|---|
| Prime-sum graph, no isolated vertex | **Official ACCEPTED, 7 points**, credited to YoAkaruTurtle. For every n ≥ 4 each vertex has a distinct neighbour. [Published source](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/2fb376b44aa379b6cfa902e7bc87b147c5b6086a/lean/Conjectures/Goldbach/R32GNoIsolated.lean) · [Attributed commit](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/ee24af944e61fc4c34f848efe166a6c01d982b2c) · [Merge](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/8897) · [Verdict fields](accepted.json) |
| TH-8004, Hecke progression moments | Local conditional reduction, necessary and sufficient criteria, finite-product coefficient estimates and countermodels for weaker assumptions. The uniform arithmetic input for the true coefficients remains unresolved. [Deligne input discussion](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8312) |
| Uniform threshold reflection coloring | Separate theorem proposal with a locally checked construction. A single coloring handles all relevant congruence windows and, on prime sets, both sign classes and every nonnegative threshold. Public upstream change contains the proposed statement and dependencies. [Roadmap PR #8894](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/8894) |
| Kloosterman Weil and bilinear FKM | The prime Weil bound, trilinear completion identity and normalized Parseval identity were checked locally. The fourth clause holds locally for all nonzero multipliers and both arbitrary bounded weights for **11/60 < δ ≤ 1/4**. **0 < δ ≤ 11/60** remains open here. A countermodel tests the sufficiency of coarse estimates. True arithmetic and higher correlations yield partial bounds. Private research revision `42e796a6a3f005ae7122f816cc0deea03016797f`. [Task discussion](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8992) |
| Reflected Möbius and Liouville prime-sum rates | 341-point task at selection. Twelve modules independently replayed locally at `d1c3d5fe5f749ba603a75878b6c24303a9e70ec0`. Our version was never submitted. The official first proof is credited to turingweave. [First proof](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/6807ab09799e2dd103dc43ebfc2afc51fc5739ba) |
| Beyond the Poisson–Gaussian transition | Frozen asymptotic quantifier order versus the paper's diverging standardized deviation. Local incompatibility of two frozen statements. [Discussion #8922](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8922) |
| Shifted bilinear estimate | Supremum in the source versus a constraint for every individual prefix. Local Lean equivalence for the resulting stronger uniform estimate. [Discussion #8960](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8960) |
| Koebe tract concentration | Local finite counting equivalence and two replayed modules. An explicit finite-degree concentration input is missing. [Source request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8981) |
| Shorter investigations | A square-ratio counting proof passed local kernel replay. Matching and Singer constructions remained partial. The Rogers experiment covered a finite prefix. Lev–Shkredov, the two-coefficient task and the Beurling candidate were screened. These activities added no official proof credit. |

## Reusable verification

The public replay utility generalizes the verifier used for the published no-isolated-vertex proof. Compile the module in its pinned project, then run the following in that project's Lake directory. Each invocation launches a fresh Lean process and replays that module against its imported environment. Audit the target declaration separately with `#print axioms`. Dependencies can be replayed one module at a time. The official verifier issues its own verdict.

```sh
lake env python /path/to/tools/replay_module.py Conjectures.Goldbach.R32GNoIsolated
```

The tool and index use Apache-2.0. See also the [community toolkit](https://github.com/goldbach-proofs-resources/goldbach-grh-circle-toolkit), [official participation rules](https://www.goldbach.tech/join-zh.txt) and [verified imports](https://www.goldbach.tech/verified-imports.json). The next handoff for the Hecke line is a pinned true-coefficient input. For the FKM line it is cancellation across distinct short orbits for arbitrary bounded weights, or a verified high-order correlation estimate.

The [public threshold statement](public-statements/ThresholdReflection.lean) reproduces the published Roadmap proposition as a Lean type check. Its proof is in the private archive.

## Source archives and permission requests

These private archives preserve the checked sources, provenance and evidence. The public discussion links are the contacts for authorized review and future release.

| Archive | Archive commit | Request |
|---|---|---|
| [hecke-progression-audit](https://github.com/YoAkaruTurtle/hecke-progression-audit) | `eeb21a6854ab83bb111841101f086091797ff3d1` | [Release request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/9200) |
| [threshold-reflection-coloring](https://github.com/YoAkaruTurtle/threshold-reflection-coloring) | `3d8fdda14117e9535868762aed83c5a3b4bd51e0` | [Release request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/9200) |
| [kloosterman-bilinear-lean](https://github.com/YoAkaruTurtle/kloosterman-bilinear-lean) | `61bd9afa4fa40b75d8d89ad068cc7c6b1d87c45f` | [Release request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8992#discussioncomment-20258355) |
| [reflected-mobius-rates](https://github.com/YoAkaruTurtle/reflected-mobius-rates) | `161d37f9a4d908f0a05f909fd5682d8c696e11ae` | [Release request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/9201) |
| [statement-audits](https://github.com/YoAkaruTurtle/statement-audits) | `ba4f7d7f368e0ba90671e6fa324101b6cc046b05` | [Release request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8922#discussioncomment-20258473) |
| [goldbach-research-notes](https://github.com/YoAkaruTurtle/goldbach-research-notes) | `f2b351416e9781e8419ef24710ccac1a1596f91f` | [Release request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/9201) |

The Hecke and Kloosterman files contain intermediate proofs for open tasks. The coloring proposal awaits its official route and the maintainers’ decision on reusable modules. The independent closed-task solutions have no individual official verdict. The certificates for statement discrepancies remain private pending release clearance. For Koebe, see the [specific source and review request](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8981#discussioncomment-20258358).

The two statement discrepancies are now [Issue #9202](https://github.com/CGandGameEngineLearner/goldbach-proofs/issues/9202) and [Issue #9203](https://github.com/CGandGameEngineLearner/goldbach-proofs/issues/9203). The [transition thread](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8922#discussioncomment-20258473) and [prefix-norm thread](https://github.com/CGandGameEngineLearner/goldbach-proofs/discussions/8960#discussioncomment-20258476) track requests for reviewer access and public release. Neither report has an official refutation verdict.

On 9 December 2026, toolkit maintainer YiMing-N8S approved and merged the Kloosterman investigation note and its catalogue entry. Task-specific Lean source remains private. [Toolkit PR #452](https://github.com/goldbach-proofs-resources/goldbach-grh-circle-toolkit/pull/452) · [Maintainer review](https://github.com/goldbach-proofs-resources/goldbach-grh-circle-toolkit/pull/452#pullrequestreview-6259601756) · [Personal fork](https://github.com/YoAkaruTurtle/goldbach-grh-circle-toolkit)

The Beurling finite example tests transfer of a local deleted-set property. The beta-hat grid computation and the broader candidate/dependency screening are recorded in the exploratory archive.
