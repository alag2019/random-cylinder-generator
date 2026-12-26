# Random cylinder arrangements

Generate random, non-overlapping positions of cylinders in a box.

![Output of the example](example.png)

## Background

Studies of random lasers, light localisation and disordered media need many repeatable samples. Positions are drawn one at a time and rejected if too close to an earlier one; optional periodic edges suit supercell simulations.

## Requirements

- Tested with MATLAB R2024b (24.2) on Windows 11. No toolbox is needed.
- Everything else is in this repository.

## How to run

1. Download this repository and open it as the current folder in MATLAB.
2. Type:

```matlab
test_tool      % checks the installation, prints PASS
run_example    % runs the example and draws the figure
```

Give the number, box size and minimum distance; the seed makes a sample repeatable. The example writes `cylinders.csv`.

## Files

| File | Content |
|---|---|
| `cylinders.csv` | table made by the example |
| `example.png` | figure made by the example |
| `random_cylinders.m` | N random centres in an L x L box with minimum distance dmin. |
| `run_example.m` | example |
| `test_tool.m` | automatic checks |

## Functions: inputs and outputs

```text
[x,y,ok] = random_cylinders(N,L,dmin,periodic,seed,maxtry)
  RANDOM_CYLINDERS  N random centres in an L x L box with minimum distance dmin.
     Random sequential addition with a neighbour grid, so the cost per trial is constant.
     periodic  true to apply the minimum distance across the box edges (default false)
     seed      random seed for repeatable structures (default 1)
     maxtry    trials before giving up (default 2e6); ok = false if N was not reached
```

## Checks

Minimum distance with and without periodic edges; repeatability; uniform coverage; a clear failure flag when the box is full.

## Limits

Random sequential placement stops at about 54 % area filling. Denser packings need another method.

## Origin

- Author: G. Alagappan
- Original codes: 2010-06-01 to 2010-06-23
- Rewritten, documented and tested as a stand-alone tool in December 2026.

## Authors and dates

Author: G. Alagappan. Original codes 2010-06-01 to 2010-06-23; rewritten or packaged in December 2026.

## Please cite

No publication of the author on this topic was found. If you use this code, please cite this repository: G. Alagappan, "Random cylinder arrangements", with the year and the web address of the repository.

## Licence

No licence has been chosen yet. Please ask the author before you reuse or redistribute this code.
