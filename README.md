# 🌍 Global Economy & Trade Visualization
### A Data Visualization Project in R using World Bank Open Data

---

## 📌 Project Overview

This project analyzes and visualizes **global economic performance and trade
patterns** across 8 major economies from 2000 to 2022. It uses live data
pulled directly from the **World Bank Open Data API** via the `WDI` R package
— no manual downloads or account registration required.

The project produces 4 publication-quality charts and a fully rendered
**R Markdown HTML report** with written interpretations for each visualization.

---

## 🎯 Research Questions

1. How has **GDP per capita** evolved across major economies over two decades?
2. Which countries are the most **trade-open** relative to their GDP?
3. How have **trade balances** (surplus vs. deficit) shifted since 2000?
4. Is there a relationship between **trade openness and national prosperity**?

---
---

## 📦 Requirements

### R version
R 4.0 or higher is recommended.

### Packages
All packages are installed automatically when you run the scripts. They are:

| Package | Purpose |
|---|---|
| `WDI` | Downloads World Bank indicator data |
| `tidyverse` | Data wrangling and ggplot2 visualization |
| `scales` | Axis formatting (dollar signs, percentages) |
| `viridis` | Colorblind-friendly color palettes |
| `patchwork` | Combines multiple ggplot charts into one layout |
| `rmarkdown` | Renders the `.Rmd` report to HTML |

### Internet connection
Required only once to download data from the World Bank API. After first run,
you can save the `raw` object and reload locally.

---

## 🚀 How to Run

### Option A — Just the charts (quickest)

```r
# 1. Set your working directory to the project folder
setwd("path/to/economy_viz")

# 2. Run the visualization script
source("scripts/visualize.R")

# 3. Find your charts in the output/ folder
```

### Option B — Full HTML report (recommended)

```r
# 1. Set your working directory
setwd("path/to/economy_viz")

# 2. Install rmarkdown if needed
install.packages("rmarkdown")

# 3. Render the report
rmarkdown::render("report.Rmd")

# 4. Open the generated report.html in your browser
```

---

## 📊 Visualizations

### 1. GDP per Capita Over Time (`01_gdp_per_capita.png`)
A line chart showing how GDP per capita (current USD) has changed from 2000
to 2022 for all 8 countries. Highlights the divergence between high-income
economies and rapidly growing developing nations like China and India.

### 2. Trade Openness (`02_trade_openness.png`)
A horizontal bar chart ranking countries by trade as a percentage of GDP in
the most recent year. Shows which economies are most integrated into global
trade relative to their size.

### 3. Trade Balance (`03_trade_balance.png`)
A line chart tracking the difference between exports and imports (as % of GDP)
over time. Countries above zero run a trade surplus; below zero is a deficit.
Reveals structural patterns like Germany's persistent surplus and the USA's
persistent deficit.

### 4. GDP vs. Trade Openness Bubble Chart (`04_gdp_vs_trade_bubble.png`)
A scatter plot comparing trade openness against GDP per capita, where bubble
size represents population. Explores whether more trade-open economies tend
to be wealthier.

---

## 🌐 Data Source

**World Bank Open Data**
- Provider: The World Bank Group
- Access method: `WDI` R package (no API key or account needed)
- Coverage: 2000–2022
- URL: https://data.worldbank.org

### Indicators Used

| Indicator Code | Description |
|---|---|
| `NY.GDP.PCAP.CD` | GDP per capita (current USD) |
| `NE.TRD.GNFS.ZS` | Trade as % of GDP |
| `NE.EXP.GNFS.ZS` | Exports of goods and services (% of GDP) |
| `NE.IMP.GNFS.ZS` | Imports of goods and services (% of GDP) |
| `SP.POP.TOTL` | Total population |

---

## 🗺 Countries Covered

| Code | Country |
|---|---|
| US | United States |
| CN | China |
| DE | Germany |
| IN | India |
| BR | Brazil |
| NG | Nigeria |
| JP | Japan |
| GB | United Kingdom |

---

## 🐛 Known Issues & Fixes

**`object 'trade_pct' not found`**
Caused by older versions of the `WDI` package not supporting named indicators.
Fixed in the current version using explicit `rename()` after download.

**`Can't find method for |(e1, e2)`**
Caused by `patchwork` not being loaded explicitly. Fixed by calling
`library(patchwork)` directly instead of through `lapply`.

---

## 🔭 Possible Extensions

- Add more countries or regions (e.g. Africa, Southeast Asia)
- Extend the analysis to include inflation, FDI, or debt indicators
- Add interactive charts using `plotly` or `highcharter`
- Animate trends over time using `gganimate`
- Build a Shiny dashboard for dynamic country selection

---

*Project built with R · Data from World Bank Open Data · Visualizations with ggplot2 and patchwork*
