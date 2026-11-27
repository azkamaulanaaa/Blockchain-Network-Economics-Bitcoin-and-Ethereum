# Blockchain Network Economics: Bitcoin and Ethereum

Three published block records describe Bitcoin block 840,000 and Ethereum blocks 15,537,393 and 15,537,394.

## Working paper

[Read the working paper (Word)](Working%20Paper.docx).

## Research materials

| Resource | Description |
|---|---|
| [Research Documentation](Research%20Documentation.md) | Sources, variable definitions, methods and limitations |
| [Data](Data/Raw/) | Included evidence extracts |
| [Source Register](Data/Source%20Register.csv) | Source identifiers, links and provenance |
| [Run Analysis.R](Run%20Analysis.R) | Local descriptive analysis and validation |
| [Arithmetic Check](Results/Tables/Arithmetic%20Check.csv) | Direct calculations and counts |
| [References.bib](References.bib) | Manuscript bibliography and additional evidence sources |
| [CITATION.cff](CITATION.cff) | Citation metadata |

## Reproduction

Requires R 4.2 or later; no contributed packages are needed. Run from the repository root:

```sh
Rscript "Run Analysis.R"
```

The GitHub Actions workflow runs the same script and uploads its results. Runtime verification has not been completed in this release; included arithmetic checks are independent of R execution.

## Scope and reuse

The purposively selected blocks cannot characterize normal network conditions or identify protocol-transition effects. Ethereum fee and subsidy values are unavailable in the extracts; cross-chain transaction counts have distinct meanings.

Third-party materials retain their source terms. See [Research Documentation](Research%20Documentation.md) for attribution and reuse information.
