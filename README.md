# White Wine Quality Analysis  


## Overview  
This project investigates the **determinants of white wine quality** using machine learning techniques. The dataset comes from the **UCI Machine Learning Repository**, containing **4,898 samples** of white wines with **11 physicochemical features** and a **quality score** ranging from 3–9.  

The study applies **linear regression** and **LASSO regression** to identify which features most strongly influence wine quality.  

---

## Objectives  
1. Explore the relationship between physicochemical properties and wine quality.  
2. Use **Linear Regression** as a baseline model to identify significant predictors.  
3. Apply **LASSO Regression** to refine the model, reduce multicollinearity, and select only the most influential features.  
4. Provide insights for **wine producers, connoisseurs, and enthusiasts** to understand how physicochemical properties affect quality.  

---

## Dataset  

- **Source**: [UCI Wine Quality Dataset](https://archive.ics.uci.edu/ml/machine-learning-databases/wine-quality/winequality-white.csv)  
- **Samples**: 4,898 white wine observations  
- **Features** (11 physicochemical):  
  - fixed acidity  
  - volatile acidity  
  - citric acid  
  - residual sugar  
  - chlorides  
  - free sulfur dioxide  
  - total sulfur dioxide  
  - density  
  - pH  
  - sulphates  
  - alcohol  
- **Target**: Wine quality score (3–9)  

---

## Methodology  

- **Linear Regression**  
  - Established baseline relationships between features and quality.  
  - Found **alcohol** and **residual sugar** positively correlated with quality.  
  - Found **volatile acidity** and **density** negatively correlated with quality.  
  - Adjusted R² ≈ 0.28 (explains ~28% of quality variability).  

- **LASSO Regression**  
  - Performed feature selection to refine predictors.  
  - Significant predictors: **alcohol, residual sugar, volatile acidity, density**.  
  - Removed less relevant predictors (citric acid, chlorides).  
  - Similar predictive performance to linear regression (MSE ≈ 0.75).  

---

## Key Findings  

- **Positive Predictors**:  
  - Alcohol content (strongest)  
  - Residual sugar  

- **Negative Predictors**:  
  - Volatile acidity  
  - Density  

- **Model Performance**:  
  - Both models explain ~28% of variability.  
  - Suggests external factors beyond chemical composition (e.g., vineyard practices, consumer perception) also affect quality:contentReference[oaicite:0]{index=0}.  

---

## Project Structure  

- **winequality-white.csv** – Raw dataset (UCI repository).  
- **Wine_quality_analysis.pdf** – Final report and analysis write-up.  
- **README.md** – Project documentation.  
