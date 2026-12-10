# Code health

## Tests

The unit tests (`testthat`) are in `tests/testthat/`, one test file for
each file in `R/`. The tests cover the cleaning and regex helpers, the
substance classifier, and the scraping and caching functions. The
scraping tests mock the USADA page fetch, `polite`, and the cache
directory, so no test touches the network.

Run the tests, then measure line coverage with `covr`:

``` r

testthat::test_local("..", reporter = "summary")
#> add_match_col: .
#> classify_wada_substances: .
#> clean_dates: .
#> clean_sports: ......
#> create_word_boundary: .
#> get_sanctions_data: .........
#> make_regex: ...
#> process_text: ....
#> reclass_substance: .
#> 
#> ══ DONE ════════════════════════════════════════════════════════════════════════
```

``` r

cov <- covr::package_coverage("..")
cov
#> dopingdata Coverage: 17.58%
#> R/classify_wada_substances.R: 0.00%
#> R/clean_dates.R: 0.00%
#> R/clip_top_file.R: 0.00%
#> R/create_word_boundary.R: 0.00%
#> R/dtstamp.R: 0.00%
#> R/export_data.R: 0.00%
#> R/export_extdata.R: 0.00%
#> R/get_recent_file.R: 0.00%
#> R/get_recent.R: 0.00%
#> R/pivot_term_long.R: 0.00%
#> R/polite-scrape.R: 0.00%
#> R/reclass_substance.R: 0.00%
#> R/split_cols.R: 0.00%
#> R/theme_ggp2g.R: 0.00%
#> R/verify_inst_path.R: 0.00%
#> R/get_sanctions_data.R: 68.09%
#> R/process_text.R: 87.50%
#> R/clean_sports.R: 93.75%
#> R/add_match_col.R: 100.00%
#> R/make_regex.R: 100.00%
#> R/nin.R: 100.00%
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
#> 68             R/clip_top_file.R                   clip_top_file   15     0
#> 69             R/clip_top_file.R                   clip_top_file   16     0
#> 70             R/clip_top_file.R                   clip_top_file   17     0
#> 71             R/clip_top_file.R                   clip_top_file   18     0
#> 72             R/clip_top_file.R                   clip_top_file   19     0
#> 73             R/clip_top_file.R                   clip_top_file   20     0
#> 74             R/clip_top_file.R                   clip_top_file   21     0
#> 75             R/clip_top_file.R                   clip_top_file   22     0
#> 76             R/clip_top_file.R                   clip_top_file   23     0
#> 77             R/clip_top_file.R                   clip_top_file   24     0
#> 78             R/clip_top_file.R                   clip_top_file   25     0
#> 79             R/clip_top_file.R                   clip_top_file   27     0
#> 80             R/clip_top_file.R                   clip_top_file   28     0
#> 81             R/clip_top_file.R                   clip_top_file   29     0
#> 82             R/clip_top_file.R                   clip_top_file   30     0
#> 83             R/clip_top_file.R                   clip_top_file   32     0
#> 84             R/clip_top_file.R                   clip_top_file   34     0
#> 85             R/clip_top_file.R                   clip_top_file   35     0
#> 86      R/create_word_boundary.R            create_word_boundary   14     0
#> 87      R/create_word_boundary.R            create_word_boundary   15     0
#> 88      R/create_word_boundary.R            create_word_boundary   16     0
#> 89      R/create_word_boundary.R            create_word_boundary   17     0
#> 90                   R/dtstamp.R                         dtstamp   18     0
#> 91                   R/dtstamp.R                         dtstamp   19     0
#> 92                   R/dtstamp.R                         dtstamp   20     0
#> 93                   R/dtstamp.R                         dtstamp   21     0
#> 94                   R/dtstamp.R                         dtstamp   22     0
#> 95                   R/dtstamp.R                         dtstamp   24     0
#> 96                   R/dtstamp.R                         dtstamp   25     0
#> 97                   R/dtstamp.R                         dtstamp   26     0
#> 98                   R/dtstamp.R                         dtstamp   27     0
#> 99                   R/dtstamp.R                         dtstamp   28     0
#> 100                  R/dtstamp.R                         dtstamp   29     0
#> 101                  R/dtstamp.R                         dtstamp   30     0
#> 102                  R/dtstamp.R                         dtstamp   31     0
#> 103                  R/dtstamp.R                         dtstamp   34     0
#> 104                  R/dtstamp.R                         dtstamp   36     0
#> 105                  R/dtstamp.R                         dtstamp   37     0
#> 106                  R/dtstamp.R                         dtstamp   39     0
#> 107                  R/dtstamp.R                         dtstamp   42     0
#> 108                  R/dtstamp.R                         dtstamp   43     0
#> 109                  R/dtstamp.R                         dtstamp   44     0
#> 110                  R/dtstamp.R                         dtstamp   45     0
#> 111                  R/dtstamp.R                         dtstamp   47     0
#> 112                  R/dtstamp.R                         dtstamp   49     0
#> 113              R/export_data.R                     export_data   18     0
#> 114              R/export_data.R                     export_data   20     0
#> 115              R/export_data.R                     export_data   21     0
#> 116              R/export_data.R                     export_data   23     0
#> 117              R/export_data.R                     export_data   25     0
#> 118              R/export_data.R                     export_data   26     0
#> 119              R/export_data.R                     export_data   27     0
#> 120              R/export_data.R                     export_data   28     0
#> 121              R/export_data.R                     export_data   29     0
#> 122              R/export_data.R                     export_data   30     0
#> 123              R/export_data.R                     export_data   32     0
#> 124              R/export_data.R                     export_data   36     0
#> 125              R/export_data.R                     export_data   37     0
#> 126              R/export_data.R                     export_data   38     0
#> 127              R/export_data.R                     export_data   39     0
#> 128              R/export_data.R                     export_data   40     0
#> 129              R/export_data.R                     export_data   41     0
#> 130              R/export_data.R                     export_data   42     0
#> 131              R/export_data.R                     export_data   44     0
#> 132              R/export_data.R                     export_data   47     0
#> 133              R/export_data.R                     export_data   48     0
#> 134              R/export_data.R                     export_data   50     0
#> 135           R/export_extdata.R                  export_extdata   14     0
#> 136           R/export_extdata.R                  export_extdata   16     0
#> 137           R/export_extdata.R                  export_extdata   18     0
#> 138           R/export_extdata.R                  export_extdata   20     0
#> 139           R/export_extdata.R                  export_extdata   22     0
#> 140           R/export_extdata.R                  export_extdata   24     0
#> 141           R/export_extdata.R                  export_extdata   25     0
#> 142           R/export_extdata.R                  export_extdata   26     0
#> 143           R/export_extdata.R                  export_extdata   27     0
#> 144           R/export_extdata.R                  export_extdata   28     0
#> 145           R/export_extdata.R                  export_extdata   29     0
#> 146           R/export_extdata.R                  export_extdata   31     0
#> 147           R/export_extdata.R                  export_extdata   35     0
#> 148           R/export_extdata.R                  export_extdata   36     0
#> 149           R/export_extdata.R                  export_extdata   37     0
#> 150           R/export_extdata.R                  export_extdata   38     0
#> 151           R/export_extdata.R                  export_extdata   39     0
#> 152           R/export_extdata.R                  export_extdata   40     0
#> 153           R/export_extdata.R                  export_extdata   41     0
#> 154           R/export_extdata.R                  export_extdata   43     0
#> 155           R/export_extdata.R                  export_extdata   46     0
#> 156           R/export_extdata.R                  export_extdata   47     0
#> 157           R/export_extdata.R                  export_extdata   49     0
#> 158          R/get_recent_file.R                 get_recent_file   17     0
#> 159          R/get_recent_file.R                 get_recent_file   18     0
#> 160          R/get_recent_file.R                 get_recent_file   20     0
#> 161          R/get_recent_file.R                 get_recent_file   23     0
#> 162          R/get_recent_file.R                 get_recent_file   24     0
#> 163          R/get_recent_file.R                 get_recent_file   27     0
#> 164          R/get_recent_file.R                 get_recent_file   28     0
#> 165          R/get_recent_file.R                 get_recent_file   29     0
#> 166          R/get_recent_file.R                 get_recent_file   30     0
#> 167          R/get_recent_file.R                 get_recent_file   31     0
#> 168          R/get_recent_file.R                 get_recent_file   32     0
#> 169          R/get_recent_file.R                 get_recent_file   33     0
#> 170          R/get_recent_file.R                 get_recent_file   34     0
#> 171          R/get_recent_file.R                 get_recent_file   35     0
#> 172          R/get_recent_file.R                 get_recent_file   36     0
#> 173          R/get_recent_file.R                 get_recent_file   38     0
#> 174          R/get_recent_file.R                 get_recent_file   39     0
#> 175          R/get_recent_file.R                 get_recent_file   40     0
#> 176          R/get_recent_file.R                 get_recent_file   41     0
#> 177          R/get_recent_file.R                 get_recent_file   42     0
#> 178          R/get_recent_file.R                 get_recent_file   43     0
#> 179          R/get_recent_file.R                 get_recent_file   44     0
#> 180          R/get_recent_file.R                 get_recent_file   47     0
#> 181          R/get_recent_file.R                 get_recent_file   48     0
#> 182          R/get_recent_file.R                 get_recent_file   51     0
#> 183          R/get_recent_file.R                 get_recent_file   53     0
#> 184          R/get_recent_file.R                 get_recent_file   54     0
#> 185          R/get_recent_file.R                 get_recent_file   56     0
#> 186          R/get_recent_file.R                 get_recent_file   57     0
#> 187          R/get_recent_file.R                 get_recent_file   60     0
#> 188          R/get_recent_file.R                 get_recent_file   61     0
#> 189          R/get_recent_file.R                 get_recent_file   63     0
#> 190          R/get_recent_file.R                 get_recent_file   65     0
#> 191          R/get_recent_file.R                 get_recent_file   66     0
#> 192          R/get_recent_file.R                 get_recent_file   67     0
#> 193          R/get_recent_file.R                 get_recent_file   68     0
#> 194          R/get_recent_file.R                 get_recent_file   69     0
#> 195          R/get_recent_file.R                 get_recent_file   70     0
#> 196          R/get_recent_file.R                 get_recent_file   73     0
#> 197          R/get_recent_file.R                 get_recent_file   74     0
#> 198          R/get_recent_file.R                 get_recent_file   75     0
#> 199          R/get_recent_file.R                 get_recent_file   76     0
#> 200               R/get_recent.R                      get_recent   21     0
#> 201               R/get_recent.R                      get_recent   22     0
#> 202               R/get_recent.R                      get_recent   24     0
#> 203               R/get_recent.R                      get_recent   25     0
#> 204               R/get_recent.R                      get_recent   26     0
#> 205               R/get_recent.R                      get_recent   27     0
#> 206               R/get_recent.R                      get_recent   28     0
#> 207               R/get_recent.R                      get_recent   29     0
#> 208               R/get_recent.R                      get_recent   30     0
#> 209               R/get_recent.R                      get_recent   31     0
#> 210               R/get_recent.R                      get_recent   32     0
#> 211               R/get_recent.R                      get_recent   35     0
#> 212               R/get_recent.R                      get_recent   36     0
#> 213               R/get_recent.R                      get_recent   37     0
#> 214               R/get_recent.R                      get_recent   38     0
#> 215               R/get_recent.R                      get_recent   40     0
#> 216               R/get_recent.R                      get_recent   41     0
#> 217               R/get_recent.R                      get_recent   42     0
#> 218               R/get_recent.R                      get_recent   44     0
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
#> 272          R/pivot_term_long.R                 pivot_term_long   16     0
#> 273          R/pivot_term_long.R                 pivot_term_long   17     0
#> 274          R/pivot_term_long.R                 pivot_term_long   18     0
#> 275          R/pivot_term_long.R                 pivot_term_long   19     0
#> 276          R/pivot_term_long.R                 pivot_term_long   22     0
#> 277          R/pivot_term_long.R                 pivot_term_long   23     0
#> 278          R/pivot_term_long.R                 pivot_term_long   25     0
#> 279            R/polite-scrape.R                     %otherwise%    8     0
#> 280            R/polite-scrape.R               polite_fetch_rtxt   20     0
#> 281            R/polite-scrape.R               polite_fetch_rtxt   21     0
#> 282            R/polite-scrape.R               polite_fetch_rtxt   22     0
#> 283            R/polite-scrape.R               polite_fetch_rtxt   23     0
#> 284            R/polite-scrape.R               polite_fetch_rtxt   25     0
#> 285            R/polite-scrape.R               polite_fetch_rtxt   27     0
#> 286            R/polite-scrape.R               polite_fetch_rtxt   28     0
#> 287            R/polite-scrape.R               polite_fetch_rtxt   29     0
#> 288            R/polite-scrape.R               polite_fetch_rtxt   30     0
#> 289            R/polite-scrape.R               polite_fetch_rtxt   33     0
#> 290            R/polite-scrape.R                      check_rtxt   46     0
#> 291            R/polite-scrape.R                      check_rtxt   47     0
#> 292            R/polite-scrape.R                      check_rtxt   48     0
#> 293            R/polite-scrape.R                      check_rtxt   49     0
#> 294            R/polite-scrape.R                      check_rtxt   51     0
#> 295            R/polite-scrape.R                      check_rtxt   52     0
#> 296            R/polite-scrape.R                      check_rtxt   54     0
#> 297            R/polite-scrape.R                      check_rtxt   57     0
#> 298            R/polite-scrape.R                  guess_basename   66     0
#> 299            R/polite-scrape.R                  guess_basename   67     0
#> 300            R/polite-scrape.R                  guess_basename   68     0
#> 301            R/polite-scrape.R                  guess_basename   69     0
#> 302            R/polite-scrape.R                  guess_basename   70     0
#> 303            R/polite-scrape.R                  guess_basename   71     0
#> 304            R/polite-scrape.R                  guess_basename   72     0
#> 305            R/polite-scrape.R                  guess_basename   75     0
#> 306            R/polite-scrape.R            polite_download_file   99     0
#> 307            R/polite-scrape.R            polite_download_file  100     0
#> 308            R/polite-scrape.R            polite_download_file  103     0
#> 309            R/polite-scrape.R            polite_download_file  105     0
#> 310            R/polite-scrape.R            polite_download_file  107     0
#> 311            R/polite-scrape.R            polite_download_file  108     0
#> 312            R/polite-scrape.R            polite_download_file  109     0
#> 313            R/polite-scrape.R            polite_download_file  111     0
#> 314            R/polite-scrape.R            polite_download_file  112     0
#> 315            R/polite-scrape.R            polite_download_file  113     0
#> 316            R/polite-scrape.R            polite_download_file  114     0
#> 317            R/polite-scrape.R            polite_download_file  115     0
#> 318            R/polite-scrape.R            polite_download_file  116     0
#> 319            R/polite-scrape.R            polite_download_file  117     0
#> 330             R/process_text.R                    process_text   41     0
#> 331             R/process_text.R                    process_text   42     0
#> 336        R/reclass_substance.R               reclass_substance   15     0
#> 337        R/reclass_substance.R               reclass_substance   16     0
#> 338        R/reclass_substance.R               reclass_substance   18     0
#> 339        R/reclass_substance.R               reclass_substance   22     0
#> 340        R/reclass_substance.R               reclass_substance   24     0
#> 341               R/split_cols.R                      split_cols   21     0
#> 342               R/split_cols.R                      split_cols   23     0
#> 343               R/split_cols.R                      split_cols   25     0
#> 344               R/split_cols.R                      split_cols   28     0
#> 345               R/split_cols.R                      split_cols   31     0
#> 346               R/split_cols.R                      split_cols   34     0
#> 347               R/split_cols.R                      split_cols   35     0
#> 348               R/split_cols.R                      split_cols   39     0
#> 349               R/split_cols.R                      split_cols   42     0
#> 350               R/split_cols.R                      split_cols   45     0
#> 351               R/split_cols.R                      split_cols   48     0
#> 352               R/split_cols.R                      split_cols   51     0
#> 353              R/theme_ggp2g.R                     theme_ggp2g   29     0
#> 354              R/theme_ggp2g.R                     theme_ggp2g   33     0
#> 355              R/theme_ggp2g.R                     theme_ggp2g   35     0
#> 356              R/theme_ggp2g.R                     theme_ggp2g   37     0
#> 357              R/theme_ggp2g.R                     theme_ggp2g   38     0
#> 358              R/theme_ggp2g.R                     theme_ggp2g   40     0
#> 359              R/theme_ggp2g.R                     theme_ggp2g   41     0
#> 360              R/theme_ggp2g.R                     theme_ggp2g   42     0
#> 361              R/theme_ggp2g.R                     theme_ggp2g   43     0
#> 362              R/theme_ggp2g.R                     theme_ggp2g   44     0
#> 363              R/theme_ggp2g.R                     theme_ggp2g   45     0
#> 364              R/theme_ggp2g.R                     theme_ggp2g   46     0
#> 365              R/theme_ggp2g.R                     theme_ggp2g   49     0
#> 366              R/theme_ggp2g.R                     theme_ggp2g   50     0
#> 367              R/theme_ggp2g.R                     theme_ggp2g   52     0
#> 368              R/theme_ggp2g.R                     theme_ggp2g   53     0
#> 369              R/theme_ggp2g.R                     theme_ggp2g   54     0
#> 370              R/theme_ggp2g.R                     theme_ggp2g   58     0
#> 371              R/theme_ggp2g.R                     theme_ggp2g   59     0
#> 372              R/theme_ggp2g.R                     theme_ggp2g   60     0
#> 373              R/theme_ggp2g.R                     theme_ggp2g   61     0
#> 374              R/theme_ggp2g.R                     theme_ggp2g   62     0
#> 375              R/theme_ggp2g.R                     theme_ggp2g   63     0
#> 376              R/theme_ggp2g.R                     theme_ggp2g   64     0
#> 377              R/theme_ggp2g.R                     theme_ggp2g   67     0
#> 378              R/theme_ggp2g.R                     theme_ggp2g   68     0
#> 379              R/theme_ggp2g.R                     theme_ggp2g   70     0
#> 380              R/theme_ggp2g.R                     theme_ggp2g   72     0
#> 381              R/theme_ggp2g.R                     theme_ggp2g   73     0
#> 382              R/theme_ggp2g.R                     theme_ggp2g   74     0
#> 383              R/theme_ggp2g.R                     theme_ggp2g   79     0
#> 384              R/theme_ggp2g.R                     theme_ggp2g   80     0
#> 385              R/theme_ggp2g.R                     theme_ggp2g   81     0
#> 386              R/theme_ggp2g.R                     theme_ggp2g   82     0
#> 387              R/theme_ggp2g.R                     theme_ggp2g   83     0
#> 388              R/theme_ggp2g.R                     theme_ggp2g   84     0
#> 389              R/theme_ggp2g.R                     theme_ggp2g   88     0
#> 390              R/theme_ggp2g.R                     theme_ggp2g   90     0
#> 391              R/theme_ggp2g.R                     theme_ggp2g   91     0
#> 392              R/theme_ggp2g.R                     theme_ggp2g   92     0
#> 393              R/theme_ggp2g.R                     theme_ggp2g   93     0
#> 394              R/theme_ggp2g.R                     theme_ggp2g   97     0
#> 395              R/theme_ggp2g.R                     theme_ggp2g   98     0
#> 396              R/theme_ggp2g.R                     theme_ggp2g   99     0
#> 397              R/theme_ggp2g.R                     theme_ggp2g  100     0
#> 398              R/theme_ggp2g.R                     theme_ggp2g  103     0
#> 399              R/theme_ggp2g.R                     theme_ggp2g  104     0
#> 400              R/theme_ggp2g.R                     theme_ggp2g  105     0
#> 401              R/theme_ggp2g.R                     theme_ggp2g  106     0
#> 402              R/theme_ggp2g.R                     theme_ggp2g  108     0
#> 403              R/theme_ggp2g.R                     theme_ggp2g  110     0
#> 404              R/theme_ggp2g.R                     theme_ggp2g  111     0
#> 405              R/theme_ggp2g.R                     theme_ggp2g  112     0
#> 406              R/theme_ggp2g.R                     theme_ggp2g  114     0
#> 407              R/theme_ggp2g.R                     theme_ggp2g  119     0
#> 408              R/theme_ggp2g.R                     theme_ggp2g  120     0
#> 409              R/theme_ggp2g.R                     theme_ggp2g  128     0
#> 410              R/theme_ggp2g.R                     theme_ggp2g  129     0
#> 411              R/theme_ggp2g.R                     theme_ggp2g  131     0
#> 412              R/theme_ggp2g.R                     theme_ggp2g  132     0
#> 413              R/theme_ggp2g.R                     theme_ggp2g  133     0
#> 414              R/theme_ggp2g.R                     theme_ggp2g  136     0
#> 415              R/theme_ggp2g.R                     theme_ggp2g  139     0
#> 416              R/theme_ggp2g.R                     theme_ggp2g  140     0
#> 417              R/theme_ggp2g.R                     theme_ggp2g  142     0
#> 418         R/verify_inst_path.R                verify_inst_path   12     0
#> 419         R/verify_inst_path.R                verify_inst_path   15     0
#> 420         R/verify_inst_path.R                verify_inst_path   16     0
#> 421         R/verify_inst_path.R                verify_inst_path   20     0
```

Write the coverage as a markdown table:

``` r

cat(covr::coverage_to_markdown(cov), sep = "\n")
```

| File                         | Coverage |
|:-----------------------------|---------:|
| Total                        |   17.58% |
| R/add_match_col.R            |  100.00% |
| R/classify_wada_substances.R |    0.00% |
| R/clean_dates.R              |    0.00% |
| R/clean_sports.R             |   93.75% |
| R/clip_top_file.R            |    0.00% |
| R/create_word_boundary.R     |    0.00% |
| R/dtstamp.R                  |    0.00% |
| R/export_data.R              |    0.00% |
| R/export_extdata.R           |    0.00% |
| R/get_recent_file.R          |    0.00% |
| R/get_recent.R               |    0.00% |
| R/get_sanctions_data.R       |   68.09% |
| R/make_regex.R               |  100.00% |
| R/nin.R                      |  100.00% |
| R/pivot_term_long.R          |    0.00% |
| R/polite-scrape.R            |    0.00% |
| R/process_text.R             |   87.50% |
| R/reclass_substance.R        |    0.00% |
| R/split_cols.R               |    0.00% |
| R/theme_ggp2g.R              |    0.00% |
| R/verify_inst_path.R         |    0.00% |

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
| R/clip_top_file.R | clip_top_file | 15 | 3 | 1 | TRUE | 0 |
| R/clip_top_file.R | clip_top_file | 15 | 3 | 2 | FALSE | 0 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 1 | csv | 0 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 2 | rds | 0 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 3 | txt | 0 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 4 | tsv | 0 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 5 | dat | 0 |
| R/clip_top_file.R | clip_top_file | 18 | 17 | 6 |  | 0 |
| R/dtstamp.R | dtstamp | 36 | 5 | 1 | TRUE | 0 |
| R/dtstamp.R | dtstamp | 36 | 5 | 2 | FALSE | 0 |
| R/dtstamp.R | dtstamp | 42 | 5 | 1 | TRUE | 0 |
| R/dtstamp.R | dtstamp | 42 | 5 | 2 | FALSE | 0 |
| R/dtstamp.R | dtstamp | 44 | 12 | 1 | TRUE | 0 |
| R/dtstamp.R | dtstamp | 44 | 12 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 25 | 3 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 25 | 3 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 27 | 10 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 27 | 10 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 29 | 10 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 29 | 10 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 37 | 3 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 37 | 3 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 39 | 10 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 39 | 10 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 41 | 10 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 41 | 10 | 2 | FALSE | 0 |
| R/export_data.R | export_data | 47 | 3 | 1 | TRUE | 0 |
| R/export_data.R | export_data | 47 | 3 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 24 | 3 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 24 | 3 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 26 | 10 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 26 | 10 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 28 | 10 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 28 | 10 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 36 | 3 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 36 | 3 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 38 | 10 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 38 | 10 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 40 | 10 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 40 | 10 | 2 | FALSE | 0 |
| R/export_extdata.R | export_extdata | 46 | 3 | 1 | TRUE | 0 |
| R/export_extdata.R | export_extdata | 46 | 3 | 2 | FALSE | 0 |
| R/get_recent_file.R | get_recent_file | 17 | 3 | 1 | TRUE | 0 |
| R/get_recent_file.R | get_recent_file | 17 | 3 | 2 | FALSE | 0 |
| R/get_recent_file.R | get_recent_file | 23 | 3 | 1 | TRUE | 0 |
| R/get_recent_file.R | get_recent_file | 23 | 3 | 2 | FALSE | 0 |
| R/get_recent_file.R | get_recent_file | 27 | 3 | 1 | TRUE | 0 |
| R/get_recent_file.R | get_recent_file | 27 | 3 | 2 | FALSE | 0 |
| R/get_recent_file.R | get_recent_file | 47 | 3 | 1 | TRUE | 0 |
| R/get_recent_file.R | get_recent_file | 47 | 3 | 2 | FALSE | 0 |
| R/get_recent_file.R | get_recent_file | 56 | 3 | 1 | TRUE | 0 |
| R/get_recent_file.R | get_recent_file | 56 | 3 | 2 | FALSE | 0 |
| R/get_recent.R | get_recent | 21 | 3 | 1 | TRUE | 0 |
| R/get_recent.R | get_recent | 21 | 3 | 2 | FALSE | 0 |
| R/get_recent.R | get_recent | 35 | 4 | 1 | TRUE | 0 |
| R/get_recent.R | get_recent | 35 | 4 | 2 | FALSE | 0 |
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
| R/pivot_term_long.R | pivot_term_long | 22 | 3 | 1 | TRUE | 0 |
| R/pivot_term_long.R | pivot_term_long | 22 | 3 | 2 | FALSE | 0 |
| R/polite-scrape.R | %otherwise% | 8 | 3 | 1 | TRUE | 0 |
| R/polite-scrape.R | %otherwise% | 8 | 3 | 2 | FALSE | 0 |
| R/polite-scrape.R | polite_fetch_rtxt | 27 | 3 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_fetch_rtxt | 27 | 3 | 2 | FALSE | 0 |
| R/polite-scrape.R | check_rtxt | 51 | 3 | 1 | TRUE | 0 |
| R/polite-scrape.R | check_rtxt | 51 | 3 | 2 | FALSE | 0 |
| R/polite-scrape.R | guess_basename | 67 | 3 | 1 | TRUE | 0 |
| R/polite-scrape.R | guess_basename | 67 | 3 | 2 | FALSE | 0 |
| R/polite-scrape.R | guess_basename | 70 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | guess_basename | 70 | 5 | 2 | FALSE | 0 |
| R/polite-scrape.R | polite_download_file | 99 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_download_file | 99 | 5 | 2 | FALSE | 0 |
| R/polite-scrape.R | polite_download_file | 103 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_download_file | 103 | 5 | 2 | FALSE | 0 |
| R/polite-scrape.R | polite_download_file | 107 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_download_file | 107 | 5 | 2 | FALSE | 0 |
| R/polite-scrape.R | polite_download_file | 114 | 5 | 1 | TRUE | 0 |
| R/polite-scrape.R | polite_download_file | 114 | 5 | 2 | FALSE | 0 |
| R/process_text.R | process_text | 39 | 3 | 1 | TRUE | 0 |
| R/process_text.R | process_text | 39 | 3 | 2 | FALSE | 4 |
| R/reclass_substance.R | reclass_substance | 15 | 3 | 1 | TRUE | 0 |
| R/reclass_substance.R | reclass_substance | 15 | 3 | 2 | FALSE | 0 |
| R/verify_inst_path.R | verify_inst_path | 15 | 3 | 1 | TRUE | 0 |
| R/verify_inst_path.R | verify_inst_path | 15 | 3 | 2 | FALSE | 0 |

[`vignette("code-complexity")`](https://mjfrigaard.github.io/dopingdata/articles/code-complexity.md)
covers the size and complexity of the code.
