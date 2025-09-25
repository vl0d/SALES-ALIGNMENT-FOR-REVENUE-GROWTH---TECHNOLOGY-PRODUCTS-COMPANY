# **Revenue Optimization – Technology Products Company**

As a Data Analyst working for a Technology Products Company, I was tasked with answering a critical question from stakeholders: How can we improve profitability by better assigning sales agents to products and company sectors?

This project analyzes sales performance from late 2016 through the end of 2017.
The objective is to identify high-potential sectors, evaluate agent effectiveness, and assess product success. These insights are then combined into strategic assignments that align agents, products, and sectors to drive growth.

Using PostgreSQL, VS Code, and Power BI, the project transforms raw sales data into actionable recommendations for resource allocation and revenue optimization.

# **Project Overview 📖**

In order to create an easy-to-follow structure, the project is split into five key analyses:
    
- **Key Metrics** - Provided a general overview of the company's performance over time and efficiency metrics 

- **Sector Analysis** – Classifying sectors by revenue and deal size.

- **Agent Analysis** – Evaluating agents within sectors.

- **Product Analysis** – Assessing product performance.

- **Assignment Recommendations** – Aligning agents, products, and sectors for maximum impact.


## **Process ⚙️**

- Wrote SQL queries in PostgreSQL using VS Code to clean, aggregate, and classify data.

- Imported query results into Power BI.

- Built an interactive dashboard with drilldowns for sectors, agents, and products.

- Applied business logic to recommend optimal assignments.


## **Introduction & Key Metrics 📈**

<img src="./Dashboard Images//key_metrics.png" alt="Key Metrics Overview" width="750"/>

This page provides stakeholders an overview of the company’s performance over time, tracking both sales revenue and the number of opportunities. 

It also includes efficiency indicators such as the average, minimum, and maximum days required to close a deal. These metrics establish a baseline for understanding overall business health and set the context for deeper analysis.


## **Sector Analysis 🏭**
<img src="./Dashboard Images//sector_classification.png" alt="Sector Analysis" width="750"/>

By comparing total revenue and average revenue per opportunity, management can quickly identify which markets are most promising, where to scale operations, and which sectors require a different sales approach.

Sectors are classified to identify the most promising industries:

- **Volume Driven Sectors** → High total revenue (top 25% of sectors by total sales), regardless of deal size.

- **Value Driven Sectors** → High average revenue per opportunity (top 25% of sectors by deal value) but lower total revenue.

- **Regular Sectors** → Sectors that do not stand out in either sales volume or deal value.

## **Agent Analysis 👩‍💼👨‍💼**
<img src="./Dashboard Images//agent_classification.png" alt="Agent Analysis" width="750"/>

This view highlights which salespeople are best suited to handling high-volume pipelines, managing large-value deals, or excelling across both. Managers can use this insight to optimize agent assignments and improve team efficiency.

Agents are evaluated within their sectors and classified as:

- **High Performing Agents** → Strong across total sales and average deal value.

- **Volume Driven Agents** → Many opportunities but lower average deal value.

- **Value Driven Agents** → Fewer opportunities but high average deal value.

- **Regular Agents** → Agents not meeting other criteria.

## **Product Analysis 📦**
<img src= "./Dashboard Images//product_classification.png" alt="Product Performance" width="750"/>

The analysis reveals which products consistently generate strong revenue, attract significant customer interest, or have untapped potential. This helps guide product prioritization, marketing focus, and inventory strategy.

Products are classified based on their performance within key sectors:

- **High Performing Products** → High total sales AND high opportunity count (above 75th percentile), with at least 3 opportunities.

- **High Demand Products** → High opportunity count (above 75th percentile), with at least 3 opportunities.

- **High Selling Products** → High total sales (above 50th percentile), with at least 3 opportunities.

- **Regular Products** → Products with 2 or fewer opportunities or not meeting other criteria.


## **Agent-Product-Sector Assignments 🔗**
<img src= "./Dashboard Images//final_assignments.png" alt="Agent-Product-Sector Assignments" width="750"/>

The conclusion brings together all classifications, recommending which agents should sell which products in each type of sector. This ensures resources are deployed strategically, aligning strengths to maximize revenue.

Assignment logic aligns agents, products, and sectors to maximize sales impact:

- **Volume Driven Sectors**: Assign Volume Driven Agents and High Performing Agents to all products except Regular Products (High Performing, High Selling, High Demand).

- **Value Driven Sectors**: Assign Value Driven Agents and High Performing Agents to all products except Regular Products.


## **Key Insights at a Glance 📊**

**Sector Analysis** → Volume Driven sectors generate the highest revenue, while Value Driven sectors deliver the most valuable deals per opportunity.

**Agent Analysis** → High Performing Agents excel across both volume and value, while others specialize in either many small deals (Volume Driven) or fewer high-value deals (Value Driven).

**Product Analysis** → Only a subset of products consistently drive growth, with High Performing and High Demand products showing the strongest contribution.

**Assignments** → Matching agents to the right products within the right sectors leads to more efficient resource allocation and higher profitability.

## **Skills and Tools Applied 🛠**

- SQL – Complex queries to clean, aggregate, and classify sales data.

- VS Code – Writing and maintaining SQL scripts.

- PostgreSQL – Data management and analysis at scale.

- Power BI – Interactive dashboards and data visualizations.

- Data Analysis – Identifying trends, opportunities, and key drivers of performance.

- Storytelling – Turning raw data into actionable business insights.

## **How to Use the Dashboard**

- **Drill down** by sector, agent, or product to explore detailed performance metrics.
- **Check assignment recommendations** to see which agents should focus on which products in each sector.
- **Navigate** between pages of the dashboard using the **buttons in the top corners**.


## **Project Resources 🔗**

**[Raw Data](./Raw%20Data/)** – Original sales datasets used for analysis.

**[SQL Views Queries Explained Folder](./Queries%20Explained%20with%20Business%20Logic/)**
-Step-by-step explanation of each view and calculation.

**[SQL DDL and Data Cleaning Queries Folder](./Creating%20Tables%20and%20Data%20Cleaning/)** 
- Queries for creating the tables and SQL scripts to clean, standardize, and prepare the data.

**[Power BI Dashboard](./Power%20BI%20Dashboard.pbix)**
- Interactive dashboard with visualizations and classifications.

**[Dashboard Images](./Dashboard%20Images/)**
- Screenshots and visual assets used in this README.


## **Conclusion 🏁**

Stakeholders now have a clear framework to:

- Identify growth sectors,

- Evaluate agent strengths,

- Select high-performing products

- Deploy resources strategically across the business.

The interactive Power BI dashboard transforms raw sales data into a scalable, targeted sales strategy—helping the company maximize efficiency, focus on high-potential opportunities, and ultimately increase revenue.