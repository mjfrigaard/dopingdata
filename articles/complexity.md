# Code complexity

Test coverage shows which lines run during the tests. It doesn’t show
where the code is hardest to read and change.
[`glockr::glockr_report()`](https://mjfrigaard.github.io/glockr/) fills
that gap: it counts the lines, comments, and cyclomatic complexity of
each source file with [scc](https://github.com/boyter/scc), then checks
which functions are named in `tests/`.

``` r

report <- glockr::glockr_report(rprojroot::find_package_root_file())
```

## Metrics and thresholds

The table below compares each metric to the threshold that raises a
flag.

| Metric | Value | Flag when |
|:---|:---|:---|
| Source files | 21 |  |
| Source lines of code | 573 |  |
| Comment % | 92 | \< 15 |
| Test:Code | 0.97 | \< 0.5 |
| Untested functions | 18/29 | \> 30% |
| Complexity per 100 SLOC | 24.6 |  |
| Top 20% complexity share | 70% |  |
| Most complex file | `classify_wada_substances.R` (28) | complexity \> 60 |
| Files over 300 SLOC | 0 | \> 0 |
| DRYness | 0.77 | \< 0.6 |

Flags: untested functions.

## Most complex files

The table below lists the ten source files with the highest cyclomatic
complexity (the number of independent paths through the code). A short
file near the top is dense; a long one is a candidate to split.

| File                       | Code | Comments | Complexity | DRYness |
|:---------------------------|-----:|---------:|-----------:|--------:|
| classify_wada_substances.R |   37 |       31 |         28 |    0.89 |
| export_extdata.R           |   31 |       11 |         20 |    0.57 |
| export_data.R              |   30 |       15 |         20 |    0.62 |
| polite-scrape.R            |   63 |       43 |         19 |    0.72 |
| get_recent_file.R          |   53 |       14 |         11 |    0.67 |
| get_sanctions_data.R       |   75 |       96 |         10 |    0.57 |
| dtstamp.R                  |   29 |       21 |          8 |    0.88 |
| get_recent.R               |   25 |       19 |          6 |    0.91 |
| clean_sports.R             |   20 |       18 |          5 |    0.88 |
| add_match_col.R            |   12 |       17 |          3 |    0.79 |

## Untested functions

Any function or R6 class whose name never appears in a file under
`tests/` is listed below.

- `util_validate_cols`
- `util_write_cache`
- `util_read_cache`
- `util_cache_is_stale`
- `classify_wada_substances`
- `clip_top_file`
- `export_extdata`
- `split_cols`
- `dtstamp`
- `get_recent_file`
- `check_rtxt`
- `guess_basename`
- `pivot_term_long`
- `get_recent`
- `verify_inst_path`
- `export_data`
- `clean_dates`
- `theme_ggp2g`

This list comes from a name match, not line coverage. A function called
only through another function is listed, and so is a Shiny module tested
with `testServer()` under a different name. Use
`covr::package_coverage()` to measure line coverage.

## Reproducing the report

To run the report yourself, install glockr from GitHub and point it at
the package root:

``` r

# install.packages("pak")
pak::pak("mjfrigaard/glockr")
glockr::glockr_report(".")
```

glockr needs `scc` on the `PATH`. If `scc` lives somewhere else, set
`options(glockr.scc_path = "/path/to/scc")`.
