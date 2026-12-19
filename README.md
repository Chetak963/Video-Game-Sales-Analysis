# Video Game Sales Analysis

An end-to-end analysis of **18,922 video game records (game-platform combinations)** to understand which genres, platforms and publishers drive sales, how sales differ by region, and how the market changed over time.

**Tools:** Python (Pandas, NumPy, Matplotlib, Seaborn), SQL Server, Power BI

![Sales Performance Overview](images/Overview.png)

---

## Business Questions

1. Which genres, platforms and publishers generate the most sales?
2. How do gaming preferences differ between North America, Japan, Europe/Africa and the rest of the world?
3. How have sales changed over time, and which platform led each period?
4. Which games are the best sellers in each market?

---

## Key Findings

Sales are in millions of copies, from the VGChartz 2024 snapshot (records with reported sales, release years 1977 to 2020). Total: about **6.6 billion** copies.

- **Three genres make up half of all sales.** Sports (1,188M copies, 18.0%), Action (1,126M, 17.0%) and Shooter (996M, 15.1%) together account for 50.1%.
- **PlayStation platforms lead.** PS2 is the top platform (1,028M copies), followed by Xbox 360 (860M), PS3 (840M), PS (546M) and PS4 (540M).
- **Sales peaked for games released in 2008** (538M copies), followed by 2009 (495M) and 2010 (454M).
- **North America is the largest market.** It accounts for 50.7% of sales, followed by Europe and Africa (PAL, 29.0%), Japan (10.4%) and the rest of the world (9.9%).
- **Regional tastes differ.** Sports (607M) and Action (590M) lead in North America, while **Role-Playing** (131M) is Japan's top genre.
- **Top publishers by sales:** Activision (723M), Electronic Arts (644M), EA Sports (486M), Ubisoft (463M) and THQ (321M). Electronic Arts and EA Sports are listed as separate publishers in the data; combined they would reach about 1,130M and rank first.
- **Best-selling single records** are Grand Theft Auto V on PS3 (20.3M), on PS4 (19.4M) and on X360 (15.9M), then Grand Theft Auto: Vice City on PS2 (16.2M). Because data is per platform, the same title appears several times.

---

## Data

| Item | Value |
|---|---|
| Source | VGChartz video game sales data (2024 snapshot), file `vgchartz-2024.csv` |
| Raw records | 64,016 |
| Records with reported total sales (kept) | 18,922 |
| Unique titles / platforms / genres / publishers | 12,992 / 39 / 20 / 739 |
| Release years | 1977 to 2020 |

The data dictionary is in [`data/raw/vg_data_dictionary.csv`](data/raw/vg_data_dictionary.csv).

---

## Workflow

### 1. Data quality assessment and cleaning (notebook 01)
- Kept the 18,922 records that have a reported `total_sales` value (45,094 raw records had none). 1,352 of the kept records report zero sales.
- Checked duplicates (none found) and missing values, and examined the categorical columns.
- Compared total sales with the sum of regional sales on records with all four regions: the average difference is 0.004M copies, and the largest is 0.02M (rounding).
- Flagged 1,963 high-selling records (10.37%) with the IQR method and kept them, because they are real hits, not errors.
- Extracted `release_year`, filled missing developer names and dropped unused columns.
- Exported `data/processed/video_game_sales_cleaned.csv` (18,922 rows, 13 columns).

### 2. Exploratory analysis (notebook 02)
Sales by genre, platform and publisher, regional comparison, yearly trends, platform performance over time and top games by region.

### 3. SQL analysis (SQL Server)
The cleaned data is loaded into `dbo.video_game_sales`, and [`Video_Game_Sales_Analysis.sql`](sql/Video_Game_Sales_Analysis.sql) answers the business questions with 14 numbered queries plus an overview and one extra query. It includes CTEs and `ROW_NUMBER()` window functions:

| Queries | Topic |
|---|---|
| 1 to 4 | Top 10 games, sales by genre, publisher performance, platform performance |
| 5 and 6 | Regional sales, genre performance by region |
| 7 | Top-selling genre for each platform (window function) |
| 8 and 9 | Yearly sales, the platform that dominated each year (window function) |
| 10 | Each publisher's strongest genre (window function) |
| 11 to 14 | Top 10 games in North America, Japan, PAL and the rest of the world |
| Extra | Publishers with the highest average sales per record (at least 50 records) |

### 4. Power BI dashboard
A three-page interactive dashboard:

| Page | Content |
|---|---|
| Sales Performance Overview | Headline KPIs, yearly trend, regional performance |
| Genre and Platform Analysis | Genre share, platform performance, sales comparisons |
| Regional and Publisher Analysis | Regional patterns, publisher performance, top games |

![Genre and Platform Analysis](images/Genre_Platform.png)

![Regional and Publisher Analysis](images/Regional_Publisher.png)

---

## Limitations

- **Records are per game and platform,** not per title. A game released on three platforms appears three times.
- **Sales are attributed to the release year,** not the year copies were sold, so a yearly trend means "games released in that year".
- **Regional columns are blank for many records** (North America in 6,285 of 18,922 records, Japan in 12,196). Across the dataset the four regions still add up to 6.60B copies, which is almost exactly total sales (6.61B), so blanks hide very little.
- **Publisher names are not merged** (for example Electronic Arts and EA Sports), which understates some publishers.
- **Critic scores are missing for most records** (14,796 of 18,922), so they were not used in the analysis.
- The data is a third-party estimate, and 2020 is the last release year it covers.

---

## Project Structure

```text
Video-Game-Sales-Analysis/
|
|-- data/
|   |-- raw/
|   |   |-- vgchartz-2024.csv
|   |   `-- vg_data_dictionary.csv
|   `-- processed/
|       `-- video_game_sales_cleaned.csv
|
|-- notebooks/
|   |-- 01_Data_Quality_Assessment.ipynb
|   `-- 02_Sales_Analysis_EDA.ipynb
|
|-- sql/
|   `-- Video_Game_Sales_Analysis.sql
|
|-- dashboard/
|   `-- Video_Game_Sales_Dashboard.pbix
|
|-- images/
|   |-- Overview.png
|   |-- Genre_Platform.png
|   `-- Regional_Publisher.png
|
`-- README.md
```

---

## How to Run

1. Clone the repository and install the libraries:

```bash
git clone https://github.com/Chetak963/Video-Game-Sales-Analysis.git
cd Video-Game-Sales-Analysis
pip install pandas numpy matplotlib seaborn jupyter
```

2. Run the notebooks in order: `01_Data_Quality_Assessment.ipynb`, then `02_Sales_Analysis_EDA.ipynb`.
3. For the SQL analysis, create a database named `VideoGameSalesDB`, import `data/processed/video_game_sales_cleaned.csv` into a table named `dbo.video_game_sales`, and run `sql/Video_Game_Sales_Analysis.sql`.
4. Open `dashboard/Video_Game_Sales_Dashboard.pbix` in Power BI Desktop.

---

## Author

**Chetak Kumar Majhi**
GitHub: [Chetak963](https://github.com/Chetak963) | LinkedIn: [chetak-majhi](https://www.linkedin.com/in/chetak-majhi/)
