# DBT Tutorial Project

Welcome! This repository documents my hands-on journey learning [dbt (data build tool)](https://www.getdbt.com/) to enhance my data engineering and analytics skills for better career opportunities.

## 🚀 Project Overview

This project demonstrates my understanding of dbt by building a modular analytics pipeline using sample retail data. It covers:

- Data ingestion (seeds)
- Staging (bronze models)
- Data transformation (silver and gold models)
- Macros, snapshots, and tests
- Jinja templating and custom SQL logic

## 📁 Project Structure

```
.
├── main.py
├── pyproject.toml
├── requirements.txt
├── data/                  # Raw CSV data files
├── sid_dbt_tutorial/
│   ├── dbt_project.yml    # dbt project config
│   ├── profiles.yml       # (gitignored) dbt connection profiles
│   ├── analyses/          # SQL analysis scripts
│   ├── macros/            # Custom dbt macros
│   ├── models/            # dbt models
│   │   ├── bronze/        # Staging/bronze models
│   │   ├── silver/        # Intermediate/silver models
│   │   ├── gold/          # Final/gold models
│   │   └── source/        # Source definitions
│   ├── seeds/             # Seed CSVs for dbt
│   ├── snapshots/         # dbt snapshots
│   ├── tests/             # Custom and generic tests
│   └── target/            # dbt build artifacts
└── README.md
```

## 🛠️ Key Features

- **dbt Models:** Layered approach (bronze, silver, gold) for clean, auditable transformations.
- **Macros:** Custom SQL logic for reusable transformations.
- **Testing:** Data quality checks using dbt’s built-in and custom tests.
- **Snapshots:** Track slowly changing dimensions.
- **Jinja & Analyses:** Advanced templating and ad-hoc analysis scripts.

## 💡 Why dbt?

I am learning dbt to:

- Build scalable, maintainable data pipelines
- Apply software engineering best practices to analytics
- Prepare for advanced data engineering roles

## 🔒 Note

Sensitive connection details (profiles.yml) are excluded from version control for security.

## 📚 How to Run

1. Clone this repo
2. Install dependencies:  
   `pip install -r requirements.txt`
3. Set up your own `profiles.yml` (see dbt docs)
4. Run dbt commands inside the `sid_dbt_tutorial` directory:
   - `dbt seed`
   - `dbt run`
   - `dbt test`
   - `dbt snapshot`

## 📞 Contact

Feel free to connect with me on [LinkedIn](https://www.linkedin.com/) or reach out for collaboration or opportunities!
