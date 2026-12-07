# Data-Driven-Financial-Analysis-of-Egyptian-Stock
Data-Driven Financial Analysis  of Egyptian Stock

# Financial Performance Dashboard – EGX (eFinance & Fawry)

## 📌 Project Overview

This DEPI project analyzes the financial performance of two EGX-listed companies, **eFinance** and **Fawry**, using four years of quarterly financial statements (Q1–Q4, in EGP million). The analysis covers profitability, financial position, cash flow, and key financial ratios, and compares the two companies to support investment decisions.

## 👥 Team Members

- Aml Mohamed Abdel Rady
- Norhan Ghamry Emam
- Ruqaya Mostafa Salim
- Ahmed Zaki Fahim
- Mohamed Hassan Mohamed

**🎓 Instructor:** Dr. Amal Mahmoud

**🏷️ Track & Group:** Digital Egypt Pioneers Initiative (DEPI) — Junior Data Analysis · Group `YAT785B_CAI5_DAT1_G1_DEPI5`

## 🎯 Project Objectives

- Collect, clean, and structure quarterly financial statements for eFinance and Fawry.
- Build an analytical data model and calculate key financial KPIs and ratios.
- Validate the balance sheet (Assets = Liabilities + Equity) for every company and quarter.
- Compare the two companies across profitability, leverage, and cash generation.
- Present the findings through five interactive dashboards that give actionable investment insights.

## 📊 Key KPIs

| Category | KPIs |
|---|---|
| Growth | Revenue |
| Profitability | EBITDA, Net Income, Margins |
| Cash | Free Cash Flow (FCF) |
| Returns | Return on Equity (ROE) |
| Leverage | Debt-to-Equity (D/E) |

## 🖥️ Dashboards (5)

1. **Overview** — Headline KPIs and company comparison.
2. **Profit & Loss** — Revenue, EBITDA, net income, and margins over time.
3. **Balance Sheet** — Assets, liabilities, equity, and validation check.
4. **Cash Flow** — Operating, investing, financing cash flows, and FCF.
5. **Statistics** — Financial ratios and statistical comparison of both companies.

### Layout & Rules

- Consistent navigation across all tools (sidebar or top bar).
- Synced filters: Company, Year, Quarter.
- 4–6 KPI cards per page.
- Question-based titles.

## 📦 Project Scope

- Excel and Python workflows for data collection, cleaning, and validation.
- SQL schema and analytical queries for KPIs and financial ratios.
- Star-schema data model (`dim_company`, `dim_date`, `dim_financial_item`, `fact_financial_data`).
- Power BI, Tableau, and Streamlit dashboards with synced filters and a consistent layout.
- Quarterly data for 4 years (Q1–Q4), unit: EGP million.
- Company comparison: eFinance vs Fawry.

## 🛠️ Tech Stack

Excel · SQL · Python (pandas, Plotly, Streamlit) · Power BI · Tableau

## 📅 Project Plan (5 Weeks)

| Week | Phase | Main deliverables |
|---|---|---|
| 1 | Project definition and data understanding | Business questions, KPI list, data sources, and data dictionary |
| 2 | Data preparation | Collecting financial statements, cleaning, standardizing units (EGP million), and balance-sheet validation |
| 3 | Data modeling and analysis | SQL schema, star-schema model, KPI and ratio calculations, and initial findings |
| 4 | Dashboard development | Power BI, Tableau, and Streamlit dashboards, synced filters, and KPI cards |
| 5 | Testing and delivery | QA, findings validation, GitHub publishing, and final presentation |

## ✅ Project Outcomes

- 5 interactive dashboards
- Financial and ratio analysis
- Company comparison (eFinance vs Fawry)
- Validated balance sheet (Assets = Liabilities + Equity)
- Actionable investment insights

## 📂 Submission

| Deliverable | What to open |
|---|---|
| [Live Tableau Dashboard](<div class='tableauPlaceholder' id='viz1796677195342' style='position: relative'><noscript><a href='#'><img alt='INTRO ' src='https:&#47;&#47;public.tableau.com&#47;static&#47;images&#47;fi&#47;finalprojectmenna&#47;INTRO&#47;1_rss.png' style='border: none' /></a></noscript><object class='tableauViz'  style='display:none;'><param name='host_url' value='https%3A%2F%2Fpublic.tableau.com%2F' /> <param name='embed_code_version' value='3' /> <param name='site_root' value='' /><param name='name' value='finalprojectmenna&#47;INTRO' /><param name='tabs' value='no' /><param name='toolbar' value='yes' /><param name='static_image' value='https:&#47;&#47;public.tableau.com&#47;static&#47;images&#47;fi&#47;finalprojectmenna&#47;INTRO&#47;1.png' /> <param name='animate_transition' value='yes' /><param name='display_static_image' value='yes' /><param name='display_spinner' value='yes' /><param name='display_overlay' value='yes' /><param name='display_count' value='yes' /><param name='language' value='en-US' /><param name='filter' value='publish=yes' /></object></div>                <script type='text/javascript'>                    var divElement = document.getElementById('viz1796677195342');                    var vizElement = divElement.getElementsByTagName('object')[0];                    vizElement.style.minWidth='420px';vizElement.style.maxWidth='1920px';vizElement.style.width='100%';vizElement.style.minHeight='587px';vizElement.style.maxHeight='1107px';vizElement.style.height=(divElement.offsetWidth*0.75)+'px';                    var scriptElement = document.createElement('script');                    scriptElement.src = 'https://public.tableau.com/javascripts/api/viz_v1.js';                    vizElement.parentNode.insertBefore(scriptElement, vizElement);                </script>(https://public.tableau.com:9443/views/finalprojectmenna/INTRO?:language=en-US&publish=yes&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)) | Explore the five dashboards online with the Company, Year, and Quarter filters. |
| [Python & Streamlit Dashboard](PYTHON%20FINAL.zip) | Download the Python project: data preparation, financial metrics, statistical analysis, the analysis notebook, and the Streamlit app. |
| [SQL](new%20sql.sql) | Browse the schema and analytical queries. |
| [Power BI](power%20bi%20statemnt.zip) | Download the Power BI report, DAX measures, and data. |
| [Tableau](data.%20tablaeu.zip) | Download the Tableau workbook and the star-schema CSV files. |
| [Infographic](Infography.png) | View the project infographic. |
| [Final Presentation](EGX_Financial_Analysis_Presentation.pptx) | Download the PowerPoint presentation. |

## ▶️ Run the Streamlit Dashboard Locally

Unzip `PYTHON FINAL.zip`, open the `fintech_dashboard_v2` folder in a terminal, then run:

```bash
pip install -r requirements.txt
streamlit run app.py
```

## ℹ️ Data Note

All figures are in EGP million and come from the companies' published quarterly financial statements. This is an educational project and not investment advice.
