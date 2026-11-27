# Blockchain Network Economics: Bitcoin and Ethereum

## Research overview

Three published block records describe Bitcoin block 840,000 and Ethereum blocks 15,537,393 and 15,537,394.

## Data sources and dictionary

The [source register](Data/Source%20Register.csv) identifies the sources and records their provenance. The evidence files contain selected extracts, not full provider datasets. `NA` denotes an unavailable value; zero retains its numeric meaning.

### [Block Evidence.csv](Data/Raw/Block%20Evidence.csv)

3 records.

| Field | Definition |
|---|---|
| network | Network ticker |
| block height | Block height |
| transactions | Reported transaction count |
| fee total native | Fees in native units |
| subsidy native | Subsidy in native units |
| source id | Source identifier |

## Analytical methodology

Calculate the Bitcoin fee share as fees divided by the sum of fees and subsidy, multiplied by 100. Calculate fees per reported transaction and repeat with the reported count reduced by one, conditional on one coinbase entry.

## Replication

Run from the repository root with R 4.2 or later. The analysis uses base R and reads the included data without network requests.

```sh
Rscript "Run Analysis.R"
```

The script checks source identifiers and data structure, writes processed extracts, and generates tables, figures, and session information. [Arithmetic Check.csv](Results/Tables/Arithmetic%20Check.csv) records direct calculations and counts separately from R-generated output. R execution is not independently verified in this release.

## Research limitations

The purposively selected blocks cannot characterize normal network conditions or identify protocol-transition effects. Ethereum fee and subsidy values are unavailable in the extracts; cross-chain transaction counts have distinct meanings.

## Attribution and reuse

See [CITATION.cff](CITATION.cff) for repository citation metadata and [References.bib](References.bib) for the manuscript bibliography and additional evidence sources. Research materials were developed with AI-assisted drafting and coding. Third-party data and source materials remain subject to their original terms. This package does not grant a new license; any existing repository license applies according to its stated scope.
