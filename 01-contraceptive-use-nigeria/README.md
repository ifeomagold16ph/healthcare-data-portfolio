# Contraceptive Use Among Married Women in Nigeria

**Data Analysis Project | Python | Public Health**

---

### Project Overview
This project analyses survey data on contraceptive use, spousal communication, cultural beliefs, and access barriers among married women in Nigeria.  

The analysis forms part of my Masters in Public Health (COMM 882 Seminar II) work and demonstrates end-to-end data cleaning, exploratory analysis, chi-square testing, and logistic regression in Python.

---

### Files

| File | Description |
|------|-------------|
| `contraceptive_data_raw.csv` | Original survey export (154 responses, long question-style column names) |
| `contraceptive_data_cleaned.csv` | Cleaned & analysis-ready version with short, consistent column names |

---

### Cleaning Steps Performed

1. **Column renaming** – Converted all 45 long survey questions into clean snake_case variable names suitable for analysis.
2. **Placeholder handling** – Replaced `"None"`, `"N/A"`, `"NA"` etc. with proper missing values.
3. **Whitespace cleaning** – Stripped leading/trailing spaces.
4. **Consistency checks** – Prepared Likert-scale responses for recoding (Agree/Disagree binary versions used in modelling).

---

### Analysis Highlights
- Descriptive statistics on awareness and current use of modern family planning methods
- Chi-square tests examining associations between cultural beliefs / spousal communication and contraceptive use
- Binary logistic regression modelling predictors of current contraceptive use

---

### Skills Demonstrated
- Data cleaning & wrangling with **pandas**
- Statistical testing (`scipy.stats.chi2_contingency`)
- Logistic regression with **statsmodels**
- Survey data handling & recoding of Likert scales
- Reproducible analysis workflow

---

*Ofili Ifeoma Ruth | Masters in Public Health*  
*April 2026*
