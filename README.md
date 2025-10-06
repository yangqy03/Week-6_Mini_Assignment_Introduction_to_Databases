# Week-6_Mini_Assignment_Introduction_to_Databases

This assignment is the first in the **Data Storage and Management** series. The goal was to become comfortable working with databases, performing basic analysis, and executing CRUD (Create, Read, Update, Delete) operations using SQL.  

A pre-built database (`university_rankings.db`) containing global university rankings from 2012 to 2015 was provided. All operations and analysis were performed in **DBeaver**, a database management tool used to connect to and query the SQLite database.

## Database Connection

- Successfully connected to the SQLite database in **DBeaver**.
![connect](preview.png)
- Verified that the main table `university_rankings` contained columns such as:

| # | Column Name | Data Type |
|---|--------------|-----------|
| 1 | **world_rank** | INTEGER | 
| 2 | **institution** | TEXT | 
| 3 | **country** | TEXT | 
| 4 | **national_rank** | INTEGER | 
| 5 | **quality_of_education** | INTEGER | 
| 6 | **alumni_employment** | INTEGER | 
| 7 | **quality_of_faculty** | INTEGER |
| 8 | **publications** | INTEGER | 
| 9 | **influence** | INTEGER | 
| 10 | **citations** | INTEGER | 
| 11 | **broad_impact** | INTEGER |
| 12 | **patents** | INTEGER |
| 13 | **score** | REAL |
| 14 | **year** | INTEGER |

---

## Basic Analysis

### Objective
To explore and summarize the dataset using SQL queries to understand its structure and key statistics.

### Key Queries & Findings

| #  | SQL Description                            | Example Query                                                                                                       | Key Output / Finding                                                                                                                                           |
| -- | ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1  | **View sample of data**                    | `SELECT * FROM university_rankings LIMIT 10;`                                                                       | Displayed first 10 records for initial inspection.                                                                                                             |
| 2  | **Count total records**                    | `SELECT COUNT(*) AS total_universities FROM university_rankings;`                                                   | **2200** total records in the dataset.                                                                                                                         |
| 3  | **Total unique universities**              | `SELECT COUNT(DISTINCT institution) FROM university_rankings;`                                                      | **1024** distinct universities.                                                                                                                                |
| 4  | **Total unique countries**                 | `SELECT COUNT(DISTINCT country) FROM university_rankings;`                                                          | **59** countries represented.                                                                                                                                  |
| 5  | **Range of years covered**                 | `SELECT MIN(year), MAX(year) FROM university_rankings;`                                                             | Years range from **2012 to 2015**.                                                                                                                             |
| 6  | **Universities per country**               | `SELECT country, COUNT(DISTINCT institution) FROM university_rankings GROUP BY country;`                            | USA (231), China (92), Japan (74), UK (65)                                                                                              |
| 7  | **Top 10 universities in 2015**            | `SELECT institution, country, year, score FROM university_rankings WHERE year=2015 ORDER BY score DESC LIMIT 10;`   | Harvard University, Stanford University, Massachusetts Institute of Technology, University of Cambridge, University of Oxford, Columbia University, University of California, Berkeley, University of Chicago, Princeton University, Cornell University                                                        |
| 8  | **top 5 Countries with most universities**       | `SELECT country, COUNT(*) FROM university_rankings GROUP BY country ORDER BY COUNT(*) DESC LIMIT 5;`               | USA, China, UK, Japan, Germany                                                                          
| 9  | **Yearly highest score**                   | `SELECT year, institution, country, MAX(score) FROM university_rankings GROUP BY year;`                             | Harvard University ranked #1 with **score = 100** in all years.                                                                                                |
| 10 | **Universities per year**                  | `SELECT year, COUNT(*) FROM university_rankings GROUP BY year;`                                                     | 2012 and 2013 both have 100 universities. 2014 and 2015 both have 1000 universities.                                                                                                                    |
| 11 | **Country with most top-100 universities** | `SELECT country, COUNT(DISTINCT institution) FROM university_rankings WHERE world_rank <= 100 GROUP BY country;`                       | **USA** has the most top-100 universities (61).                                                                                                               |
| 12 | **Top 10 countries by average score**      | `SELECT country, ROUND(AVG(score), 2) FROM university_rankings GROUP BY country ORDER BY AVG(score) DESC LIMIT 10;` | Israel (52.65), USA (51.84), Switzerland (51.21), Singapore (50.16), United Kingdom (49.47), Netherlands (47.96), Sweden (47.89), Denmark (47.77), Russia (47.38), Canada (47.36). |
| 13 | **Max, Min, and Avg score per country**    | `SELECT country, MAX(score), MIN(score), ROUND(AVG(score),2) FROM university_rankings GROUP BY country;`            | USA (max = 100, min = 43.88, avg = 51.84); United Kingdom (max = 97.64, min = 43.77, avg = 49.47); Japan (max = 80.64, min = 44.06, avg = 47.23), etc.                                                 |

---

## CRUD Operations

### 1. **Create – Insert New Record**
```sql
INSERT INTO university_rankings (
  world_rank, institution, country, year, score
) VALUES (
  350, 'Duke Tech', 'USA', 2014, 60.5
);
```
- **Added:** A new record for *Duke Tech (USA)* with rank 350 and score 60.5 in 2014.  
- **Verified with:**  
  ```sql
  SELECT * FROM university_rankings WHERE institution = 'Duke Tech';
  ```

---

### 2. **Read – Query Existing Data**
```sql
SELECT COUNT(*) AS japan_top200_2013
FROM university_rankings
WHERE country = 'Japan' AND world_rank <= 200 AND year = 2013;
```
- **Question:** How many Japanese universities ranked in the top 200 in 2013?  
- **Result:** **6 universities**

---

### 3. **Update – Modify Existing Data**
```sql
UPDATE university_rankings
SET score = score + 1.2
WHERE institution = 'University of Oxford' AND year = 2014;
```
- **Action:** Increased *University of Oxford*’s 2014 score by **+1.2 points** due to miscalculation.  
- **Verified with:**  
  ```sql
  SELECT * FROM university_rankings WHERE institution = 'University of Oxford';
  ```

---

### 4. **Delete – Remove Unqualified Records**
```sql
DELETE FROM university_rankings
WHERE year = 2015 AND score < 45;
```
- **Action:** Removed universities from 2015 rankings with scores below 45.  
- **Purpose:** Cleaned up data per committee policy.

## Tools Used
- **SQLite** – Database system  
- **DBeaver** – SQL management and execution  
- **SQL** – For all queries and CRUD operations  

## Deliverables 
- `.university_ranking_analysissql` – All analysis queries   
- `README.md` – Documentation of steps, findings, and outputs 