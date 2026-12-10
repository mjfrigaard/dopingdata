# Code complexity

Test coverage shows which lines run during the tests. It doesn’t show
where the code is hardest to read and change.
[`glockr::glockr_report()`](https://mjfrigaard.github.io/glockr/) fills
that gap: it counts the lines, comments, and cyclomatic complexity of
each source file with [`scc`](https://github.com/boyter/scc), then
checks which functions are named in `tests/`.

``` r

report <- glockr::glockr_report("..")
report
#> <glockr_report> dopingdata (R pkg)
#> Source:     21 files, 573 SLOC, 92% comments
#> Tests:      test:code 0.97, 18/29 functions never named in tests
#> Complexity: 24.6 per 100 SLOC; top 20% of files hold 70%
#> Hotspot:    classify_wada_substances.R (28)
#> DRYness:    0.77
#> Untested:   util_validate_cols, util_write_cache, util_read_cache, util_cache_is_stale, classify_wada_substances, export_extdata, clip_top_file, get_recent_file, dtstamp, split_cols, check_rtxt, guess_basename, pivot_term_long, get_recent, export_data, verify_inst_path, clean_dates, theme_ggp2g
#> Flags:      untested functions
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

The table below lists the source files from the highest cyclomatic
complexity (the number of independent paths through the code) to the
lowest. `classify_wada_substances.R` sits near the top because its
`classify_group()` helper tests each substance against a long chain of
`if` and `else if` branches, one for each WADA group.

| File | Code | Comments | Complexity | Complexity per 100 lines | DRYness |
|:---|---:|---:|---:|---:|---:|
| classify_wada_substances.R | 37 | 31 | 28 | 75.7 | 0.89 |
| export_extdata.R | 31 | 11 | 20 | 64.5 | 0.57 |
| export_data.R | 30 | 15 | 20 | 66.7 | 0.62 |
| polite-scrape.R | 63 | 43 | 19 | 30.2 | 0.72 |
| get_recent_file.R | 53 | 14 | 11 | 20.8 | 0.67 |
| get_sanctions_data.R | 75 | 96 | 10 | 13.3 | 0.57 |
| dtstamp.R | 29 | 21 | 8 | 27.6 | 0.88 |
| get_recent.R | 25 | 19 | 6 | 24.0 | 0.91 |
| clean_sports.R | 20 | 18 | 5 | 25.0 | 0.88 |
| add_match_col.R | 12 | 17 | 3 | 25.0 | 0.79 |
| reclass_substance.R | 9 | 14 | 3 | 33.3 | 0.84 |
| clip_top_file.R | 24 | 13 | 2 | 8.3 | 0.89 |
| pivot_term_long.R | 12 | 13 | 2 | 16.7 | 0.82 |
| make_regex.R | 10 | 15 | 2 | 20.0 | 0.84 |
| process_text.R | 20 | 28 | 1 | 5.0 | 0.87 |
| verify_inst_path.R | 7 | 12 | 1 | 14.3 | 0.81 |
| theme_ggp2g.R | 78 | 64 | 0 | 0.0 | 0.92 |
| split_cols.R | 15 | 29 | 0 | 0.0 | 0.81 |
| clean_dates.R | 14 | 31 | 0 | 0.0 | 0.89 |
| create_word_boundary.R | 6 | 12 | 0 | 0.0 | 0.83 |
| nin.R | 3 | 12 | 0 | 0.0 | 0.93 |

## Untested functions

Any function whose name never appears in a file under `tests/` is listed
below.

- `util_validate_cols`
- `util_write_cache`
- `util_read_cache`
- `util_cache_is_stale`
- `classify_wada_substances`
- `export_extdata`
- `clip_top_file`
- `get_recent_file`
- `dtstamp`
- `split_cols`
- `check_rtxt`
- `guess_basename`
- `pivot_term_long`
- `get_recent`
- `export_data`
- `verify_inst_path`
- `clean_dates`
- `theme_ggp2g`

This list comes from a name match, not line coverage. See
[`vignette("code-health")`](https://mjfrigaard.github.io/dopingdata/articles/code-health.md)
for line coverage with `covr`.

## Reproducing the report

To run the report yourself, install `glockr` from GitHub and point it at
the package root:

``` r

# install.packages("pak")
pak::pak("mjfrigaard/glockr")
glockr::glockr_report(".")
```

`glockr` needs `scc` on the `PATH`. If `scc` lives somewhere else, set
`options(glockr.scc_path = "/path/to/scc")`.
