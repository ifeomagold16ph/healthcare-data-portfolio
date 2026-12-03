# Eye Health Clinic Analysis (SQL)

**Tool:** MySQL  
**Domain:** Eye Care / Clinic Operations  
**Period covered:** January – April 2025

---

### Project Overview
This project models an eye clinic database and answers common operational questions using SQL. It uses the same underlying patient visit data as the Excel project, allowing direct comparison of the same insights across tools.

---

### Database Schema

Four related tables:

- **patients** – patient demographics  
- **visits** – visit dates and reasons  
- **diagnoses** – diagnosis and severity linked to each visit  
- **prescriptions** – treatment given at each visit  

Relationships are enforced with foreign keys.

---

### Queries Included

1. Full list of patient visits with demographics  
2. Total number of unique patients  
3. Most common diagnoses (with percentage)  
4. Patients with multiple visits  
5. Severity distribution  
6. Average age by diagnosis  
7. Visits by city  

---

### Skills Demonstrated
- Relational database design (normalisation + foreign keys)
- Multi-table JOINs
- Aggregation (`COUNT`, `GROUP BY`, percentages)
- Filtering returning patients
- Writing clean, readable analytical SQL

---

### Live Demo
The schema and queries can be run here:  
[DB Fiddle – Eye Health Clinic](https://www.db-fiddle.com/f/5ksMN1dyEFs4p37qV89qje/4)

---

### Note
A minor difference exists between this SQL version and the Excel version: one patient appears as Grace Mwangi (Nairobi) here, while the Excel file uses Shade Buknor (Abuja). The structure and analysis logic remain the same.

---

*Ofili Ifeoma Ruth | Optometrist & Public Health*  
*2025*
