# Cyclistic Bike-Share Analysis: Casual vs. Member Riders

An analysis of **6,012,529 total rides** comparing how **annual members** and **casual riders** use Cyclistic bikes, focused on **how to convert casual riders into annual members**.

## 📊 Interactive Dashboard
View the full interactive dashboard on Tableau Public:  
**[Cyclistic Bike-Share Analysis](https://public.tableau.com/views/CyclisticBike-ShareAnalysis_17975103436300/CyclisticBike-ShareAnalysisCasualvs_MemberRiders?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

![Cyclistic Dashboard](dashboard.png)

## Key Findings
- **Overall Split:** Annual members account for **3,897,994 rides (~65%)**, while casual riders account for **2,114,535 rides (~35%)**.
- **Usage Purpose (Commuting vs. Leisure):** Members drive consistent weekday volume with sharp commuter spikes at **8 AM** (~280K) and **5 PM** (~420K). Casual riders peak on weekends (**Saturday**: 448,245 rides) and build steadily into a single afternoon peak (~200K at 5 PM).
- **Seasonal Peaks:** Both groups surge in summer and dip in winter. Members peak in **August** (511,153 rides); casual riders peak in **July** (346,209 rides).
- **Station Locations:** Casual riders cluster at tourist and lakefront landmarks—led by **Navy Pier** (49,638), **DuSable Lake Shore Dr & Monroe St** (28,629), and **Michigan Ave & Oak St** (20,705). Members concentrate around downtown transit hubs like **Canal St & Madison St** (22,699) and **State St & Chicago Ave** (22,166).
- **Bike Preferences:** Both segments strongly prefer **electric bikes** over classic bikes (2,662,266 member e-bike rides vs. 1,565,862 casual e-bike rides).

## How to Turn Casual Riders into Annual Members
1. **Launch a Weekend & Summer Membership Tier:** Offer a lower-cost *Seasonal* (May–September) or *Weekend Pass* that fits casual riders' leisure habits, then upsell them to a full annual plan with a loyalty discount.
2. **Deploy On-Site Promotions at Top Casual Hubs:** Place QR-code discount banners at **Navy Pier**, **DuSable Lake Shore Dr & Monroe St**, and **Millennium Park** highlighting side-by-side cost savings of an annual plan versus repeated single rides.
3. **Make E-Bike Savings the Core Upgrade Hook:** Because electric bikes account for **1,565,862 casual rides**, advertise waived unlock fees or discounted per-minute e-bike rates exclusively for annual members.
4. **Trigger Personalized In-App Prompts:** Send automated offers after a casual rider's 3rd or 4th weekend/afternoon ride showing how much money they would have already saved by switching to an annual membership.

## Tools & Data
- **Data Cleaning & Aggregation:** SQL (exported summary CSVs: `01_overall_summary.csv` through `07_top_member_stations.csv`)
- **Visualization:** Tableau Public

View the full BigQuery SQL cleaning and analysis script: [sql/cyclistic_analysis.sql](sql/cyclistic_analysis.sql)
