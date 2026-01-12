# WorldModel2025

World Model Competition 2025 - Competition 2

## Project Structure

```
Competition2/
  workspace/
    - 2025_WorldModel_Competition2_Baseline.ipynb
    - 2025_WorldModel_Competition2_vol1.ipynb
    - secure_submit.py
    - ...
```

## Requirements

- Python 3.11+
- PyTorch
- TD-MPC2

## Setup

1. Clone the repository:
```bash
git clone https://github.com/KMMMMAAA/WorldModel2025.git
cd WorldModel2025
```

2. Install dependencies (as specified in the notebooks)

## Competition Details

This repository contains the baseline implementation and submissions for the 2025 World Model Competition 2.

### Key Requirements

- The `agent.act(obs)` method must accept `obs (torch.Tensor)` and return a 7-dimensional `action (torch.Tensor)` in the range `[-1, 1]`
- TD-MPC2 agent's `act()` method should accept `t0 (bool)` and `eval_mode (bool)` parameters
- Default settings should enable evaluation mode

## License

[Add your license here]
