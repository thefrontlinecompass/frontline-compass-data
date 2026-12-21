# Frontline Compass open data

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25494797.svg)](https://doi.org/10.5281/zenodo.25494797)

Open, sourced datasets on the Russia–Ukraine war, NATO's eastern flank and the energy war, maintained by the [Frontline Compass](https://thefrontlinecompass.com) newsroom. Updated daily from our live trackers.

| Dataset | Rows | What it covers | Live tracker |
|---|---|---|---|
| [`refinery-strikes.csv`](data/refinery-strikes.csv) | one per reported strike | Ukrainian drone and missile strikes on Russian oil refineries, export terminals, pumping stations and fuel depots since January 2024 | [Refinery strike tracker](https://thefrontlinecompass.com/trackers/refinery-strikes/) |
| [`eastern-flank-incidents.csv`](data/eastern-flank-incidents.csv) | one per incident | Russian hybrid activity against NATO's eastern members: airspace violations, undersea cable and pipeline damage, sabotage, arrests, border measures | [Eastern flank incidents](https://thefrontlinecompass.com/trackers/eastern-flank-incidents/) |
| [`peace-talks.csv`](data/peace-talks.csv) | one per event | Russia–Ukraine negotiations: meetings, proposals and statements | [Peace talks timeline](https://thefrontlinecompass.com/trackers/peace-talks/) |

Each file also ships as JSON in [`data/`](data/), and the same data is served live at `https://thefrontlinecompass.com/data/json/<name>.json`.

## Columns (CSV)

| Column | Meaning |
|---|---|
| `date` | Date of the event (`YYYY-MM-DD`). For a strike, the night it happened. |
| `date_precision` | `day`, or `month` when a source gives only the month (for example a monthly military summary; the date is then the 1st). |
| `item_key` | Stable ID of the facility or incident. Strikes on the same refinery share a key. |
| `kind` | Refinery strikes: `refinery`, `terminal`, `pumping`, `depot`. Eastern flank: `air`, `sea`, `sabotage`, `hybrid`, `border`. |
| `title`, `place`, `region`, `country` | Facility or incident name and location. |
| `lat`, `lon` | Approximate coordinates (WGS84). |
| `value` | Refinery strikes: yearly processing capacity, million tonnes, where published. |
| `operator`, `summary` | Operator of the facility; short description. |
| `source_names`, `source_urls` | The reports the row is based on, separated by ` \| `. |
| `article_url` | Our report on the event, where there is one. |

## How the data is compiled

A strike is listed when Ukraine's General Staff or Ministry of Defence, Russian officials, or two independent media or open-source sources report a hit on the facility. A listed strike **does not mean the facility was put out of action**; the linked sources describe any damage. Claims by either side are recorded as claims. Corrections: corrections@thefrontlinecompass.com.

## Use it

```python
import pandas as pd
url = "https://raw.githubusercontent.com/thefrontlinecompass/frontline-compass-data/main/data/refinery-strikes.csv"
df = pd.read_csv(url, skiprows=1)  # first line is the credit line
df.groupby("title").size().sort_values(ascending=False).head(10)
```

```js
const r = await fetch("https://thefrontlinecompass.com/data/json/refinery-strikes.json");
const { items } = await r.json();
```

## How to cite

Kell, A. (2026). *Frontline Compass open data: Russia–Ukraine war, energy war and NATO eastern flank trackers* [Data set]. Frontline Compass. Zenodo. https://doi.org/10.5281/zenodo.25494797

This DOI always resolves to the latest archived version; each release also has its own version DOI on Zenodo.

## Licence and credit

Data: [CC BY 4.0](LICENSE). Please credit **"Data: Frontline Compass (thefrontlinecompass.com)"** with a link to the tracker page. Citation metadata is in [`CITATION.cff`](CITATION.cff).

Related: [JSON API](https://thefrontlinecompass.com/api/v1/) · [MCP server for AI assistants](https://github.com/thefrontlinecompass/frontline-compass-mcp) · [Embeddable live maps](https://thefrontlinecompass.com/trackers/refinery-strikes/)
