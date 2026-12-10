# Code health

## Tests

The unit tests (`testthat`) are in `tests/testthat/`, one test file for
each file in `R/`. The tests cover the cleaning and regex helpers, the
substance classifier, and the scraping and caching functions. The
scraping tests mock the USADA page fetch, `polite`, and the cache
directory, so no test touches the network.

Run the tests, then measure line coverage with `covr`:

``` r

testthat::test_local("..", reporter = "summary", stop_on_failure = FALSE)
#> add_match_col: .
#> classify_wada_substances: .
#> clean_dates: .
#> clean_sports: ......
#> clip_top_file: .....
#> i Try one of: csv, rds, txt, tsv, or dat
#> .
#> create_word_boundary: .
#> dtstamp: ....
#> export_data:
#> Exporting data: /tmp/Rtmp7AG8aK/file4444687ad476/2026-12-10/2026-12-10-df.csv
#> ..
#> Exporting data: /tmp/Rtmp7AG8aK/file4444687ad476/2026-12-10/2026-12-10-df.rds
#> ..
#> Exporting data: /tmp/Rtmp7AG8aK/file4444687ad476/2026-12-10/2026-12-10-df.tsv
#> ....
#> export_extdata:
#> Exporting data: inst/extdata/raw/2026-12-10/2026-12-10-df.csv
#> ..
#> Exporting data: inst/extdata/raw/2026-12-10/2026-12-10-df.rds
#> ..
#> Exporting data: inst/extdata/raw/2026-12-10/2026-12-10-df.tsv
#> ...
#> get_recent_file: ......
#> get_recent: .....
#> get_sanctions_data: .........
#> make_regex: ...
#> nin: ..
#> pivot_term_long: .....
#> polite-scrape: ............
#> process_text: ....
#> reclass_substance: .
#> split_cols: .....
#> theme_ggp2g: ...
#> verify_inst_path: ..
#> 
#> ══ DONE ════════════════════════════════════════════════════════════════════════
```

``` r

cov <- covr::package_coverage("..")
cov
#> dopingdata Coverage: 79.33%
#> R/classify_wada_substances.R: 0.00%
#> R/clean_dates.R: 0.00%
#> R/create_word_boundary.R: 0.00%
#> R/reclass_substance.R: 0.00%
#> R/get_sanctions_data.R: 68.09%
#> R/verify_inst_path.R: 75.00%
#> R/polite-scrape.R: 75.61%
#> R/process_text.R: 87.50%
#> R/clip_top_file.R: 88.89%
#> R/clean_sports.R: 93.75%
#> R/export_data.R: 95.45%
#> R/export_extdata.R: 95.65%
#> R/get_recent_file.R: 97.62%
#> R/add_match_col.R: 100.00%
#> R/dtstamp.R: 100.00%
#> R/get_recent.R: 100.00%
#> R/make_regex.R: 100.00%
#> R/nin.R: 100.00%
#> R/pivot_term_long.R: 100.00%
#> R/split_cols.R: 100.00%
#> R/theme_ggp2g.R: 100.00%
```

``` r

covr::zero_coverage(cov)
#>                         filename                       functions line value
#> 8   R/classify_wada_substances.R        classify_wada_substances   28     0
#> 9   R/classify_wada_substances.R        classify_wada_substances   29     0
#> 10  R/classify_wada_substances.R        classify_wada_substances   30     0
#> 11  R/classify_wada_substances.R        classify_wada_substances   31     0
#> 12  R/classify_wada_substances.R        classify_wada_substances   32     0
#> 13  R/classify_wada_substances.R        classify_wada_substances   33     0
#> 14  R/classify_wada_substances.R        classify_wada_substances   34     0
#> 15  R/classify_wada_substances.R        classify_wada_substances   35     0
#> 16  R/classify_wada_substances.R        classify_wada_substances   36     0
#> 17  R/classify_wada_substances.R        classify_wada_substances   37     0
#> 18  R/classify_wada_substances.R        classify_wada_substances   38     0
#> 19  R/classify_wada_substances.R        classify_wada_substances   39     0
#> 20  R/classify_wada_substances.R        classify_wada_substances   40     0
#> 21  R/classify_wada_substances.R        classify_wada_substances   41     0
#> 22  R/classify_wada_substances.R        classify_wada_substances   42     0
#> 23  R/classify_wada_substances.R        classify_wada_substances   43     0
#> 24  R/classify_wada_substances.R        classify_wada_substances   44     0
#> 25  R/classify_wada_substances.R        classify_wada_substances   45     0
#> 26  R/classify_wada_substances.R        classify_wada_substances   46     0
#> 27  R/classify_wada_substances.R        classify_wada_substances   47     0
#> 28  R/classify_wada_substances.R        classify_wada_substances   48     0
#> 29  R/classify_wada_substances.R        classify_wada_substances   49     0
#> 30  R/classify_wada_substances.R        classify_wada_substances   50     0
#> 31  R/classify_wada_substances.R        classify_wada_substances   51     0
#> 32  R/classify_wada_substances.R        classify_wada_substances   52     0
#> 33  R/classify_wada_substances.R        classify_wada_substances   53     0
#> 34  R/classify_wada_substances.R        classify_wada_substances   54     0
#> 35  R/classify_wada_substances.R        classify_wada_substances   55     0
#> 36  R/classify_wada_substances.R        classify_wada_substances   56     0
#> 37  R/classify_wada_substances.R        classify_wada_substances   58     0
#> 38  R/classify_wada_substances.R        classify_wada_substances   63     0
#> 39  R/classify_wada_substances.R        classify_wada_substances   65     0
#> 40               R/clean_dates.R                     clean_dates   30     0
#> 41               R/clean_dates.R                     clean_dates   32     0
#> 42               R/clean_dates.R                     clean_dates   33     0
#> 43               R/clean_dates.R                     clean_dates   35     0
#> 44               R/clean_dates.R                     clean_dates   36     0
#> 45               R/clean_dates.R                     clean_dates   37     0
#> 46               R/clean_dates.R                     clean_dates   39     0
#> 47               R/clean_dates.R                     clean_dates   40     0
#> 48               R/clean_dates.R                     clean_dates   41     0
#> 49               R/clean_dates.R                     clean_dates   42     0
#> 50               R/clean_dates.R                     clean_dates   43     0
#> 51               R/clean_dates.R                     clean_dates   44     0
#> 67              R/clean_sports.R                    clean_sports   40     0
#> 77             R/clip_top_file.R                   clip_top_file   24     0
#> 78             R/clip_top_file.R                   clip_top_file   25     0
#> 86      R/create_word_boundary.R            create_word_boundary   14     0
#> 87      R/create_word_boundary.R            create_word_boundary   15     0
#> 88      R/create_word_boundary.R            create_word_boundary   16     0
#> 89      R/create_word_boundary.R            create_word_boundary   17     0
#> 133              R/export_data.R                     export_data   48     0
#> 156           R/export_extdata.R                  export_extdata   47     0
#> 160          R/get_recent_file.R                 get_recent_file   20     0
#> 220       R/get_sanctions_data.R util_fetch_usada_sanctions_page   12     0
#> 225       R/get_sanctions_data.R util_fetch_usada_sanctions_page   19     0
#> 226       R/get_sanctions_data.R util_fetch_usada_sanctions_page   20     0
#> 227       R/get_sanctions_data.R util_fetch_usada_sanctions_page   21     0
#> 233       R/get_sanctions_data.R util_fetch_usada_sanctions_page   32     0
#> 234       R/get_sanctions_data.R util_fetch_usada_sanctions_page   33     0
#> 235       R/get_sanctions_data.R util_fetch_usada_sanctions_page   34     0
#> 236       R/get_sanctions_data.R util_fetch_usada_sanctions_page   35     0
#> 237       R/get_sanctions_data.R util_fetch_usada_sanctions_page   36     0
#> 238       R/get_sanctions_data.R util_fetch_usada_sanctions_page   39     0
#> 244       R/get_sanctions_data.R        util_sanctions_cache_dir   65     0
#> 245       R/get_sanctions_data.R        util_sanctions_cache_dir   66     0
#> 246       R/get_sanctions_data.R        util_sanctions_cache_dir   67     0
#> 247       R/get_sanctions_data.R        util_sanctions_cache_dir   69     0
#> 258       R/get_sanctions_data.R           update_sanctions_data  128     0
#> 286            R/polite-scrape.R               polite_fetch_rtxt   28     0
#> 287            R/polite-scrape.R               polite_fetch_rtxt   29     0
#> 288            R/polite-scrape.R               polite_fetch_rtxt   30     0
#> 300            R/polite-scrape.R                  guess_basename   68     0
#> 301            R/polite-scrape.R                  guess_basename   69     0
#> 302            R/polite-scrape.R                  guess_basename   70     0
#> 303            R/polite-scrape.R                  guess_basename   71     0
#> 304            R/polite-scrape.R                  guess_basename   72     0
#> 308            R/polite-scrape.R            polite_download_file  103     0
#> 316            R/polite-scrape.R            polite_download_file  114     0
#> 330             R/process_text.R                    process_text   41     0
#> 331             R/process_text.R                    process_text   42     0
#> 336        R/reclass_substance.R               reclass_substance   15     0
#> 337        R/reclass_substance.R               reclass_substance   16     0
#> 338        R/reclass_substance.R               reclass_substance   18     0
#> 339        R/reclass_substance.R               reclass_substance   22     0
#> 340        R/reclass_substance.R               reclass_substance   24     0
#> 420         R/verify_inst_path.R                verify_inst_path   16     0
```

Write the coverage as a markdown table:

``` r

cat(covr::coverage_to_markdown(cov), sep = "\n")
```

| File                         | Coverage |
|:-----------------------------|---------:|
| Total                        |   79.33% |
| R/add_match_col.R            |  100.00% |
| R/classify_wada_substances.R |    0.00% |
| R/clean_dates.R              |    0.00% |
| R/clean_sports.R             |   93.75% |
| R/clip_top_file.R            |   88.89% |
| R/create_word_boundary.R     |    0.00% |
| R/dtstamp.R                  |  100.00% |
| R/export_data.R              |   95.45% |
| R/export_extdata.R           |   95.65% |
| R/get_recent_file.R          |   97.62% |
| R/get_recent.R               |  100.00% |
| R/get_sanctions_data.R       |   68.09% |
| R/make_regex.R               |  100.00% |
| R/nin.R                      |  100.00% |
| R/pivot_term_long.R          |  100.00% |
| R/polite-scrape.R            |   75.61% |
| R/process_text.R             |   87.50% |
| R/reclass_substance.R        |    0.00% |
| R/split_cols.R               |  100.00% |
| R/theme_ggp2g.R              |  100.00% |
| R/verify_inst_path.R         |   75.00% |

Add branch coverage to see which branches of each `if` and
[`switch()`](https://rdrr.io/r/base/switch.html) the tests take:

``` r

options(covr.branch_coverage = TRUE)
cov <- covr::package_coverage("..")
```

``` r

knitr::kable(covr::tally_coverage(cov, by = "branch"), row.names = FALSE)
```

| filename | functions | line | column | branch | label | value |
|:---|:---|---:|---:|---:|:---|---:|
| R/add_match_col.R | add_match_col | 23 | 5 | 1 | TRUE | 8 |
| R/add_match_col.R | add_match_col | 23 | 5 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 29 | 5 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 29 | 5 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 31 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 31 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 33 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 33 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 35 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 35 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 37 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 37 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 39 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 39 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 41 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 41 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 43 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 43 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 45 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 45 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 47 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 47 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 49 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 49 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 51 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 51 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 53 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 53 | 12 | 2 | FALSE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 55 | 12 | 1 | TRUE | 0 |
| R/classify_wada_substances.R | classify_wada_substances | 55 | 12 | 2 | FALSE | 0 |
| R/clean_sports.R | clean_sports | 22 | 3 | 1 | TRUE | 1 |
| R/clean_sports.R | clean_sports | 22 | 3 | 2 | FALSE | 0 |
| R/clip_top_file.R | clip_top_file | 15 | 3 | 1 | TRUE | 5 |
| R/clip_top_file.R | clip_top_file | 15 | 3 | 2 | FALSE | 1 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 1 | csv | 1 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 2 | rds | 1 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 3 | txt | 1 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 4 | tsv | 1 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 5 | dat | 1 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 6 |  | 0 |
| R/dtstamp.R | dtstamp | 36 | 5 | 1 | TRUE | 2 |
| R/dtstamp.R | dtstamp | 36 | 5 | 2 | FALSE | 5 |
| R/dtstamp.R | dtstamp | 42 | 5 | 1 | TRUE | 2 |
| R/dtstamp.R | dtstamp | 42 | 5 | 2 | FALSE | 5 |
| R/dtstamp.R | dtstamp | 44 | 12 | 1 | TRUE | 2 |
| R/dtstamp.R | dtstamp | 44 | 12 | 2 | FALSE | 3 |
| R/export_data.R | export_data | 25 | 3 | 1 | TRUE | 1 |
| R/export_data.R | export_data | 25 | 3 | 2 | FALSE | 3 |
| R/export_data.R | export_data | 27 | 10 | 1 | TRUE | 1 |
| R/export_data.R | export_data | 27 | 10 | 2 | FALSE | 2 |
| R/export_data.R | export_data | 29 | 10 | 1 | TRUE | 1 |
| R/export_data.R | export_data | 29 | 10 | 2 | FALSE | 1 |
| R/export_data.R | export_data | 37 | 3 | 1 | TRUE | 1 |
| R/export_data.R | export_data | 37 | 3 | 2 | FALSE | 3 |
| R/export_data.R | export_data | 39 | 10 | 1 | TRUE | 1 |
| R/export_data.R | export_data | 39 | 10 | 2 | FALSE | 2 |
| R/export_data.R | export_data | 41 | 10 | 1 | TRUE | 1 |
| R/export_data.R | export_data | 41 | 10 | 2 | FALSE | 1 |
| R/export_data.R | export_data | 47 | 3 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 47 | 3 | 2 | FALSE | 4 |
| R/export_extdata.R | export_extdata | 24 | 3 | 1 | TRUE | 1 |
| R/export_extdata.R | export_extdata | 24 | 3 | 2 | FALSE | 3 |
| R/export_extdata.R | export_extdata | 26 | 10 | 1 | TRUE | 1 |
| R/export_extdata.R | export_extdata | 26 | 10 | 2 | FALSE | 2 |
| R/export_extdata.R | export_extdata | 28 | 10 | 1 | TRUE | 1 |
| R/export_extdata.R | export_extdata | 28 | 10 | 2 | FALSE | 1 |
| R/export_extdata.R | export_extdata | 36 | 3 | 1 | TRUE | 1 |
| R/export_extdata.R | export_extdata | 36 | 3 | 2 | FALSE | 3 |
| R/export_extdata.R | export_extdata | 38 | 10 | 1 | TRUE | 1 |
| R/export_extdata.R | export_extdata | 38 | 10 | 2 | FALSE | 2 |
| R/export_extdata.R | export_extdata | 40 | 10 | 1 | TRUE | 1 |
| R/export_extdata.R | export_extdata | 40 | 10 | 2 | FALSE | 1 |
| R/export_extdata.R | export_extdata | 46 | 3 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 46 | 3 | 2 | FALSE | 4 |
| R/get_recent_file.R | get_recent_file | 17 | 3 | 1 | TRUE | 5 |
| R/get_recent_file.R | get_recent_file | 17 | 3 | 2 | FALSE | 0 |
| R/get_recent_file.R | get_recent_file | 23 | 3 | 1 | TRUE | 1 |
| R/get_recent_file.R | get_recent_file | 23 | 3 | 2 | FALSE | 4 |
| R/get_recent_file.R | get_recent_file | 27 | 3 | 1 | TRUE | 2 |
| R/get_recent_file.R | get_recent_file | 27 | 3 | 2 | FALSE | 2 |
| R/get_recent_file.R | get_recent_file | 47 | 3 | 1 | TRUE | 1 |
| R/get_recent_file.R | get_recent_file | 47 | 3 | 2 | FALSE | 3 |
| R/get_recent_file.R | get_recent_file | 56 | 3 | 1 | TRUE | 1 |
| R/get_recent_file.R | get_recent_file | 56 | 3 | 2 | FALSE | 2 |
| R/get_recent.R | get_recent | 21 | 3 | 1 | TRUE | 1 |
| R/get_recent.R | get_recent | 21 | 3 | 2 | FALSE | 2 |
| R/get_recent.R | get_recent | 35 | 4 | 1 | TRUE | 1 |
| R/get_recent.R | get_recent | 35 | 4 | 2 | FALSE | 1 |
| R/get_sanctions_data.R | util_fetch_usada_sanctions_page | 12 | 3 | 1 | TRUE | 0 |
| R/get_sanctions_data.R | util_fetch_usada_sanctions_page | 12 | 3 | 2 | FALSE | 1 |
| R/get_sanctions_data.R | util_fetch_usada_sanctions_page | 18 | 3 | 1 | TRUE | 0 |
| R/get_sanctions_data.R | util_fetch_usada_sanctions_page | 18 | 3 | 2 | FALSE | 1 |
| R/get_sanctions_data.R | util_validate_cols | 50 | 3 | 1 | TRUE | 1 |
| R/get_sanctions_data.R | util_validate_cols | 50 | 3 | 2 | FALSE | 0 |
| R/get_sanctions_data.R | util_sanctions_cache_dir | 66 | 3 | 1 | TRUE | 0 |
| R/get_sanctions_data.R | util_sanctions_cache_dir | 66 | 3 | 2 | FALSE | 0 |
| R/get_sanctions_data.R | util_cache_is_stale | 99 | 3 | 1 | TRUE | 5 |
| R/get_sanctions_data.R | util_cache_is_stale | 99 | 3 | 2 | FALSE | 2 |
| R/get_sanctions_data.R | update_sanctions_data | 128 | 3 | 1 | TRUE | 0 |
| R/get_sanctions_data.R | update_sanctions_data | 128 | 3 | 2 | FALSE | 8 |
| R/get_sanctions_data.R | get_sanctions_data | 153 | 3 | 1 | TRUE | 6 |
| R/get_sanctions_data.R | get_sanctions_data | 153 | 3 | 2 | FALSE | 1 |
| R/get_sanctions_data.R | get_prohibited_association | 181 | 3 | 1 | TRUE | 1 |
| R/get_sanctions_data.R | get_prohibited_association | 181 | 3 | 2 | FALSE | 0 |
| R/make_regex.R | make_regex | 20 | 3 | 1 | TRUE | 1 |
| R/make_regex.R | make_regex | 20 | 3 | 2 | FALSE | 1 |
| R/pivot_term_long.R | pivot_term_long | 22 | 3 | 1 | TRUE | 1 |
| R/pivot_term_long.R | pivot_term_long | 22 | 3 | 2 | FALSE | 2 |
| R/polite-scrape.R | %otherwise% | 8 | 3 | 1 | TRUE | 8 |
| R/polite-scrape.R | %otherwise% | 8 | 3 | 2 | FALSE | 3 |
| R/polite-scrape.R | polite_fetch_rtxt | 27 | 3 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_fetch_rtxt | 27 | 3 | 2 | FALSE | 1 |
| R/polite-scrape.R | check_rtxt | 51 | 3 | 1 | TRUE | 1 |
| R/polite-scrape.R | check_rtxt | 51 | 3 | 2 | FALSE | 1 |
| R/polite-scrape.R | guess_basename | 67 | 3 | 1 | TRUE | 0 |
| R/polite-scrape.R | guess_basename | 67 | 3 | 2 | FALSE | 6 |
| R/polite-scrape.R | guess_basename | 70 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | guess_basename | 70 | 5 | 2 | FALSE | 0 |
| R/polite-scrape.R | polite_download_file | 99 | 5 | 1 | TRUE | 1 |
| R/polite-scrape.R | polite_download_file | 99 | 5 | 2 | FALSE | 2 |
| R/polite-scrape.R | polite_download_file | 103 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_download_file | 103 | 5 | 2 | FALSE | 2 |
| R/polite-scrape.R | polite_download_file | 107 | 5 | 1 | TRUE | 1 |
| R/polite-scrape.R | polite_download_file | 107 | 5 | 2 | FALSE | 1 |
| R/polite-scrape.R | polite_download_file | 114 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_download_file | 114 | 5 | 2 | FALSE | 1 |
| R/process_text.R | process_text | 39 | 3 | 1 | TRUE | 0 |
| R/process_text.R | process_text | 39 | 3 | 2 | FALSE | 4 |
| R/reclass_substance.R | reclass_substance | 15 | 3 | 1 | TRUE | 0 |
| R/reclass_substance.R | reclass_substance | 15 | 3 | 2 | FALSE | 0 |
| R/verify_inst_path.R | verify_inst_path | 15 | 3 | 1 | TRUE | 0 |
| R/verify_inst_path.R | verify_inst_path | 15 | 3 | 2 | FALSE | 6 |

[`vignette("code-complexity")`](https://mjfrigaard.github.io/dopingdata/articles/code-complexity.md)
covers the size and complexity of the code.
