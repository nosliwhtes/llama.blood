# Contributing to llama.blood

Keep PRs small and focused on one change. If a change adds a new backend, a new model, and a new feature at the same time, split it into separate PRs.

## Before you open a PR

1. Run `blood pkg fetch` once per clone, then `blood check`.
2. Run the unit tests:
   - `blood test src`
   - `blood test server`
3. Build both binaries and run the checks:
   - `./blood_cpp selfcheck`
   - `bash tests/check_seal.sh` (checks that `blood_cpp` has 0 network symbols)
   - `bash tests/check_cli.sh`
4. Add a test that fails before your fix and passes after it.

`.github/workflows/linux.yml` runs `blood pkg fetch`, `blood check`, both release builds, the no-driver `selfcheck`, `tests/check_seal.sh`, and the unit tests that need no GPU and no model file on every PR; green CI is a floor, not a replacement for the steps above.

## GPU and CUDA PRs

Right now I test Apple Metal locally on a Mac, and cloud NVIDIA GPUs (L4, A100, H100) are paid out of pocket while I apply for open-source GPU compute grants. Because of that, I cannot run every PR on rented GPUs right away.

If your PR touches `src/kernels/cuda/`, `src/cuda_bridge.c`, Windows, or Vulkan:

- Run the build and tests on your own GPU before opening the PR.
- Paste the hardware you used (for example, RTX 4090, L4, H100) and the exact test and parity outputs in the PR description.
- State clearly what you did not test (for example, Metal, SM 80/90, or server tests).

I will still review the code and run my own checks before merging or tagging a release, and having your logs up front speeds up review a lot.

## CUDA hardware note

The default CUDA build (`tools/build_cuda.sh`) targets `sm_80` (A100), `sm_89` (L4, RTX 4090), and `sm_90` (H100). Older cards like the T4 (`sm_75`) or P100 (`sm_60`) are not supported by the tensor core kernels. Inkling 2 Mini requires `sm_90` (H100) or `sm_120a` (RTX PRO 6000).

## Benchmarks and performance PRs

For speedups, include before and after numbers from the same machine, the exact command you ran, and any load-time or memory tradeoff. Small speedups that add a lot of kernel code may not be worth keeping.

## Sponsoring GPU compute

If you or your team can sponsor NVIDIA GPU hours (L4, A100, H100, or RTX PRO 6000) for CUDA CI and PR verification, open an issue or sponsor the repo at https://github.com/sponsors/Heman10x-NGU.
