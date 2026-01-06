````markdown
# UK Credit Risk Case Study

This project simulates a UK-style credit risk modeling process. The goal is to generate synthetic customer and loan application data, build a logistic regression model to predict defaults, and analyze various decision thresholds based on profitability and business constraints.

## Project Structure

1. **Data Generation**: 
   - `src/generate_data.py`: Script to generate synthetic customer and loan application data.

2. **Modeling**: 
   - `notebooks/04_modeling_thresholds_outputs.ipynb`: Jupyter notebook that includes the model training, evaluation, and threshold analysis. This is where we build the credit risk model, calibrate predicted probabilities, and evaluate decision thresholds.

3. **Reports**: 
   - `reports/tables/`: Contains CSV tables such as model performance metrics, threshold analysis, and calibration results.
   - `reports/figures/`: Contains figures like calibration curves, profit vs threshold plots, and profit vs approval rate plots.

## Installation and Requirements

### Clone the repository

```bash
git clone https://github.com/your-username/uk-credit-risk-case-study.git
cd uk-credit-risk-case-study
````

### Install dependencies

Create a virtual environment (optional but recommended):

```bash
python -m venv env
source env/bin/activate  # On Windows, use `env\Scripts\activate`
```

Then install the required packages:

```bash
pip install -r requirements.txt
```

The required libraries are:

* `numpy`
* `pandas`
* `matplotlib`
* `scikit-learn`

### Generate Data

Run the data generation script to create synthetic data for the loan applications:

```bash
python src/generate_data.py
```

### Model Training & Evaluation

Open the Jupyter notebook (`notebooks/04_modeling_thresholds_outputs.ipynb`) to train the model, calibrate predicted probabilities, and evaluate different thresholds for loan approvals based on expected profit.

```bash
jupyter notebook notebooks/04_modeling_thresholds_outputs.ipynb
```

In the notebook, we:

* Train a logistic regression model.
* Calibrate predicted default probabilities.
* Perform a threshold analysis to evaluate business trade-offs (profit vs approval rate).
* Save model metrics, threshold analysis results, and calibration data to CSV files in `reports/tables/`.
* Save decision and threshold plots as PNG files in `reports/figures/`.

## Outputs

The results are saved in the following directories:

* **Tables**: `reports/tables/`

  * Includes model performance metrics, threshold analysis, and calibration results.
* **Figures**: `reports/figures/`

  * Includes calibration curves, profit vs threshold plots, and other decision-making visualizations.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgements

This project uses synthetic data generated for educational purposes. If you are interested in using real-world data for a similar project, consider obtaining it through proper financial data sources, ensuring compliance with privacy and ethical guidelines.

```

### Key Sections Breakdown:

- **Project Overview**: A quick introduction to what the project does.
- **Installation Instructions**: Detailed steps to clone the repository and set up the environment.
- **Running the Project**: How to run the data generation and modeling scripts.
- **Outputs**: What files and results will be saved and where.
- **License**: Include licensing information (MIT in this case).
- **Acknowledgements**: A brief mention about the synthetic nature of the data.

