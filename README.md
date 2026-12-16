# **Understanding Green Space Data**

*A primer for the green space area-level enhancement data sets: Where green space data come from, how its data files work, how to link them to further information, and what the known caveats are.*

# 1. Purpose of this document

This is a working reference for anyone pulling or reviewing area-level green space data. It's meant to sit alongside the variable summary workbook and answer the "why this table, why this caveat" questions before they come up individually. It's not a replacement for the TFPL documentation linked in Section 5.

“Parks.R” contains code for cleaning the raw data files.

# 2. Trust for Public Land ParkServe Data

The Trust for Public Land is a non-profit organization that has built and maintained a database for green space/park data spanning from 2012-2026 (Trust for Public Land 2026).

In the “ParkServe” data, there are three tiers of “completeness:”

| Group                                            | Completeness  | Frequency updated          | Number of Parks |
|--------------------------------------------------|---------------|----------------------------|-----------------|
| 100 most populous U.S. cities                    | Complete      | Annually                   | 92,506 (59.9%)* |
| Urban areas outside the 100 most populous cities | Near-complete | Monthly, if edit suggested | 61,881 (40.1%)* |
| Non-urban areas                                  | None          | Not Updated                | 146 (<0.1%)     |

*Note: estimates are based on 100 cities with highest number of parks, and may differ from ParkServe’s internal calculations. 

# 3. Measuring Parks

To qualify as a “park,” a location must meet the following criteria:

- Located outdoors

- A named destination (e.g. not an unnamed median or drainageway)

- Encourages informal public use (e.g., the public is encouraged to walk through and stay awhile)

- Encourages at least one ‘park-like’ activity such as socializing, enjoying nature, or play/exercise

The ParkServe data contains multiple geometries. **Parks** are the physical boundaries of the park and can be mapped to other areas (e.g. neighborhoods) to calculate green space proportions and so on. **Park Service Areas** are the Trust For Public Lands’ estimates of the area that is most likely to be served by the park, incorporating 10-minute walking routes to park entry points. An example Park Service Area is shown below:

<img src="images/parkserve_park_service_area.png" alt="Example Park Service Area: aerial map of a park outlined in green with red entry points and a black outline of its estimated service area" width="310" />

# 4. Caveats

Sites that do not meet the park criteria are kept in the database and identified by “Park Access” field values other than 3 (Open Access). These should be excluded for analysis.

# 5. Documentation 

Trust for Public Lands: [ParkServe Documentation](https://parkserve.tpl.org/downloads/ParkServe_Documentation_2026.pdf)

**References**

Trust for Public Land. 2026. “ParkServe.” tpl.org/parkserve.
