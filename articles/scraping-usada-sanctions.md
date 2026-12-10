# Scraping USADA sanctions

Packages:

``` r

library(dopingdata)
library(robotstxt)
options(robotstxt_warn = FALSE)
```

## USADA sanction data

The data comes from the [USADA sanctions
page](https://www.usada.org/results/sanctions/), which hosts two tables:

- the **sanctions table** (Athlete, Sport, Substance/Reason, Sanction
  Terms, Sanction Announced)
- the **prohibited association table**, listing athlete support
  personnel (coaches, trainers, etc.) currently ineligible under the
  Prohibited Association rule (Name, Suspension Ends)

## Use your manners

Because this package is built on top of the efforts of the fine people
who collected, organized, and shared their data, `dopingdata` uses the
[`polite` package](https://dmi3kno.github.io/polite/) to fetch this
page, which respects `robots.txt` and its crawl-delay rules.

### Check `robots.txt`

``` r

rtxt <- robotstxt::robotstxt(domain = "https://www.usada.org/")

rtxt$check(
  paths = c("results/", "results/sanctions/"),
  bot   = "*"
)
```

## Getting the data

Rather than scraping the page yourself, `dopingdata` provides a small
cached API modeled on the
[`fightr`](https://benyamindsmith.github.io/fightr/index.html) package:
`get_*()` functions return data from a local cache and refresh it
automatically once it’s more than `max_age_days` old (7 days by
default), and `update_*()` functions force a refresh. Fetching only ever
happens when you explicitly call one of these functions — never on
package load.

``` r

sanctions <- get_sanctions_data()
str(sanctions)
```

``` r

prohibited_association <- get_prohibited_association()
str(prohibited_association)
```

To force a refresh regardless of cache age:

``` r

update_sanctions_data(verbose = TRUE)
```

[`update_sanctions_data()`](https://mjfrigaard.github.io/dopingdata/reference/update_sanctions_data.md)
makes a single request for the page and refreshes both cached tables, so
calling
[`get_sanctions_data()`](https://mjfrigaard.github.io/dopingdata/reference/get_sanctions_data.md)
and
[`get_prohibited_association()`](https://mjfrigaard.github.io/dopingdata/reference/get_prohibited_association.md)
back to back doesn’t trigger two separate scrapes.

### Call stack

The tree below shows how
[`get_sanctions_data()`](https://mjfrigaard.github.io/dopingdata/reference/get_sanctions_data.md)
uses the cache. It comes from
[`stackcallr`](https://mjfrigaard.github.io/stackcallr/), which parses
the files in `R/` without running them.
[`util_cache_is_stale()`](https://mjfrigaard.github.io/dopingdata/reference/util_cache_is_stale.md)
checks the age of the cached file. When the file is stale,
[`update_sanctions_data()`](https://mjfrigaard.github.io/dopingdata/reference/update_sanctions_data.md)
fetches the page, checks its columns with
[`util_validate_cols()`](https://mjfrigaard.github.io/dopingdata/reference/util_validate_cols.md),
and writes the cache. Otherwise
[`util_read_cache()`](https://mjfrigaard.github.io/dopingdata/reference/util_read_cache.md)
reads the cached copy.

``` r

stackcallr::call_tree_dir("../R", root = "get_sanctions_data")
```

    █─get_sanctions_data
    ├─█─util_cache_is_stale
    │ └─util_sanctions_cache_dir
    ├─█─update_sanctions_data
    │ ├─█─util_fetch_usada_sanctions_page
    │ │ └─util_validate_cols
    │ └─█─util_write_cache
    │   └─util_sanctions_cache_dir
    └─█─util_read_cache
      └─util_sanctions_cache_dir

## Exporting the data

Some common tasks (like exporting a data frame as a `.csv` file into a
date-stamped folder) have been wrapped in functions:

``` r

usada_sanctions_raw <- get_sanctions_data()
str(usada_sanctions_raw)
#> Classes 'tbl_df', 'tbl' and 'data.frame':    1061 obs. of  5 variables:
#>  $ Athlete           : chr  "Pimenta, Pedro" "Holloway, Collin" "Foster, Shea" "Lingafeldt, Seth" ...
#>  $ Sport             : chr  "Brazilian Jiu-Jitsu" "Basketball" "Para Track and Field" "Weightlifting" ...
#>  $ Substance/Reason  : chr  "Clomiphene; Non-Analytical: Violation of Period of Ineligibility" "BPC-157; TB-500" "Roxadustat" "Testosterone" ...
#>  $ Sanction Terms    : chr  "1-Year Suspension; Loss of Results; Additional 2-Month Suspension" "2-Year Suspension; Loss of Results" "4-Year Suspension; Loss of Results" "1-Year Suspension; Loss of Results" ...
#>  $ Sanction Announced: chr  "Original: 09/26/2024; Updated: 12/08/2026" "12/07/2026" "10/30/2026" "09/24/2026" ...
```

``` r

export_data(
  x = usada_sanctions_raw,
  path = "../dev")
```

There’s also an
[`export_extdata()`](https://mjfrigaard.github.io/dopingdata/reference/export_extdata.md)
function if you’re storing the data in a package:

``` r

export_extdata(
  x = usada_sanctions_raw,
  path = "dev")
```
