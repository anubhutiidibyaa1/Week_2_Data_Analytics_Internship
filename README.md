# Week_2_Data_Analytics_Internship
End-to-end retail sales analysis and interactive Power BI dashboard built using Excel, SQL, and Power BI.
Retail Sales Performance Analysis — Week 2 Data Analytics Internship

An end-to-end retail sales analysis and interactive Power BI dashboard built using Excel, SQL (MySQL), and Power BI. This project evaluates Q1 retail performance across product lines, branches, and monthly trends to uncover key revenue drivers and actionable growth opportunities.

Repository Structure

Show Code
Download diagram SVG

Business Metrics Summary (Q1 Overview)


Metric	Value	Key Takeaway
Total Sales
	322.97K	Strong overall Q1 revenue across 3 branches
Total Profit (Gross Income)
	15.38K	Consistent 4.76% gross margin across product lines
Total Transactions
	1,000	High customer volume across Q1
Median Order Value
	253.85	Typical transaction size after accounting for outliers
Mode Order Quantity
	10 items	Bulk purchases represent the most frequent basket size
Top Product Line
	Food & Beverages (56.14K)	Highest revenue and profit contributor
Lowest Product Line
	Health & Beauty (49.19K)	Lowest overall sales volume in Q1

Business Metrics Summary (Q1 Overview)Export to Sheets

Dashboard Preview

(Note: Open 04_PowerBI_Dashboard/Retail_Sales_Dashboard.pbix in Power BI Desktop to interact with branch, product line, and monthly filters.)

Key Business Observations (SQL Analysis)

1. Category Revenue Concentration: Food and Beverages leads all six product categories with 56.14K in total sales, outperforming the lowest category (Health and Beauty at 49.19K) by nearly 14%.
2. Balanced Regional Performance: Naypyitaw leads slightly in total revenue (111K), while Yangon (106K) and Mandalay (106K) perform at nearly identical levels, showing steady demand across all locations.
3. Underperforming Category Opportunity: Health and Beauty generates the lowest sales and gross income, indicating a clear gap in product visibility, promotions, or cross-selling compared to everyday essentials.

Five Key Business Findings

1. Q1 Monthly Dip & Recovery: Sales peaked in January (~116K), experienced a seasonal dip in February (~97K), and rebounded strongly in March (~109K).
2. Food & Beverages Drives Core Stability: High repeat demand and strong profit margins make Food and Beverages the primary anchor of store traffic.
3. Bulk Basket Behavior: With a mode order quantity of 10 units and a median sale of 253.85, customers frequently buy in multi-item bundles rather than single-item trips.
4. Even Branch Distribution: No single branch relies on extreme outliers; revenue is distributed evenly across Naypyitaw, Yangon, and Mandalay.
5. Health & Beauty Lag: Despite steady foot traffic in other departments, Health and Beauty underperforms in both total revenue (49.19K) and profit contribution.

Actionable Business Recommendations

1. Launch Cross-Category Bundling: Pair high-traffic Food and Beverages purchases with targeted discounts or loyalty promotions on Health and Beauty items to boost basket value and lift underperforming category sales.
2. Run Targeted February Promotional Campaigns: Introduce mid-quarter flash sales or bundle offers during February to offset the post-January revenue dip (~97K) and smooth out Q1 cash flow.

Tools & Workflow

• Microsoft Excel: Data cleaning, duplicate/missing-value checks, and descriptive statistical analysis (mean, median, mode).
• SQL (MySQL): Aggregations, GROUP BY category/branch breakdowns, and trend querying.
• Power BI: Data modeling, DAX KPI cards, and interactive visual storytelling.
