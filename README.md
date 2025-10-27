# Property Valuation — Predictive Modeling for Real Estate Decision-Making

## Project Overview

In real estate, knowing what drives a home’s value can make the difference between a smart investment and a costly misjudgment.  
This project explores how **data analytics and predictive modeling** can support fair and accurate property valuation for single-family homes in **West Roxbury, Boston**.

Using real housing data from 2014, two predictive models were developed — a **Linear Regression model** and a **Regression Tree model** — to estimate total assessed value based on property characteristics such as living area, lot size, remodel history, and number of rooms.

The objective was not just to predict price but to **understand what truly drives value** — providing insight that real estate professionals, assessors, and investors can use to make more confident, data-informed decisions.

---

## Business Challenge

Property valuation has long been a mix of experience, intuition, and comparison — often influenced by market sentiment and appraiser judgment.  
This process, while traditional, leaves room for inconsistency:  
- Some homes get **undervalued**, causing revenue loss for sellers and municipalities.  
- Others are **overpriced**, leading to longer listing periods and reduced buyer interest.  

The challenge was to replace subjectivity with **data-driven accuracy** — building a model that learns from thousands of past transactions to objectively estimate value based on measurable property features.

> *Can we build an interpretable, data-driven model that accurately predicts a home’s value and reveal which property features most influence that value?*

By answering this question, we can empower analysts and decision-makers to:  
- Identify high-value properties more efficiently,  
- Justify pricing decisions with evidence, and  
- Guide renovation investments toward features that deliver the best return.

---

## Data and Preparation

The dataset `WestRoxburyCat.csv` contains records for **5,802 single-family, owner-occupied homes**.  
Each record includes details such as lot size, number of rooms, year built, remodel status, and overall assessed value.

To prepare the data:
- Non-essential variables `TAX` and `CAT.VALUE` were removed to prevent data leakage.  
- The categorical variable `REMODEL` was properly factored for analysis.  
- A histogram of `TOTAL.VALUE` revealed a slightly right-skewed distribution — most homes fall in the middle-value range, with fewer luxury outliers.  

![Distribution of Total Property Value](Visuals/histogram_plot.png)

A correlation study and pairwise plots helped uncover strong relationships among variables, particularly between `LIVING.AREA` and `GROSS.AREA`.  
Since these variables were highly collinear, `GROSS.AREA` was excluded based on variance inflation factor (VIF) results.

![Correlation and Pair Plots](Visuals/pairs_plot.png)

To ensure model generalizability, the data was split into **training (70%)** and **testing (30%)** sets with randomized partitioning (`set.seed(1998)`).

---

## Analytical Approach

Two modeling strategies were applied:

1. **Linear Regression (lm)** – used to build a baseline predictive model that quantifies the effect of each property feature on total assessed value.  
2. **Regression Tree (rpart)** – applied to explore non-linear relationships and provide a clear, visual decision logic for valuation.

The regression tree offered an interpretable structure that shows how factors such as **living area**, **lot size**, and **remodel status** interact to predict property value.

![Regression Tree Model](Visuals/rpart_plot.png)

---

## Results Overview

| Model | Correlation | RMSE | MAE |
|--------|-------------|------|------|
| Linear Regression | 0.90 | 43.74 | 32.83 |
| Regression Tree | 0.85 | 57.26 | 41.79 |

Predicted and observed property values were strongly aligned:
- Observed range: 167.6 – 1217.8  
- Predicted range: 198.9 – 1072.8  
- Mean observed: 392.4 | Mean predicted: 393.1  

The **linear regression model** achieved the best performance, offering consistent predictions and explaining nearly 80% of the variance in property value.

---

## Insights from the Model

Beyond prediction accuracy, the model revealed clear financial insights about how specific features shape a home’s value.

| Feature | Estimate | Interpretation |
|----------|-----------|----------------|
| **LIVING.AREA** | +0.09843 | Each extra sq.ft. of living space increases value by about **$98** — the single largest driver. |
| **FULL.BATH** | +19.63 | Adding a full bathroom contributes roughly **$19,630** in additional value. |
| **HALF.BATH** | +17.39 | Even a small half-bath increases value by around **$17,390**. |
| **FIREPLACE** | +19.72 | Each fireplace adds close to **$19,720**, signaling buyer preference for comfort amenities. |
| **REMODEL (Recent)** | +23.73 | Recently remodeled homes command about **$23,730** more than unrenovated properties. |
| **LOT.SQFT** | +0.00882 | Each additional square foot of lot area adds approximately **$8.82**. |
| **KITCHEN** | -27.01 | Homes with multiple kitchens often sell for less, reflecting multi-unit conversions. |

These results provide practical levers for decision-making:
- **Expanding living space** or **adding bathrooms** delivers strong financial returns.  
- **Recent renovations** can substantially increase resale or appraisal value.  
- **Fireplaces and comfort features** enhance perceived property value.

---

## Business Takeaways

- **Living space and remodels drive the most value.** These are the best areas to invest in for renovations or upgrades.  
- **Functional amenities** such as bathrooms have a higher impact on price than aesthetic features.  
- **Interpretability matters:** While the linear model delivers the most accurate valuations, the regression tree helps communicate results clearly to clients and non-technical stakeholders.  
- **Data-driven valuation** allows assessors and investors to move away from subjective pricing and toward measurable, fair appraisal.

---

## Technical Overview

- **Tools & Libraries:** R (`ggplot2`, `caret`, `rpart`, `car`, `Metrics`)  
- **Data Preparation:** Feature selection, factor conversion, and multicollinearity handling with `car::vif()`  
- **Models:** `lm()` for multiple regression and `rpart()` for regression tree  
- **Evaluation Metrics:** RMSE, MAE, and correlation between predicted and observed values  
- **Visuals:** Histogram, correlation matrix, pair plots, and regression tree visualization  

---

## Skills Demonstrated

- Data preprocessing and exploratory data analysis (EDA)  
- Regression modeling and validation  
- Feature interpretation and multicollinearity diagnostics  
- Visualization and analytical storytelling  
- Translation of statistical output into business language  
- Communicating insights for non-technical decision-makers  

---

## Conclusion

By combining analytical rigor with business reasoning, this project demonstrates how predictive modeling can support fairer, faster, and more transparent property valuation.  

The **linear regression model** achieved high accuracy, while the **regression tree** provided interpretability — together forming a strong foundation for **data-driven appraisal systems**.  
These findings show how even traditional industries like real estate can benefit from modern analytics to drive smarter pricing, renovation, and investment decisions.

---

## Author

**Rishi Sanmitra Pillutla**  
Aspiring Data Analyst | Passion for Turning Data into Insights | Transforming Data into Business Solutions 

🔗 [LinkedIn](https://www.linkedin.com/in/rishisanmitra/)  
🔗 [DataSciencePortfol.io](https://www.datascienceportfol.io/rishisanmitra12)
