# F1 Race Analysis 🏎️

SQL analysis of Formula 1 race data (1950–2024) using PostgreSQL.

**Dataset:** [Formula 1 Race Data](https://www.kaggle.com/datasets/jtrotman/formula-1-race-data)  
**Tools:** PostgreSQL 17, DBeaver

## Dashboard

Interactive Tableau dashboard with key F1 insights:

[View Dashboard on Tableau Public](https://public.tableau.com/app/profile/kovtun.vitaliy/viz/F1AnalyticsDashboard/Dashboard1)

## Queries & Insights

### 1. Average Pit Stops per Race (2024)
**Question:** How many pit stops on average were made per race in 2024?

**Insight:** In the 2024 season, teams made an average of **34.4 pit stops per race**. This reflects the high strategic intensity of modern F1, where tyre management and safety car windows play a key role in race outcomes.

![result](screenshots/1.png)

---

### 2. Fastest Pit Stop by Constructor (2023)
**Question:** Which team had the fastest pit stop in 2023?

**Insight:** **AlphaTauri** recorded the fastest pit stop of the 2023 season at **16.246 seconds** (including pit lane traversal time). The top 4 teams — AlphaTauri, Red Bull, Alpine, and Ferrari — were separated by less than 0.15 seconds, highlighting how marginal the differences are at the top level.

![result](screenshots/2.png)

---

### 3. F1 Champion per Season (All Time)
**Question:** Who won the drivers championship each season?

**Insight:** Juan Manuel Fangio dominated the early era of F1, winning **4 consecutive championships** from 1954 to 1957. Alberto Ascari was the first back-to-back champion (1952–1953). The data shows how dominance in F1 tends to come in dynasties — one driver or team controlling an era before a new challenger emerges.

![result](screenshots/3.png)

---

### 4. Points Progression — Top 5 Drivers (2024)
**Question:** How did the top 5 drivers accumulate points throughout 2024?

**Insight:** **Max Verstappen** led from the opening round, winning both Bahrain and Saudi Arabia to build an early 51-point advantage. Despite scoring 0 points in Australia (Round 3), his buffer was large enough to maintain the lead. **Carlos Sainz** and **Charles Leclerc** were the closest challengers in the early rounds, while **Lando Norris** and **Oscar Piastri** started slower but gained momentum as the season progressed.

![result](screenshots/4.png)

---

### 5. Victories from Non-Pole Positions
**Question:** Who won races starting outside of pole position?

**Insight:** **John Watson** holds the record for the biggest grid-to-victory comeback, winning the 1983 United States Grand Prix West from **22nd on the grid** — gaining 21 positions. **Max Verstappen** appears twice in the top results (São Paulo 2024, Belgian 2022), demonstrating his ability to recover from difficult starting positions. The list includes legends like Schumacher, Räikkönen, Alonso, and Hamilton — showing that starting position is not always destiny in F1.

![result](screenshots/5.png)

---

### 6. Home vs Away Performance
**Question:** Do drivers perform better at their home Grand Prix?

**Insight:** The data clearly shows that **drivers consistently perform better at their home race**. **Max Verstappen** has an average finishing position of **1.4 at home** (Dutch GP) vs **3.81 away** — a difference of 2.41 positions. **Takuma Sato** shows the biggest improvement at home (-2.81), while **Mario Andretti** and **Nigel Mansell** also performed significantly better on home soil. The home crowd effect appears to be a real phenomenon in F1.

![result](screenshots/6.png)

---

## SQL Techniques Used
- `JOIN` (INNER, LEFT)
- `GROUP BY` + aggregate functions (`COUNT`, `AVG`, `MIN`, `SUM`)
- Window Functions (`RANK`, `SUM OVER`, `PARTITION BY`)
- CTE (`WITH`)
- `FILTER`, `CASE WHEN`
- `HAVING`
- Type casting (`::numeric`, `::integer`)
