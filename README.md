# CRM Sales Pipeline Analytics

Data Analyst portfolio project by **Kevin Ahmad Revaldi** (S1 Informatics Engineering, ITATS — GPA 3.68/4.00).

Dataset: [CRM Sales Opportunities](https://mavenanalytics.io/data-playground/crm-sales-opportunities) from Maven Analytics Data Playground (source: data.world, Public Domain). 8,800 sales opportunities, 30 sales agents, 86 accounts, 7 products, 2017.

Tools: SQL (SQLite); queries in `sql/`, result sets in `results/`, visual dashboard in `dashboard/`. Every figure below is reproducible from the queries.

## Findings

### 1. A healthy pipeline that closes in ~7 weeks (`sql/01_pipeline_win_rate.sql`)
Of 8,800 opportunities, 48.2% are Won, 28.1% Lost, 18.1% Engaging, 5.7% Prospecting. The **win rate on closed deals is 63.2%** (4,238 won / 6,711 closed). Won deals take **51.8 days** on average from engage to close; lost deals die faster (41.5 days) — losses surface early, wins need nurturing.

### 2. One agent carries 2.4× the next (`sql/02_agent_product_performance.sql`)
- **Darcel Schlecht** (Central, mgr Melvin Marxen): 747 deals, **$1,153,214 revenue** — 2.4× the second-best agent (Vicki Laflamme, $478,396). Volume, not win rate, is the differentiator: top agents cluster at 62–65% win rate.
- **GTXPro is the revenue engine**: $3,510,578 (35% of won revenue) at a $4,816 average close. GTX Plus Pro adds $2,629,651. Together the GTX Pro line is 61% of revenue.
- **GTK 500 is a whale product**: only 40 deals but $26,707 average close — a specialist motion, not a volume play.
- **MG Special sells volume at no margin signal**: 793 wins at $55 average — 19% of all wins, 0.4% of revenue. Candidate for bundling into larger deals.

### 3. Sectors are balanced; retail leads (`sql/03_sector_forecast.sql`)
Retail is the top sector ($1,867,528; 63.1% win rate), followed by technology ($1,515,487) and medical ($1,359,595). Win rates are tightly clustered (61–65%) across all ten sectors — sector mix is not the lever; agent capacity and product mix are.

### 4. Open pipeline forecast: ≈ $3.13M weighted
2,089 open deals (1,589 Engaging + 500 Prospecting) carry a gross value of **$4,956,861** at product-average won values; weighted at the 63.2% historical win rate, the forecast is **$3,130,261** ($2,453,282 Engaging + $676,979 Prospecting). Quarterly won revenue peaked in Q2 2017 ($3,086,111) and held ~$2.8–3.0M through Q4.

## Recommendations
1. Replicate Darcel Schlecht's book-building: top-agent win rates are similar, so pipeline volume per agent is the growth lever — audit how Central region sources deals.
2. Protect the GTX Pro line (61% of revenue): prioritize GTXPro/GTX Plus Pro in Engaging-stage deals; attach MG Special as a bundle sweetener instead of selling it standalone.
3. Treat GTK 500 as a named-account motion: 40 deals at $26.7k deserve senior-agent coverage, not general pipeline.
4. Work the 1,589 Engaging deals first: they hold 78% of the weighted forecast; deals still open past ~52 days (the average won cycle) should get an explicit close-or-kill review.

## Data notes
- `GTXPro` appears in the pipeline but has no row in the products table (list price unknown); revenue uses actual close values.
- Sector label `technolgy` is spelled that way in the source data and kept as-is.
- 86 distinct accounts appear in the pipeline; the accounts table holds 85 (one pipeline account has no account record and is excluded from the sector cut).

## Repository layout
- `sql/` — one query file per business question
- `results/` — CSV output of every query
- `dashboard/` — visual dashboard (HTML)
- `data/` — source CSVs and the SQLite database
