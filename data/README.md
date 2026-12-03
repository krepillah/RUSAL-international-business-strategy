# Data behind the supply analysis

[alumina-context.csv](alumina-context.csv) supplies the figures on [production coverage](../figures/alumina-balance.tex) and [purchases and costs](../figures/alumina-costs.tex). The rows are the full years 2021–2023, followed by the first halves of 2022 and 2023. The charts select rows by position, so preserve that order when editing the file.

| Column | Meaning | Unit |
| --- | --- | --- |
| `period` | Reporting period | FY = full year, H1 = first six months |
| `metal_kt` | Primary aluminium output | Thousand tonnes |
| `alumina_kt` | Attributable alumina output | Thousand tonnes |
| `purchase_volume_change_pct` | Year-on-year change in alumina purchase volume | % |
| `alumina_cost_usdm` | Reported alumina cost | $ million |
| `alumina_fob_usdt` | Alumina price, free on board | $ per tonne |
| `aluminium_lme_usdt` | London Metal Exchange aluminium price | $ per tonne |
| `segment_cost_usdt` | Aluminium segment cost per tonne | $ per tonne |

Blank cells indicate that the dataset gives no value for that period. Figure 1 estimates alumina requirements by multiplying primary aluminium output by two. Each figure’s source note identifies the reporting documents in the [bibliography](../references.bib).
