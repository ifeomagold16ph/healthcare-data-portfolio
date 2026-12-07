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

### Key Findings
1. Level of Contraceptive Uptake (Objective 1)
40.9% of the 154 respondents were currently using contraception.
Awareness was high at 95.5%, indicating a gap between awareness and actual contraceptive use.
The observed uptake was higher than the national average of approximately 15% (NPC & ICF, 2024). This difference may reflect the characteristics of the study sample.
2. Spousal Communication and Contraceptive Use (Objective 2)
None of the four spousal communication variables examined showed a statistically significant association with contraceptive use (p > 0.05).
This finding differs from studies reporting higher odds of contraceptive use among women who communicate with their spouses about family planning (Najafi-Sharjabad et al., 2014; Adedini & De Wet, 2019).
The null hypothesis for Objective 2 (H₀₁) was accepted, indicating no statistically significant relationship in this sample.
3. Cultural Beliefs and Contraceptive Use: Bivariate Analysis (Objective 3)
Among the cultural beliefs examined, only the belief that “many children are a blessing” showed a statistically significant association with contraceptive use (p = 0.022).
Contraceptive use was 52.3% among respondents who agreed with this belief, compared with 32.6% among those who disagreed.
This finding was contrary to the initial expectation that pronatalist beliefs would be associated with lower family planning uptake (Cleland et al., 2006; Ezeh et al., 2009).
4. Cultural Beliefs and Contraceptive Use: Logistic Regression
Two cultural belief variables were statistically significant in the multivariable logistic regression:



“Many children are a blessing”: OR = 2.28, p = 0.036. Agreement was associated with higher odds of contraceptive use.
“Family planning promotes immorality”: OR = 0.24, p = 0.025. Agreement was associated with lower odds of contraceptive use.


Spousal communication variables remained statistically non-significant.
The model explained 8.7% of the variance in contraceptive use.
The null hypothesis for Objective 3 (H₀₂) was rejected, indicating that cultural beliefs were associated with contraceptive uptake in the fitted model.

---

### Dataset Limitations
The analysis was based on 154 married women aged 18–49 from selected states in Nigeria. Participants were recruited through convenience (snowball) sampling via social networks and completed a self-administered online questionnaire using Google Forms.
The relatively small, non-probability sample limits the generalisability of the findings to the wider population of married women in Nigeria. The observed contraceptive uptake should therefore not be interpreted as a nationally representative estimate.

---

*Ofili Ifeoma Ruth | Masters in Public Health*  
*April 2026*
