# Portfolio project by Yupu (Victor) Cao | July 2026
# Email: VictorCaoYP@gmail.com
# LinkedIn: [linkedin.com/in/yupu-cao](https://linkedin.com/in/yupu-cao)
# Tableau Public: [public.tableau.com/app/profile/yupu.cao](https://public.tableau.com/app/profile/yupu.cao)

# Bay Area Asian Restaurant: Operational Analysis

A 92-day analysis of daily sales at a Bay Area Asian restaurant (anonymized at the owner's request), integrating Chowbus revenue with weather and holiday data. The goal was to move past "we're busier on weekends" intuition and quantify what actually drives revenue — day-of-week, channel mix, weather, holidays, and delivery-platform dependency — then translate the patterns into concrete staffing and channel recommendations.

## Business Questions

- Which days of the week drive the most and least revenue, and how large is the gap?
- How does revenue split across channels (delivery, dine-in, take-out), and which channel is most volatile?
- Do weather conditions affect total revenue, or just the mix of channels?
- How do major holidays compare to a normal-day baseline?
- Which third-party delivery platforms drive the most volume, and is dependency growing?

## Data

- **Source:** Restaurant point-of-sale system, AKA Chowbus
- **Period:** March 1 – May 31, 2026 (92 consecutive days)
- **Weather data:** NOAA, retrieved via visualcrossing.com and joined on date
- **Holiday tags:** Manually added for major US holidays falling within the window (St. Patrick's Day, Easter, Mother's Day, Memorial Day)

Each daily record includes revenue and order counts split by channel, daily weather conditions, and a holiday flag. Calculated fields group days into weather categories (Rainy vs. Clear/Cloudy) and holiday vs. non-holiday.

## Approach

Raw POS exports were cleaned and structured in Excel, then joined to daily weather data on date. Analysis and visualization were built in Tableau, using calculated fields to derive weather categories, holiday flags, and a day-of-week deviation-from-average measure. The equivalent aggregation logic is reproduced in SQL (`Restaurant_Revenue.sql`) to document the analytical steps independently of the Tableau workbook. The emphasis throughout is on analytical reasoning — isolating which signals matter and which don't — rather than technical complexity.

## Key Findings

### 1. Day-of-week is the strongest revenue driver

Average daily revenue ranges from about **$5,311 on Tuesday to $8,680 on Saturday** — roughly a **63% spread** between the slowest and busiest days. The weekend block (Friday–Sunday) sits **16–28% above the weekly average**, while Tuesday and Wednesday are structurally the slowest. Across the full period, daily revenue ranged from a low of **$3,729** to a high of **$11,432**. Notably, that single peak day was a regular late-March Saturday, not a holiday — day-of-week alone accounts for most of the variation.

### 2. Channel mix is the second strongest signal

Delivery is the stable baseline across every day of the week (roughly $2,700–$3,400 average). **Dine-in is by far the most volatile channel**, swinging about **3x** between its Tuesday low (~$1,178) and Saturday high (~$3,579). Take-out follows the weekend pattern but with lower amplitude. The operational takeaway: delivery can be staffed as a constant, while weekend dine-in is the variable that demands the most flexibility.

### 3. Weather shifts channel mix without affecting total revenue

This is the analysis's most useful finding. On rainy days, **dine-in revenue drops ~13%**, but **delivery (+7%) and take-out (+4%) absorb the difference** — leaving **total revenue essentially flat** (clear days averaged $6,776; rainy days $6,791, a 0.2% difference). Weather is therefore an *operational* signal (how to allocate staff across the floor vs. delivery/pickup), not a *revenue-forecasting* signal. Within the rainy sample, weekend days still outperformed weekday days, confirming that day-of-week dominates weather as a predictor. *(Note: Based on 9 rainy days vs. 83 clear days. Findings are directional, not statistically significant.)*

### 4. Holiday impact is event-specific, not universal

Holidays cannot be treated as a uniform "boost." Against a non-holiday baseline of ~$6,750:

- **Mother's Day** was the standout at **~$9,734 (+44%)**
- **Easter** also lifted to **~$8,881 (+32%)**
- **Memorial Day** was near baseline (~$6,471, −4%)
- **St. Patrick's Day** *underperformed* at **~$4,460 (−34%)**

Note that both Mother's Day and Easter fell on Sundays, which are naturally strong days — so part of that lift reflects day-of-week, not the holiday alone. The practical lesson stands: each holiday needs its own preparation strategy rather than a blanket assumption.

### 5. Third-party platform dependency is growing

DoorDash is the dominant delivery platform and its lead is widening. Its share of platform **orders grew from ~61% in March to ~71% in May**, and its monthly **revenue rose from ~$66K to ~$84K** over the same span — outpacing every other platform, several of which declined. This concentration is a strategic risk: platform pricing and algorithm changes flow directly to the bottom line, and the restaurant's own commission-free website channel remains comparatively underused.

## Recommendations

### Staffing

- **Trim midweek shifts.** Tuesday and Wednesday run ~35% below Saturday's revenue but likely carry similar staffing; one fewer shift on these days is worth testing.
- **Reinforce weekends.** Saturday handles substantially more volume than midweek — adding peak-hour floor support is likely justified.
- **Adjust by weather with mix, not headcount.** On rainy days, shift labor from the dine-in floor toward delivery and take-out support. Total demand holds steady; only its shape changes.

### Channel Strategy

- **Monitor platform dependency.** With DoorDash approaching ~70% of platform orders, track its commission terms closely and treat concentration as a managed risk.
- **Push commission-free direct take-out.** The restaurant's own website carries no platform commission and is underutilized relative to third-party delivery.
- **Protect weekend dine-in.** It carries the highest margins of any channel/day combination — no platform commission and larger tickets.

### Event Planning

- **Treat Mother's Day as a major event.** A ~44% lift justifies advance prep: special menu, extra staff, and marketing in the preceding weeks.
- **Don't over-invest in St. Patrick's Day.** It underperformed the baseline; plan it as a typical day.
- **Staff Easter and Memorial Day as normal weekends,** not exceptional events — performance was at or near baseline once day-of-week is accounted for.

## Limitations

- **Small rainy-day sample (n = 9).** Weather findings are directional, not statistically robust. A full year of data would substantially strengthen them.
- **Three-month window (spring only).** Summer patterns and the November–December holiday season are not represented.
- **Confounded variables.** Most rainy days fell on weekdays, and the two lifting holidays fell on Sundays, so weather, day-of-week, and holiday effects are partially entangled. A larger dataset would allow proper controls.
- **Small holiday sample.** Only four major holidays fell in the window; holiday conclusions are limited to these specific events.
- **No hour-of-day granularity.** Peak-hour analysis was out of scope without finer-grained POS export.
- **Single location.** Findings are specific to this restaurant's customer base, menu, and location and do not generalize to the industry.

## Future Work

- Expand to 12 months of data for seasonal coverage and stronger statistical power.
- Add hour-of-day analysis to surface peak-hour staffing needs.
- Layer commission rates onto platform revenue to compare true *profit* per channel, not just revenue.
- Compare actual staffing schedules against demand to quantify potential savings.
- Build a simple forecasting model using day-of-week, weather, and event flags as predictors.

## Tools

- **Tableau Public** — visualization and dashboards
- **Excel** — data cleaning and preparation
- **SQL** — aggregation logic (see 'Restaurant_Revenue.sql')

## Live Dashboard

[View the interactive dashboards on Tableau Public](https://public.tableau.com/app/profile/yupu.cao/viz/Revenue_Analysis_17834882790120/RestaurantOperationsA92-DaySalesAnalysis)

## Files in this Repository

- `revenue_analysis.twbx` — Tableau workbook (packaged)
- `March_May_Revenue.xlsx` — Daily sales data, daily weather data, and monthly platform order and revenue data
- `Restaurant_Revenue.sql` — SQL equivalents of the Tableau aggregations
- `screenshots/` — Dashboard visuals
