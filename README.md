# 🎮 Video Game Sales Analysis

An end-to-end data analytics project exploring video game sales across different genres, platforms, publishers, and geographical regions using Python and Power BI.

## 📌 Project Overview

This project analyzes historical video game sales data to understand market performance, identify sales trends, and explore regional gaming preferences.

The project involves data cleaning, exploratory data analysis (EDA), and interactive dashboard development to derive meaningful insights from the dataset.

## 🎯 Project Objectives

- Analyze overall video game sales performance.
- Identify the best-performing genres and gaming platforms.
- Evaluate publisher performance based on global sales.
- Compare gaming preferences across geographical regions.
- Explore historical sales trends.
- Identify top-selling games across different markets.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data analysis and preprocessing |
| Pandas & NumPy | Data manipulation and cleaning |
| Matplotlib & Seaborn | Exploratory data visualization |
| Jupyter Notebook | Analysis environment |
| Power BI | Interactive dashboard development |
| SQL Server | Database and SQL practice |

## 📂 Project Structure

```text
Video-Game-Sales-Analysis/
│
├── data/
│   ├── vgsales.csv
│   └── video_game_sales_cleaned.csv
│
├── notebooks/
│   ├── 01_Data_Quality_Assessment.ipynb
│   └── 02_Sales_Analysis_EDA.ipynb
│
├── dashboard/
│   └── Video_Game_Sales.pbix
│
├── screenshots/
│   ├── Overview.png
│   ├── Genre_Platform.png
│   └── Regional_Publisher.png
│
└── README.md
```

## 🔄 Project Workflow

### 1. Data Quality Assessment & Cleaning
- Inspected dataset structure and data types.
- Identified missing values and duplicate records.
- Examined categorical columns.
- Investigated outliers using the IQR method.
- Checked consistency between global and regional sales.
- Prepared and exported the cleaned dataset.

### 2. Exploratory Data Analysis (EDA)
- Analyzed sales by genre and platform.
- Evaluated publisher performance.
- Compared regional sales distribution.
- Explored yearly sales trends.
- Identified top-selling games across regions.
- Examined platform performance over time.

### 3. Power BI Dashboard
Developed a three-page interactive dashboard:

- **Sales Performance Overview:** Overall sales KPIs, yearly trends, and regional performance.
- **Genre & Platform Analysis:** Genre distribution, platform performance, and sales comparisons.
- **Regional & Publisher Analysis:** Regional sales patterns, publisher performance, and top-selling games.

## 📊 Power BI Dashboard

The interactive dashboard consists of three pages, each focusing on a different aspect of video game sales.

### 1. Sales Performance Overview

Provides an overview of overall sales performance, including key metrics, yearly sales trends, platform performance, and regional sales distribution.

![Sales Performance Overview](images/Overview.png)

### 2. Genre & Platform Analysis

Explores sales performance across different game genres and platforms, identifying popular genres, best-selling games, and platform performance.

![Genre and Platform Analysis](images/Genre_Platform.png)

### 3. Regional & Publisher Analysis

Analyzes publisher performance, regional sales distribution, and the best-selling games across different geographical markets.

![Regional and Publisher Analysis](images/Regional_Publisher.png)


## 💡 Key Business Insights

This section highlights the major findings from the analysis:

- Identify the highest-performing game genres.
- Compare sales contributions across geographical regions.
- Determine the leading publishers by global sales.
- Analyze platform popularity and historical performance.
- Explore changes in video game sales over time.

*Replace these points with specific findings and figures from your actual analysis.*

## 🚀 How to Run the Project

1. Clone this repository:

```bash
git clone https://github.com/YOUR_USERNAME/Video-Game-Sales-Analysis.git
```

2. Navigate to the project directory:

```bash
cd Video-Game-Sales-Analysis
```

3. Install the required Python libraries:

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

4. Open Jupyter Notebook:

```bash
jupyter notebook
```

5. Run the notebooks in the following order:

   - `01_Data_Quality_Assessment.ipynb`
   - `02_Sales_Analysis_EDA.ipynb`

6. Open the Power BI `.pbix` file using Power BI Desktop to explore the interactive dashboard.

## 📁 Dataset

The project uses a video game sales dataset containing information about game titles, platforms, release years, genres, publishers, and regional/global sales.

**Dataset Source:** [Add the original dataset source URL here.]

## 👨‍💻 Author

**Your Name**

GitHub: [Your GitHub Profile](https://github.com/YOUR_USERNAME)

---

If you find this project useful, feel free to ⭐ the repository!
