# Cyclistic Bike-Share Analysis: How Members and Casual Riders Differ

## Business Task
Cyclistic’s finance team has found that annual members are significantly more profitable than casual riders. The director of marketing believes future growth depends on converting existing casual riders into annual members rather than only acquiring new customers.

I was asked to determine how annual members and casual riders use Cyclistic bikes differently. These findings will support the marketing team’s recommendations to the executive team on strategies to increase annual memberships.

**Key stakeholders:**  
- Lily Moreno (Director of Marketing)  
- Cyclistic executive team  

**Question being answered:**  
How do annual members and casual riders use Cyclistic bikes differently?

**Scope and limitations:**  
The data does not contain personally identifiable information, so individual riders cannot be tracked across trips and we cannot see whether a casual rider later purchased a membership.

## Data
- Source: Public Divvy trip data (used as Cyclistic data for this case study)  
- Period: October 2025 to September 2026  
- Files: 12 monthly CSVs combined into one table  
- License: https://divvybikes.com/data-license-agreement

## Data Cleaning and Preparation
A data-quality check on the combined table (6,171,785 rows) identified the following issues:

- Negative or zero duration: 2,002 rides (0.03%) — Removed  
- Rides over 24 hours: 5,324 rides (0.09%) — Removed  
- Missing start station: 1,289,486 rides (20.9%) — Kept and flagged as “Unknown”  
- Missing end station: 1,355,487 rides (22.0%) — Kept and flagged as “Unknown”  

Negative and zero-duration rides, along with rides longer than 24 hours, were removed because they are almost certainly data errors. Together they represent less than 0.12% of the data. Rows with missing station names were retained (approximately 21% of rides) because missing stations are common with electric and dockless bikes; removing them would bias the results. Blank station names were recoded to “Unknown” for analysis.

The cleaned table is `cleaned_trips`.

## Analysis
Core analysis compared ride volume, average ride length, day-of-week and hour-of-day patterns, weekend versus weekday share, and top start stations between members and casual riders. A large share of rides have an unknown start station; these were retained and labeled “Unknown” so the top-station ranking reflects the full dataset.

## Key Findings
1. **Overall usage difference**  
   Members take more rides (approximately 4.0 million vs. 2.2 million) but shorter ones (11.9 minutes on average vs. 17.6 minutes for casuals). Casuals also concentrate more of their rides on weekends (37.3% of their rides vs. 23.3% for members).

2. **Timing patterns**  
   Members ride more consistently across weekdays with shorter average lengths, while casuals take longer rides, especially on weekends and during midday hours. Member volume is higher on weekdays; casual average ride length is highest on Sunday and in the late morning to early afternoon.

3. **Station patterns**  
   A large share of rides begin at unknown stations. Among named stations, popular tourist and waterfront locations appear more frequently for casual riders.

## Recommendations
1. **Targeted trial or discount for casual riders**  
   Offer a short free trial or weekend-focused membership discount to casual riders, particularly those who take longer rides on weekends, to lower the barrier to converting leisure use into annual memberships.

2. **Weekend and leisure-focused messaging**  
   Target casual riders with marketing that highlights the value of an annual membership for longer weekend and recreational rides (for example, unlimited weekend use or savings on longer trips). This aligns with the higher weekend share and longer average ride lengths observed among casuals.

3. **Station-based outreach**  
   Focus conversion campaigns or temporary membership offers at high-volume casual stations, particularly tourist and waterfront locations. These are the places where casual riders are already starting longer leisure trips.

## Dashboard

![Dashboard Summary](dashboard_summary.png)
![Hour Detail](dashboard_hour_detail.png)

An interactive Power BI dashboard was built from pre-aggregated summary tables to keep performance high. The main page includes:
- KPI cards for total rides, weighted average ride length, and weekend ride percentage
- A line chart of average ride length by day of week (Monday–Sunday) with member vs. casual comparison and markers
- A line chart of average ride length by hour of day
- A bar chart of top stations by rider type
- Slicers for member/casual and day of week

A drill-through page shows hour-of-day detail for any selected day. Standard tooltips are enabled on the charts.

DAX measures used:
- Total Rides
- Avg Ride Length (Weighted)
- Weekend Ride %
- Member Ride Share

The dashboard file and summary table queries are included in the project repository.

## Tools Used
SQL (cleaning and analysis), Power BI (visualization)
