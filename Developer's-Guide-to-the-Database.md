The WRES database is used by the WRES to support ingest and pairing of `observed`, `predicted`, and `baseline` data when conducting an evaluation. It is an application specific database setup and updated automatically by `Liquibase` upon executing an evaluation, with the schema modified to support changes to the WRES by the development team as needed. The WRES database allows for very large evaluations to be conducted using relatively limited RAM. While its rate of change may not be high, with potentially years between table changes, there will still be development cycles where changes are made to the schema of the database as part of the continuous delivery, iterative development approach employed by the WRES team.

# How do I incorporate a database in an execution of the WRES?

See [[Instructions for using a database in a WRES standalone execution]].

# What is the schema of the database?

This is a view of the explicitly related data tables from WRES Release 6.0:

![wres_schema_in_wres6](https://github.com/user-attachments/assets/812e027a-49db-4e8c-be3b-cf5c7d9ffe16)

# What are some useful queries?

## How can I view a listing of recently performed evaluations?

The following query will output the this information about past evaluations:

- the name of the evaluation project, if it has one;
- the project identity, which is a hash of the declaration;
- the `evaluation_id` assigned by the WRES upon executing the evaluation (this is visible in the stdout logging of an execution);
- a substring that shows the execution performed using the WRES (e.g., `execute`, `cleandatabase`, etc.);
- a flag indicating if the evaluation failed ('t' indicates failure, 'f' success);
- and timing information, start time, end time, and duration.

```sql
SELECT el.project_name, MD5(el.project) as project_identity, el.evaluation_id, substring(el.arguments,0,12) , el.failed, el.start_time, el.end_time, (extract (epoch from el.end_time) - extract (epoch from el.start_time)) / 60 as duration_minutes
FROM wres.executionlog el
WHERE start_time > '2025-01-30 12:00:00Z'
ORDER BY start_time;
```

Note that the time period of the query is controlled by the `WHERE start_time > ...` condition. Example output:

```
      project_name       |         project_identity         |        evaluation_id        |  substring  | failed |         start_time         |          end_time          |  duration_minutes  
-------------------------+----------------------------------+-----------------------------+-------------+--------+----------------------------+----------------------------+--------------------
 RFC_AHPS_Flow_30day_CSV | 3cde543d5e0a6f3099d6b0ddcfde004f | JmH3GDkBibJqYVROi51FwmvpXrQ | execute <?x | f      | 2025-01-31 03:13:13.500023 | 2025-01-31 03:33:08.286589 |  19.91310943365097
 RFC_AHPS_Flow_90day_CSV | 7276a5f0d1373c8119e2b48083df4731 | PSZFZS3XP8m1jPtffRDcF0IghJo | execute <?x | f      | 2025-01-31 03:33:40.002301 | 2025-01-31 04:13:19.298909 |  39.65494346618652
 RFC_AHPS_Flow_30day_CSV | 2af6ce3043aa0f680fcfb4963654b1e8 | cBOiO1ROs01rzoXGoOF1WysN3jA | execute <?x | f      | 2025-02-01 04:30:25.848034 | 2025-02-01 04:50:34.11684  | 20.137813433011374
 RFC_AHPS_Flow_90day_CSV | 24aed7f319dbe1a80368c71e1e1c5f98 | rYK4C94wXUEE7dzJczSiSTev_4s | execute <?x | f      | 2025-02-01 04:50:51.867989 | 2025-02-01 05:31:20.303222 |  40.47392054796219
 RFC_AHPS_Flow_30day_CSV | f5b3804e257794295d16e1f671cdd7c6 | MCipX5zWN3yIND1bjWYpevRcGNE | execute <?x | f      | 2025-02-02 03:03:43.791524 | 2025-02-02 03:21:57.738206 | 18.232444699605306
 RFC_AHPS_Flow_90day_CSV | b8e0d573a953e2d37a6eb4bf40362a63 | 0Q55H5HD5vQwJqLil6zk3C5kWqY | execute <?x | f      | 2025-02-02 03:22:08.842404 | 2025-02-02 04:00:34.601305 |  38.42931501865387
 RFC_AHPS_Flow_30day_CSV | b01bd87efa0acbd8a244d6be6aa57b60 | WIFzXqeQhnvECpuCy0sZNh4w-Ek | execute <?x | f      | 2025-02-03 02:59:43.136389 | 2025-02-03 03:17:49.772733 | 18.110605732599893
 RFC_AHPS_Flow_90day_CSV | 86da12cb7f1edc7d3e94aaf2ce7bc8e0 | rzp4eLAB3HtAEFQ-xw1P0IrPm4c | execute <?x | f      | 2025-02-03 03:18:07.656981 | 2025-02-03 03:56:16.704632 |  38.15079418420792
...
```

## How can I look at the declaration that was posted for a specific evaluation?

Find the `evaluation_id` associated with that specific evaluation using the query mentioned above. Then execute this query:

```sql
select el.arguments
from wres.executionlog el
WHERE evaluation_id = '$EvaluationID';
```

The output will typically include the keyword `execute` followed by the in-band declaration YAML posted with the execution. For example:

```yaml
execute label: USGS Stages against LMRFC Forecast Stages
observed:
  label: USGS NWIS Stage Observations
  sources:

... SNIPPED FOR BREVITY ...

output_formats:
  - csv2
  - pairs
  - png
```