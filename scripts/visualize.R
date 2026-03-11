# =============================================================
# PROJECT: Global Economy & Trade Visualization
# DATA:    World Bank Open Data via WDI package
# =============================================================

# --- 1. Install & Load Packages ------------------------------
packages <- c("WDI", "tidyverse", "scales", "viridis", "patchwork")
to_install <- packages[!packages %in% rownames(installed.packages())]
if (length(to_install)) install.packages(to_install, quiet = TRUE)
lapply(packages, library, character.only = TRUE)

theme_set(
  theme_minimal(base_size = 13) +
    theme(
      plot.title    = element_text(face = "bold", size = 14),
      plot.subtitle = element_text(color = "grey40", size = 11),
      panel.grid.minor = element_blank(),
      plot.margin   = margin(12, 12, 12, 12)
    )
)

# --- 2. Download Data from World Bank -----------------------
# Indicators:
#   NY.GDP.PCAP.CD  = GDP per capita (current USD)
#   NE.TRD.GNFS.ZS  = Trade (% of GDP)
#   NE.EXP.GNFS.ZS  = Exports (% of GDP)
#   NE.IMP.GNFS.ZS  = Imports (% of GDP)
#   SP.POP.TOTL     = Population

countries <- c("US", "CN", "DE", "IN", "BR", "NG", "JP", "GB")

cat("Downloading World Bank data...\n")
raw <- WDI(
  country   = countries,
  indicator = c(
    gdp_pc   = "NY.GDP.PCAP.CD",
    trade_pct= "NE.TRD.GNFS.ZS",
    export   = "NE.EXP.GNFS.ZS",
    import   = "NE.IMP.GNFS.ZS",
    pop      = "SP.POP.TOTL"
  ),
  start = 2000, end = 2022,
  extra = TRUE   # includes region, income level
) %>%
  filter(!is.na(gdp_pc)) %>%
  mutate(
    trade_balance = export - import,
    country = recode(country,
      "United States" = "USA",
      "United Kingdom" = "UK",
      "Nigeria" = "Nigeria"
    )
  )

cat("✓ Data loaded:", nrow(raw), "rows\n\n")

# --- 3. PLOT 1: GDP per Capita Over Time ---------------------
p1 <- raw %>%
  filter(!is.na(gdp_pc)) %>%
  ggplot(aes(year, gdp_pc, color = country)) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 1.2, alpha = 0.6) +
  scale_y_continuous(labels = label_dollar(scale = 1e-3, suffix = "K")) +
  scale_color_viridis_d(option = "turbo", begin = 0.05, end = 0.95) +
  labs(
    title    = "GDP per Capita (2000–2022)",
    subtitle = "Current USD — World Bank",
    x = NULL, y = "GDP per Capita (USD)", color = NULL
  )

# --- 4. PLOT 2: Trade as % of GDP (latest year) -------------
p2 <- raw %>%
  filter(year == max(year), !is.na(trade_pct)) %>%
  arrange(desc(trade_pct)) %>%
  ggplot(aes(reorder(country, trade_pct), trade_pct, fill = trade_pct)) +
  geom_col(width = 0.65, show.legend = FALSE) +
  geom_text(aes(label = paste0(round(trade_pct, 1), "%")),
            hjust = -0.15, size = 3.8) +
  coord_flip(clip = "off") +
  scale_fill_viridis_c(option = "C", begin = 0.2, end = 0.85) +
  scale_y_continuous(expand = expansion(mult = c(0, 0.18))) +
  labs(
    title    = "Trade Openness (% of GDP)",
    subtitle = paste("Most recent year:", max(raw$year, na.rm = TRUE)),
    x = NULL, y = "Trade (% of GDP)"
  )

# --- 5. PLOT 3: Trade Balance Over Time ----------------------
p3 <- raw %>%
  filter(!is.na(trade_balance)) %>%
  ggplot(aes(year, trade_balance, color = country)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "grey50") +
  scale_color_viridis_d(option = "turbo", begin = 0.05, end = 0.95) +
  labs(
    title    = "Trade Balance (Exports minus Imports, % of GDP)",
    subtitle = "Positive = trade surplus | Negative = trade deficit",
    x = NULL, y = "Trade Balance (% of GDP)", color = NULL
  )

# --- 6. PLOT 4: GDP per Capita vs Trade Openness (bubble) ---
p4 <- raw %>%
  filter(year == max(year), !is.na(gdp_pc), !is.na(trade_pct), !is.na(pop)) %>%
  ggplot(aes(trade_pct, gdp_pc, size = pop, color = country, label = country)) +
  geom_point(alpha = 0.75) +
  geom_text(vjust = -1, size = 3.5, show.legend = FALSE) +
  scale_y_continuous(labels = dollar_format(scale = 1e-3, suffix = "K")) +
  scale_size_continuous(range = c(4, 18), guide = "none") +
  scale_color_viridis_d(option = "turbo", begin = 0.05, end = 0.95) +
  labs(
    title    = "Trade Openness vs. GDP per Capita",
    subtitle = "Bubble size = population",
    x = "Trade (% of GDP)", y = "GDP per Capita (USD)", color = NULL
  )

# --- 7. Save Plots -------------------------------------------
ggsave("output/01_gdp_per_capita.png",    p1, width = 9, height = 5, dpi = 150)
ggsave("output/02_trade_openness.png",    p2, width = 8, height = 5, dpi = 150)
ggsave("output/03_trade_balance.png",     p3, width = 9, height = 5, dpi = 150)
ggsave("output/04_gdp_vs_trade_bubble.png", p4, width = 9, height = 6, dpi = 150)

# Combined dashboard
combined <- (p1 | p2) / (p3 | p4) +
  plot_annotation(
    title   = "Global Economy & Trade Dashboard",
    caption = "Source: World Bank Open Data (WDI)",
    theme   = theme(plot.title = element_text(size = 16, face = "bold"))
  )

ggsave("output/00_dashboard.png", combined, width = 16, height = 10, dpi = 150)

cat("✓ All plots saved to output/\n")
cat("  → Open output/00_dashboard.png for the full dashboard\n")
