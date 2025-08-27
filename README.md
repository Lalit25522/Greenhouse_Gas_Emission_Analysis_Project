# Greenhouse Gas Emissions Analysis

## 1. Dataset Overview
For this project, a **publicly available dataset on greenhouse gas (GHG) emissions** was obtained from the **data.gov.uk** portal.  

- **Time period:** 2005–2022  
- **Scope:** Local authorities and regions across the United Kingdom  
- **Categories:** Emissions by industrial, commercial, and domestic activities  
- **Size:** 6,498 rows and 50 columns  
- **Unit:** Kilotonnes of carbon dioxide equivalent (kt CO₂e)  
- **Source sheet used:** `1_1` sheet (selected due to detail and completeness)  

### Reasons for Selection
- Official government source → credible and reliable  
- Detailed coverage across sectors and regions  
- Complete dataset (no missing values)  
- Suitable for **long-term trend analysis**  

### Data Cleaning
- Removed **rows containing regional totals** to avoid skewed comparisons  
- Retained **zero values**, as they represent actual reported figures (not missing data)  
- Used only a **subset of columns** for clarity in visualisations  

**Outcome:** Dataset supports exploration of emission trends and key contributing sectors over time.  

---

## 2. Design Considerations
The aim of this project was to **derive insights from emissions data** and design clear, meaningful visualisations.  

### Audience
- **General public** → raise awareness of sector contributions to emissions  
- **Government & environmental organisations** → support monitoring, policy-making, and interventions  

### Visualisation Approach
- **Initial testing:**  
  - Line charts → cluttered and hard to read with multiple overlapping sources  
  - Column charts → clearer representation of sectoral emissions  

- **Final choice:** Column charts adopted as the **primary format**  
- **Colour theme:** Dark2 → consistent and distinguishable across sources  
- **Regional comparisons:**  
  - England’s emissions were far higher than Wales, Scotland, and Northern Ireland  
  - Grouped emissions by region → improved readability and preserved insights  

- **Static first, then interactive:**  
  - Static charts used for initial analysis  
  - Interactive versions created with **Plotly** → allows dynamic exploration  

---

## 3. Final Visualisation
The final output is an **interactive dashboard** created with Plotly subplots.  

### Key Features
- **Faceted line charts** (top):  
  - Split emissions by region and source over time  
- **Interactive legend:**  
  - Users can toggle between emission sources  
  - Only the 7 main sources shown by default for clarity  
- **Column charts:**  
  - Show sectoral contributions within regions and across years  

### Key Insights
- UK’s **total GHG emissions declined steadily** from 2005 to 2022  
- **Sector-level analysis:** identifies industries/activities that remain major contributors  
- **Regional breakdowns:** England consistently reports higher totals than other nations  

**Result:** Balanced **readability, interactivity, and depth of analysis**, making the dashboard useful for both **public engagement** and **policy discussions**.  
