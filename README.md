# Oil Option Pricing with the Additive Bachelier Model

**Financial Engineering – Politecnico di Milano (A.Y. 2024/25) – Final Project 7B**

This project calibrates two additive models to **WTI crude oil options** quoted on **2 June 2020**, during the Covid period when oil prices came close to zero and even went negative. The two models are the **Additive Bachelier** model and the **Additive Logistic** model. The project then uses them to:

- price an exotic Asian digital option by Monte Carlo simulation;
- hedge the option with futures and vanilla options;
- test the hedge on the following trading days.

The main library is in MATLAB, and the project also includes a Python version.

---

## Project steps

### 1. Forwards and discount factors
For each expiry, the code computes the market discount factor and forward from put-call parity on synthetic forwards (Azzone & Baviera, 2021). From these it gets a deterministic zero-rate curve.

### 2. Additive Bachelier calibration
The Additive Bachelier model is a normal (Bachelier) model where the shape of the distribution changes with time. The code:

- calibrates its vol-of-vol (κ) and skew (η) parameters with α = 1/3 on normalised call prices across all expiries, starting from η₀ = 0.2 and κ₀ = 1;
- recalibrates expiry by expiry to check that the parameters stay stable over time;
- compares the model's implied volatility smile with the market's.

### 3. Additive Logistic calibration
Calibrates the Additive Logistic model for real-valued underlyings (Carr & Torricelli, 2021) and compares its volatility term structure with the ATM market volatilities.

### 4. Exotic option pricing
The option is an **Asian digital**: it pays 1 if the average of the December 2022 forward, observed at the 9 option expiries, ends up **below** the strike. The strike is today's forward. The notional is **20 M$**.

The paths are simulated with the **Lewis-FFT Monte Carlo** scheme (Azzone & Baviera, 2023):

1. Rebuild the CDF of each increment with FFT.
2. Draw uniform random numbers.
3. Invert the CDF numerically.

The price is computed under both models.

### 5–6. Hedging and P&L
- **Sensitivities:** computes the exotic's delta, vega, κ-sensitivity and η-sensitivity.
- **Hedge:** matches them with the front future, a call with strike 42 and a put with strike 40.
- **Transaction costs:** 1 bp on the future and 6 bp on each option.
- **P&L:** `pnl.m` recalibrates the model day by day and compares the hedged and unhedged portfolios over the next 10 days.

---

## Repository structure

```
.
├── runProject.m            # Main script: bootstrap, calibration, pricing, hedging
├── pnl.m                   # P&L of the hedged portfolio over the next 10 days
├── hedge.mat               # Hedge weights saved by runProject.m
├── Project7_AdditiveBachelier.pdf   # Project text
├── ETL/                    # Reads option data
├── Calibration/            # Forward/discount bootstrap, Bachelier, Additive Bachelier and Logistic calibration
├── Pricing/                # Bachelier formula, FFT and Monte Carlo pricing, exotic option (ADB and ADL)
├── Hedging/                # Delta, vega, κ and η sensitivities
├── Graphics/               # Plots of parameters and implied volatilities
├── utils/                  # Characteristic functions, complex beta and gamma functions, zero rates
├── Data/
│   ├── datacalls/          # Call mid prices, one file per expiry
│   ├── dataputs/           # Put mid prices, one file per expiry
│   └── Expiries_Futures.txt
└── Python/                 # Python version (Jupyter notebook + modules)
    ├── main.ipynb
    ├── calibration/  pricing/  hedging/  utils/
    └── data/
```

---

## How to run

### MATLAB
1. Open the project folder in MATLAB.
2. Run the main script:
   ```matlab
   runProject
   ```
   It saves the hedge weights in `hedge.mat`.
3. To compute the P&L of the hedged portfolio, run:
   ```matlab
   pnl
   ```

**Requirements:** MATLAB with the Financial Toolbox and the Optimization Toolbox.

Some steps take a while, for example the Additive Logistic pricing (complex beta function) and the implied volatility of the calibrated model. The Monte Carlo uses 10⁷ simulations.

### Python
```bash
cd Python
pip install numpy pandas scipy matplotlib jupyter
jupyter notebook main.ipynb
```

---

## References

1. Azzone, M., & Baviera, R. (2023). *A fast Monte Carlo scheme for additive processes and option pricing.* Computational Management Science, 20(1), 31.
2. Azzone, M., & Baviera, R. (2021). *Synthetic forwards and cost of funding in the equity derivative market.* Finance Research Letters, 41, 101841.
3. Baviera, R., & Massaria, M. D. (2025). *The Additive Bachelier model with an application to the oil option market in the Covid period.*
4. Carr, P., & Torricelli, L. (2021). *Additive logistic processes in option pricing.* Finance and Stochastics, 25(4), 689–724.

---

## Contact

nerifalconi@icloud.com
