# PostgreSQL Performance & Optimization Lab

## 📊 Overview
This project demonstrates advanced PostgreSQL optimization techniques using **3.7 Million+ records** from the NYC Taxi Trip dataset. It covers data ingestion, performance benchmarking, and architectural improvements.

## 🛠️ Tech Stack
- **Database:** PostgreSQL 17
- **Language:** Python 3.14 (Data Ingestion)
- **Libraries:** Pandas, SQLAlchemy, Psycopg2
- **Tools:** pgAdmin 4, VS Code

## 🚀 Optimization Features
- **B-Tree Indexing:** Reduced query time for datetime filters by **84%** (523ms → 86ms).
- **Table Partitioning:** Implemented range-based partitioning by month to optimize large-scale data scans.
- **Stored Procedures:** Encapsulated business logic for revenue reporting.
- **Triggers & Auditing:** Automated data tracking using a `trip_audit` log.

## 📈 Performance Results
| Query Type | Before Index | After Index | Improvement |
| :--- | :--- | :--- | :--- |
| Datetime Range Filter | 523 ms | 86 ms | ~84% Faster |
| Revenue Aggregation | 734 ms | 112 ms | ~85% Faster |

## 📂 Project Structure
- `/data`: Source Parquet files (ignored by Git)
- `/scripts`: Python ETL scripts for data loading
- `/sql`: Ordered SQL scripts (Schema -> Indexing -> Partitioning -> Logic)
- `/results`: Performance screenshots and metrics

## ⚙️ Setup
1. Clone the repository.
2. Create a database named `taxidb`.
3. Run SQL files in the `/sql` directory in numerical order.
4. Install dependencies: `pip install pandas sqlalchemy psycopg2-binary pyarrow`.
5. Run the ingestion script: `python scripts/load_data.py`.

---
*Developed as part of a Database Engineering Lab.*

