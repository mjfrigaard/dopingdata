# Classifying substances

``` r

library(dopingdata)
```

``` r

if ("pak" %nin% loadedNamespaces()) {
  install.packages("pak", quiet = TRUE)
}
pkgs <- c("dplyr", "stringr", "tidyr", "forcats")
pak::pak(pkgs)
```

``` r

library(dplyr)
library(stringr)
library(tidyr)
library(forcats)
```

This vignette covers classifying ‘adverse analytic findings’ for a
single banned substance. Reproducing the `tidy_sports` dataset from the
[“clean-sports”](https://mjfrigaard.github.io/dopingdata/articles/clean-sports.md)
article:

``` r

usada_raw <- get_sanctions_data()
usada <- process_text(raw_data = usada_raw)

bad_dates <- subset(usada,
  grepl("^original", usada[['sanction_announced']]))
good_dates <- subset(usada,
  !grepl("^original", usada[['sanction_announced']]) & sanction_announced != "")

cleaned_dates <- clean_dates(
  df = bad_dates,
  date_col = "sanction_announced",
  split = "updated",
  pattern = "original")
names(cleaned_dates)[names(cleaned_dates) == 'split_date'] <- 'sanction_date'
names(cleaned_dates)[names(cleaned_dates) == 'pattern_date'] <- 'original_date'
good_dates$sanction_date <- as.Date(x = good_dates[['sanction_announced']],
                                    format = "%m/%d/%Y")
nms <- intersect(names(cleaned_dates), names(good_dates))
usada_dates <- rbind(good_dates, cleaned_dates[nms])

tidy_sports <- clean_sports(df = usada_dates, sport_col = "sport", tidy = TRUE)
str(tidy_sports)
#> 'data.frame':    716 obs. of  9 variables:
#>  $ athlete           : chr  "holloway, collin" "foster, shea" "lingafeldt, seth" "samelo do amaral, rider" ...
#>  $ sport             : chr  "basketball" "para track & field" "weightlifting" "brazilian jiu-jitsu" ...
#>  $ substance_reason  : chr  "bpc-157; tb-500" "roxadustat" "testosterone" "drostanolone; nandrolone; 19-norsteroids" ...
#>  $ sanction_terms    : chr  "2-year suspension; loss of results" "4-year suspension; loss of results" "1-year suspension; loss of results" "3-year suspension; loss of results" ...
#>  $ sanction_announced: chr  "12/07/2026" "10/30/2026" "09/24/2026" "09/21/2026" ...
#>  $ sanction_date     : Date, format: "2026-12-07" "2026-10-30" ...
#>  $ support_personnel : logi  FALSE FALSE FALSE FALSE FALSE FALSE ...
#>  $ paralympic        : logi  FALSE TRUE FALSE FALSE FALSE FALSE ...
#>  $ multiple_sports   : logi  FALSE FALSE FALSE FALSE FALSE FALSE ...
```

## AAFs vs ADRVs

The sanctions are divided into two categories:

- `analytic`: [Adverse Analytical
  Finding](https://www.usada.org/spirit-of-sport/education/alphabet-soup-results-management/#:~:text),
  AAF; *An AAF is a report from a WADA-accredited laboratory that
  identifies the presence of a prohibited substance and/or its
  metabolites or markers in a sample.*

- `non-analytic`: [Non-Analytical Anti-doping Rule
  Violation](https://www.usada.org/spirit-of-sport/education/non-analytical-anti-doping-rule-violations/)
  ADRV; *a non-analytical anti-doping rule violation does not stem from
  a positive urine or blood sample, but instead originates from, and is
  substantiated by, other evidence of doping or violations by an athlete
  or athlete support personnel.*.

### Substance/reason

The `substance_reason` column contains the details of the sanction,
which can include the following information:

1.  The name of the banned substance

2.  A description of the infraction (if non-analytic)

We will use regular expressions to identify the type of substance behind
the sanction. See the examples below:

``` r

stringr::str_view(tidy_sports[['substance_reason']], 
  "use \\(epo & hgh\\)", match = TRUE)
#> [697] │ erythropoietin (epo) and non-analytical: <use (epo & hgh)>
```

``` r

stringr::str_view(tidy_sports[['substance_reason']],
  "tampering, complicity", match = TRUE)
#> [207] │ non-analytical: <tampering, complicity>
```

Most of the non-analytic sanctions include the terms
`non-analytic`/`non-analytical`/etc., as a prefix in the
`substance_reason` column.

### Sanction types

I can pass these terms as regular expressions to create the
`sanction_type` variable, which will contain two values: `non-analytic`
and `analytic`. I’ll save this variable in a new intermediate
`substances` dataset:

``` r

substances <- dplyr::mutate(.data = tidy_sports,
    sanction_type = dplyr::case_when(
      stringr::str_detect(string = substance_reason,
        "non-analytical") ~ "non-analytic",
      !stringr::str_detect(substance_reason,
        "non-analytical") ~ "analytic",
      TRUE ~ NA_character_
    )
  )
substances |>
  dplyr::count(sanction_type, sort = TRUE)
```

| sanction_type |   n |
|:--------------|----:|
| analytic      | 557 |
| non-analytic  | 159 |

Now I can filter `substances` to the `analytical` sanctions in
`sanction_type`.

#### *How can I identify the single vs. multiple substances?*

Let’s take a look at four different sanctions, pulled from the live data
(one for each combination of `sanction_type` and single vs. multiple
substance/reason):

``` r

substance_type_examples <- substances |>
  dplyr::mutate(substance_cat = dplyr::if_else(
    stringr::str_detect(substance_reason, "; |, | and | & | / "),
    "multiple", "single")) |>
  dplyr::group_by(sanction_type, substance_cat) |>
  dplyr::slice_head(n = 1) |>
  dplyr::ungroup() |>
  dplyr::select(athlete, substance_reason, sanction_type, substance_cat)
substance_type_examples
```

| athlete | substance_reason | sanction_type | substance_cat |
|:---|:---|:---|:---|
| holloway, collin | bpc-157; tb-500 | analytic | multiple |
| foster, shea | roxadustat | analytic | single |
| anmaw mengesha, adane | non-analytical: use (intravenous infusion); tampering | non-analytic | multiple |
| hobbs, aleia | non-analytical: use (intravenous infusion) | non-analytic | single |

### Substance category

We can see analytic and non-analytic sanctions, with both single and
multiple substance/reason. Fortunately, the sanctions with multiple
items are separated by either semicolons (`;`), commas (`,`), or a
conjunction (`and`), and can be separated by a regular expression:

``` r

dplyr::mutate(substance_type_examples,
  substance_cat = dplyr::case_when(
    # identify the multiple_sr substances using a regular expression
    stringr::str_detect(substance_reason, "; |, | and | & | / ") ~ 'multiple',
    # negate the regular expression for the single substances
    !stringr::str_detect(substance_reason, "; |, | and | & | / ") ~ 'single',
    TRUE ~ NA_character_)) |>
  dplyr::count(substance_cat, substance_reason) |>
  tidyr::pivot_wider(names_from = substance_cat, values_from = n)
```

| substance_reason                                      | multiple | single |
|:------------------------------------------------------|---------:|-------:|
| bpc-157; tb-500                                       |        1 |     NA |
| non-analytical: use (intravenous infusion); tampering |        1 |     NA |
| non-analytical: use (intravenous infusion)            |       NA |      1 |
| roxadustat                                            |       NA |      1 |

The `substance_cat` identifier can be used to separate sanctions with
multiple substance/reasons from sanctions with a single substance or
reason.

``` r

substances <- substances |>
  dplyr::mutate(substance_cat = dplyr::case_when(
    stringr::str_detect(substance_reason, "; |, | and | & | / ") ~ 'multiple',
    !stringr::str_detect(substance_reason, "; |, | and | & | / ") ~ 'single',
    TRUE ~ NA_character_))
substances |> 
  dplyr::count(substance_cat, sort = TRUE)
```

| substance_cat |   n |
|:--------------|----:|
| single        | 529 |
| multiple      | 187 |

## Single analytic substances

First create a dataset that contains the sanctions with a *single*
substance listed. Store these in `single_analytic_substances`.

``` r

single_analytic_substances <- substances |>
  dplyr::filter(substance_cat == 'single' & sanction_type == "analytic")
```

View the top ten single analytic substances:

``` r

single_analytic_substances |> 
  dplyr::count(substance_reason, sort = TRUE) |> 
  head(10)
```

| substance_reason              |   n |
|:------------------------------|----:|
| androgenic anabolic steroid   |  46 |
| cannabinoids                  |  46 |
| ostarine                      |  40 |
| clomiphene                    |  21 |
| testosterone                  |  16 |
| meldonium                     |  14 |
| dehydroepiandrosterone (dhea) |  11 |
| spironolactone                |  11 |
| stanozolol                    |  11 |
| clenbuterol                   |  10 |

## Multiple analytic substances

Next create a dataset with the sanctions listing *multiple* substances
in `substance_reason`. Store these in `multiple_analytic_substances`.

``` r

multiple_analytic_substances <- substances |>
  dplyr::filter(substance_cat == 'multiple' & sanction_type == "analytic")
```

View the top ten multiple analytic substances:

``` r

multiple_analytic_substances |> 
  dplyr::count(substance_reason, sort = TRUE) |> 
  head(10)
```

| substance_reason | n |
|:---|---:|
| ostarine; lgd-4033 | 4 |
| clomiphene and its metabolite | 3 |
| androgenic anabolic steroid & 19-norandrosterone (19-na) | 2 |
| benzoylecgonine and methylecgonine | 2 |
| ostarine; lgd-4033; gw1516 | 2 |
| stanozolol; drostanolone | 2 |
| 1-androstenedione and its metabolite | 1 |
| 1-testosterone and 1-androstenedione | 1 |
| 19-norandrosterone (19-na), 19-noretiocholanolone, and drostanolone and its metabolites | 1 |
| 19-norandrosterone (19-na), drostanolone and its metabolites, and epitrenbolone | 1 |

### Tidying substances

Tidying the sanctions with multiple [WADA banned
substances](https://www.wada-ama.org/en/prohibited-list?q) (i.e., one
substance per athlete per row) will result in certain athletes appearing
in the dataset more than once. The regular expressions below cover a
range of semicolons, tabs, and spaces to identify and separate each
substance.

#### add_match_col()

> *I’ve written the
> [`add_match_col()`](https://mjfrigaard.github.io/dopingdata/reference/add_match_col.md)
> function, which creates a new `'matched'` column with the matched
> regular expression pattern (it’s like
> [`stringr::str_view()`](https://stringr.tidyverse.org/reference/str_view.html),
> but in a `data.frame`/`tibble`). I used
> [`add_match_col()`](https://mjfrigaard.github.io/dopingdata/reference/add_match_col.md)
> while determining the correct pattern to match on (i.e., any
> substances listing `metabolites`):*

``` r

dplyr::mutate(substance_type_examples,
  # add matched column
  punct_match = add_match_col(
    string = substance_reason,
    pattern = "[[:punct:]]")) |>
  dplyr::select(substance_reason, dplyr::last_col())
```

| substance_reason                                      | punct_match   |
|:------------------------------------------------------|:--------------|
| bpc-157; tb-500                                       | -, ;, -       |
| roxadustat                                            | NA            |
| non-analytical: use (intravenous infusion); tampering | -, :, (, ), ; |
| non-analytical: use (intravenous infusion)            | -, :, (, )    |

> *The rows above are all matching correctly on the regular expression
> pattern.*

Below are a series of regular expression to 1) match the substances that
list `metabolites` 2) differentiate the multiple substances, and 3)
trims the white space from the tidy `substance_reason` column.

The code below tests this pattern on a sample from
`multiple_analytic_substances` before its passed to
[`tidyr::separate_rows()`](https://tidyr.tidyverse.org/reference/separate_rows.html):

``` r

dplyr::sample_n(multiple_analytic_substances, size = 10, replace = FALSE) |> 
  dplyr::mutate(
    # replace plurals
      substance_reason = stringr::str_replace_all(substance_reason,
        "and its metabolite|and its metabolites|its metabolite",
        "(metabolite)")) |> 
    tidyr::separate_rows(substance_reason, 
        sep = "; |;\t|\\t|, |;| and |and a |and | & | / ") |> 
    dplyr::mutate(substance_reason = trimws(substance_reason, "both")) |> 
    dplyr::select(athlete, substance_reason)
```

| athlete                    | substance_reason                          |
|:---------------------------|:------------------------------------------|
| smolyakov, dmitry          | recombinant human erythropoietin (rhuepo) |
| smolyakov, dmitry          | intact human chorionic gonadtrophin (hcg) |
| dickey, duane              | phentermine                               |
| dickey, duane              | boldenone                                 |
| dickey, duane              | nandrolone                                |
| acevedo-fuller, carlee     | higenamine                                |
| acevedo-fuller, carlee     | 1,4-dimethylpentylamine                   |
| cannetti, guido            | hydrochlorothiazide                       |
| cannetti, guido            | chlorothiazide                            |
| cannetti, guido            | ostarine                                  |
| cannetti, guido            | stanozolol metabolites                    |
| lewis-parry, chi           | drostanolone                              |
| lewis-parry, chi           | stanozolol                                |
| lewis-parry, chi           | dehydrochloromethyltestosterone (dhcmt)   |
| lewis-parry, chi           | tampering                                 |
| porfirio de araùjo, tayane | 19‐norandrosterone (19‐na)                |
| porfirio de araùjo, tayane | 19-noretiocholanolone                     |
| oprea, erin                | ostarine                                  |
| oprea, erin                | lgd-4033                                  |
| oprea, erin                | testosterone                              |
| storie, logan              | ostarine                                  |
| storie, logan              | lgd‐4033                                  |
| storie, logan              | gw1516                                    |
| forrest, evan              | boldenone                                 |
| forrest, evan              | drostanolone                              |
| forrest, evan              | methandienone                             |
| forrest, evan              | nandrolone                                |
| forrest, evan              | testosterone                              |
| bond, michael              | ostarine                                  |
| bond, michael              | rad140                                    |
| bond, michael              | gw1516                                    |

After confirming the pattern is working, the output will be stored in
`tidy_multiple_substances`.

``` r

tidy_multiple_substances <- dplyr::mutate(multiple_analytic_substances,
  # replace plurals
    substance_reason = stringr::str_replace_all(substance_reason,
      "and its metabolite|and its metabolites|its metabolite",
      "(metabolite)")) |> 
  tidyr::separate_rows(substance_reason, 
      sep = "; |;\t|\\t|, |;| and |and a |and | & | / ") |> 
  dplyr::mutate(substance_reason = trimws(substance_reason, "both"))
```

With both single and multiple substances in tidy format, they can be
combined together into a single `tidy_substances` dataset.

``` r

tidy_substances <- rbind(single_analytic_substances, tidy_multiple_substances) 
```

The top 10 tidy substances are below:

``` r

tidy_substances |> 
  dplyr::count(substance_reason, sort = TRUE) |> 
  head(10)
```

| substance_reason            |   n |
|:----------------------------|----:|
| ostarine                    |  68 |
| androgenic anabolic steroid |  60 |
| cannabinoids                |  48 |
| clomiphene                  |  35 |
| testosterone                |  34 |
| gw1516                      |  20 |
| hydrochlorothiazide         |  17 |
| stanozolol                  |  17 |
| lgd-4033                    |  16 |
| drostanolone                |  15 |

## classify_wada_substances()

To identify the [WADA banned
substances](https://www.wada-ama.org/en/prohibited-list#search-anchor),
I’ve written
[`classify_wada_substances()`](https://mjfrigaard.github.io/dopingdata/reference/classify_wada_substances.md),
a function that scans the `substance_reason` column and identifies any
substances found on the [WADA
list](https://www.wada-ama.org/sites/default/files/2022-09/2023list_en_final_9_september_2022.pdf).
See the
[`classify_wada_substances()`](https://mjfrigaard.github.io/dopingdata/reference/classify_wada_substances.md)
documentation for more information.

### WADA Classes

[`classify_wada_substances()`](https://mjfrigaard.github.io/dopingdata/reference/classify_wada_substances.md)
creates a `substance_group` variable with each of the WADA
classifications (stored in `dopingdata::wada_classes`):

``` r

dopingdata::wada_classes
```

| Classification                        |
|:--------------------------------------|
| S1 ANABOLIC AGENTS                    |
| S2 PEP HORMONES/G FACTORS/MIMETICS    |
| S3 BETA-2 AGONISTS                    |
| S4 HORMONE AND METABOLIC MODULATORS   |
| S5 DIURETICS/MASKING AGENTS           |
| S6 STIMULANTS                         |
| S7 NARCOTICS                          |
| S8 CANNABINOIDS                       |
| S9 GLUCOCORTICOIDS                    |
| S0 UNAPPROVED SUBSTANCES              |
| M1 MANIPULATION OF BLOOD              |
| M2 CHEMICAL AND PHYSICAL MANIPULATION |
| M3 GENE AND CELL DOPING               |
| P1 BETA-BLOCKERS                      |

`dopingdata` stores vectors with each substance group in the WADA list
(the `S1 ANABOLIC AGENTS` substances are below):

``` r

head(dopingdata::s1_substances, 10)
#>  [1] "3α-hydroxy-5α-androst-1-en-17-one"              
#>  [2] "androgenic anabolic steroid"                    
#>  [3] "androgenic anabolic steroids"                   
#>  [4] "anabolic agent"                                 
#>  [5] "anabolic agents"                                
#>  [6] "anabolic steroid"                               
#>  [7] "anabolic steroids"                              
#>  [8] "androstenedione"                                
#>  [9] "metabolites of androstenedione"                 
#> [10] "1-androstenediol (5α-androst-1-ene-3β,17β-diol)"
```

The substance group vectors are passed to make_regex() to create a
regular expressions (`s1_regex`), which we can use to match the
`substance_reason` column on (see the example using the live
`tidy_substances` dataset built above):

``` r

s1_regex <- make_regex(x = dopingdata::s1_substances, wb = TRUE)
stringr::str_view(string = tidy_substances$substance_reason,
  pattern = s1_regex, match = TRUE)
#>  [2] │ <testosterone>
#>  [3] │ <testosterone>
#>  [8] │ dehydrochlormethyltestosterone (<dhcmt>)
#> [12] │ <testosterone>
#> [13] │ <dehydroepiandrosterone> (<dhea>)
#> [15] │ <dehydroepiandrosterone> (<dhea>)
#> [17] │ <androgenic anabolic steroid>
#> [26] │ <androgenic anabolic steroid>
#> [29] │ <dehydroepiandrosterone> (<dhea>)
#> [30] │ <testosterone>
#> [31] │ <testosterone>
#> [32] │ <testosterone>
#> [34] │ <dehydroepiandrosterone> (<dhea>)
#> [37] │ <ostarine>
#> [39] │ <drostanolone>
#> [40] │ <androgenic anabolic steroid>
#> [44] │ <ostarine>
#> [46] │ <metenolone>
#> [48] │ <androgenic anabolic steroid>
#> [49] │ <oxandrolone>
#> ... and 357 more
```

The output from
[`classify_wada_substances()`](https://mjfrigaard.github.io/dopingdata/reference/classify_wada_substances.md)
can be used to answer questions like: *what `substance_group`’s appear
the most?*

``` r

tidy_substances <- classify_wada_substances(
  usada_data = tidy_substances,
  subs_column = "substance_reason") 
```

[`classify_wada_substances()`](https://mjfrigaard.github.io/dopingdata/reference/classify_wada_substances.md)
checks each substance against one pattern per WADA class. It builds each
pattern with
[`make_regex()`](https://mjfrigaard.github.io/dopingdata/reference/make_regex.md),
the same helper used for `s1_regex` above. The tree below comes from
[`stackcallr`](https://mjfrigaard.github.io/stackcallr/):

``` r

stackcallr::call_tree_dir("../R", root = "classify_wada_substances")
```

    █─classify_wada_substances
    └─make_regex

### **UNCLASSIFIED** single substances

The following `single` substances are marked as `UNCLASSIFIED`:

``` r

tidy_substances |>
  dplyr::filter(
      substance_cat == "single" & 
      substance_group == "UNCLASSIFIED" & 
      substance_reason != "") |>
  dplyr::distinct(athlete, substance_reason)
```

| athlete           | substance_reason               |
|:------------------|:-------------------------------|
| foster, shea      | roxadustat                     |
| koech, jonah      | adverse passport finding (apf) |
| brinegar, michael | adverse passport finding (apf) |
| rodriguez, yair   | 3 whereabouts failures         |

The final unclassified substance is actually a result from a
miss-classified sanction type (for `rodriguez, yair`).

``` r

tidy_substances |>
  dplyr::filter(athlete == "rodriguez, yair") |>
  dplyr::select(athlete, substance_reason, substance_group, sanction_type)
```

| athlete         | substance_reason       | substance_group | sanction_type |
|:----------------|:-----------------------|:----------------|:--------------|
| rodriguez, yair | 3 whereabouts failures | UNCLASSIFIED    | analytic      |

For this particular athlete, 1) the `sanction_type` should be
`non-analytic`, and 2) the `substance_group` should be missing
(`NA_character_`)

``` r

tidy_substances <- tidy_substances |>
  dplyr::mutate(sanction_type = dplyr::case_when(
    athlete == "rodriguez, yair" ~ "non-analytic",
    TRUE ~ sanction_type
  )) |> 
  dplyr::mutate(substance_group = dplyr::case_when(
    athlete == "rodriguez, yair" ~ NA_character_,
    TRUE ~ substance_group
  )) 
tidy_substances |>
  dplyr::filter(athlete == "rodriguez, yair") |>
  dplyr::select(athlete, substance_reason, substance_group, sanction_type)
```

| athlete         | substance_reason       | substance_group | sanction_type |
|:----------------|:-----------------------|:----------------|:--------------|
| rodriguez, yair | 3 whereabouts failures | NA              | non-analytic  |

### **UNCLASSIFIED** multiple substances

``` r

tidy_substances |>
  dplyr::filter(
      substance_cat == "multiple" & 
      substance_group == "UNCLASSIFIED" & 
      substance_reason != "") |>
  dplyr::distinct(substance_reason)
```

| substance_reason                                                    |
|:--------------------------------------------------------------------|
| 2a-methyl-5a-androstan-3a-ol-17-one                                 |
| d-methamphetamine                                                   |
| arimistane                                                          |
| torasemide                                                          |
| possession                                                          |
| use/attempted use                                                   |
| evading sample collection                                           |
| igf-1                                                               |
| human chorionic gonadotropin (hcg)                                  |
| aod-9064                                                            |
| s-23                                                                |
| intact human chorionic gonadtrophin (hcg)                           |
| thiazide metabolite 4-amino-6-chloro-1,3-benzenedisulfonamide (acb) |
| methylecgonine                                                      |
| propylhexadrine                                                     |
| androstatrienedione                                                 |
| androst-(2,3)-en-17-one                                             |
| non-anatlyical: administration                                      |
| trafficking                                                         |
| human chorionic gonadotrophin (hcg)                                 |
| violation of period of ineligibility                                |

## Re-classifying substances

Any substances that are not classified from the existing WADA list can
be added with
[`reclass_substance()`](https://mjfrigaard.github.io/dopingdata/reference/reclass_substance.md)
(these substances can also added to their relative vector and regular
expression in `data-raw/`)

### **reclass_substance()**

[`reclass_substance()`](https://mjfrigaard.github.io/dopingdata/reference/reclass_substance.md)
takes a `df`, `substance`, and `value`:

``` r

# 2a-methyl-5a-androstan-3a-ol-17-one ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=arimistane&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "^2a-methyl-5a-androstan-3a-ol-17-one$",
  value = "S1 ANABOLIC AGENTS")
# d-methamphetamine ----
# https://www.usada.org/sanction/hillary-tran-accepts-doping-sanction/
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "d-methamphetamine",
  value = "S6 STIMULANTS")
# arimistane ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=arimistane&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "arimistane",
  value = "S4 HORMONE AND METABOLIC MODULATORS")
# torasemide ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=torasemide&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "torasemide",
  value = "S5 DIURETICS/MASKING AGENTS")
# igf-1 ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=igf-1&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "igf-1",
  value = "S2 PEP HORMONES/G FACTORS/MIMETICS")
# human chorionic gonadotropin (hcg)  ----
# https://www.usada.org/athletes/antidoping101/athlete-guide-anti-doping/
# https://www.usada.org/spirit-of-sport/education/wellness-and-anti-aging-clinics/
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "^human chorionic gonadotropin \\(hcg\\)$",
  value = "S2 PEP HORMONES/G FACTORS/MIMETICS")
# intact human chorionic gonadtrophin (hcg)  ----
# https://www.usada.org/athletes/antidoping101/athlete-guide-anti-doping/
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "^intact human chorionic gonadtrophin \\(hcg\\)$",
  value = "S2 PEP HORMONES/G FACTORS/MIMETICS")
# human chorionic gonadotrophin (hcg)  ----
# https://www.usada.org/athletes/antidoping101/athlete-guide-anti-doping/
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "human chorionic gonadotrophin \\(hcg\\)",
  value = "S2 PEP HORMONES/G FACTORS/MIMETICS")
# aod-9064  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=aod-9064&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "aod-9064",
  value = "S2 PEP HORMONES/G FACTORS/MIMETICS")
# s-23  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=s-23&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "s-23",
  value = "S1 ANABOLIC AGENTS")
# methenolone  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=methenolone&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "methenolone",
  value = "S1 ANABOLIC AGENTS")
# thiazide metabolite 4-amino-6-chloro-1,3-benzenedisulfonamide (acb)  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=thiazide&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "^thiazide metabolite 4-amino-6-chloro-1,3-benzenedisulfonamide \\(acb\\)$",
  value = "S5 DIURETICS/MASKING AGENTS")
# methylecgonine  ----
# https://www.usada.org/sanction/mike-alexandrov-accepts-doping-sanction/
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "methylecgonine",
  value = "S6 STIMULANTS")
# propylhexadrine  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=propylhexadrine&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "propylhexadrine",
  value = "S6 STIMULANTS")
# androstatrienedione  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=androstatrienedione&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "androstatrienedione",
  value = "S4 HORMONE AND METABOLIC MODULATORS")
# androst-(2,3)-en-17-one  ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=androst&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "androst-\\(2,3\\)-en-17-one",
  value = "S1 ANABOLIC AGENTS")
# methylclostebol ----
# https://www.wada-ama.org/en/prohibited-list?page=0&q=methylclostebol&all=1#search-anchor
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "methylclostebol",
  value = "S1 ANABOLIC AGENTS")
# promagnon  ----
# https://www.usada.org/sanction/u-s-judo-athlete-ohara-accepts-sanction-rule-violation/
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "promagnon",
  value = "S1 ANABOLIC AGENTS")
# 4-hydroxytriamterene  ----
# 4-Hydroxy Triamterene is a diuretic agent and metabolite of Triamterene
# https://www.scbt.com/p/4-hydroxy-triamterene-1226-52-4
tidy_substances <- reclass_substance(
  df = tidy_substances,
  substance = "4-hydroxytriamterene",
  value = "S5 DIURETICS/MASKING AGENTS")
```

After reclassifying the substances above, remaining
`UNCLASSIFIED`/`multiple` sanctions are all non-analytic:

``` r

tidy_substances |>
  dplyr::filter(
      substance_cat == "multiple" & 
      substance_group == "UNCLASSIFIED" & 
      substance_reason != "") |>
  dplyr::distinct(substance_reason) 
```

| substance_reason                     |
|:-------------------------------------|
| possession                           |
| use/attempted use                    |
| evading sample collection            |
| non-anatlyical: administration       |
| trafficking                          |
| violation of period of ineligibility |

Changing the `sanction_type` classification to non-analytic requires
missing (`NA_character_`) values for `substance_group`:

``` r

# Change sanction_type to non-analytic
tidy_substances <- tidy_substances |> 
  dplyr::mutate(
    sanction_type = dplyr::case_when(
      substance_group == "UNCLASSIFIED" & substance_reason == "possession" ~ "non-analytic",
      substance_group == "UNCLASSIFIED" & substance_reason == "use/attempted use" ~ "non-analytic",
      substance_group == "UNCLASSIFIED" & substance_reason == "evading sample collection" ~ "non-analytic",
      substance_group == "UNCLASSIFIED" & substance_reason == "non-anatlyical: administration" ~ "non-analytic",
      substance_group == "UNCLASSIFIED" & substance_reason == "trafficking" ~ "non-analytic",
      substance_group == "UNCLASSIFIED" & substance_reason == "adverse passport finding (apf)" ~ "non-analytic",
      substance_group == "UNCLASSIFIED" & substance_reason == "violation of period of ineligibility" ~ "non-analytic",
      TRUE ~ sanction_type
    )
  ) 
# Change substance_group to NA_character_
tidy_substances <- tidy_substances |> 
  dplyr::mutate(
    substance_group = dplyr::case_when(
      sanction_type == "non-analytic" ~ NA_character_,
      TRUE ~ substance_group)
    ) 
```

Remove the empty `substance_reason` values:

``` r

tidy_substances <- dplyr::filter(tidy_substances, substance_reason != "")
```

## Tidy substances

Now all the substances have been properly classified as [Adverse
Analytical
Findings](https://www.usada.org/spirit-of-sport/education/alphabet-soup-results-management/#:~:text).

``` r

tidy_substances |> 
  dplyr::count(sanction_type, substance_group) |> 
  tidyr::pivot_wider(names_from = sanction_type, values_from = n)
```

| substance_group                       | analytic | non-analytic |
|:--------------------------------------|---------:|-------------:|
| M1 MANIPULATION OF BLOOD              |        3 |           NA |
| M2 CHEMICAL AND PHYSICAL MANIPULATION |        1 |           NA |
| P1 BETA-BLOCKERS                      |        2 |           NA |
| S0 UNAPPROVED SUBSTANCES              |        3 |           NA |
| S1 ANABOLIC AGENTS                    |      380 |           NA |
| S2 PEP HORMONES/G FACTORS/MIMETICS    |       50 |           NA |
| S3 BETA-2 AGONISTS                    |       12 |           NA |
| S4 HORMONE AND METABOLIC MODULATORS   |      100 |           NA |
| S5 DIURETICS/MASKING AGENTS           |       75 |           NA |
| S6 STIMULANTS                         |       79 |           NA |
| S7 NARCOTICS                          |        2 |           NA |
| S8 CANNABINOIDS                       |       48 |           NA |
| S9 GLUCOCORTICOIDS                    |        6 |           NA |
| UNCLASSIFIED                          |        1 |           NA |
| NA                                    |       NA |            9 |

And the `non-analytic` sanctions are truly [Non-Analytical Anti-doping
Rule
Violations](https://www.usada.org/spirit-of-sport/education/non-analytical-anti-doping-rule-violations/).

``` r

dplyr::filter(tidy_substances, sanction_type == "non-analytic") |> 
  dplyr::count(substance_reason, substance_cat) |> 
  tidyr::pivot_wider(names_from = substance_cat, values_from = n)
```

| substance_reason                     | single | multiple |
|:-------------------------------------|-------:|---------:|
| 3 whereabouts failures               |      1 |       NA |
| adverse passport finding (apf)       |      2 |       NA |
| evading sample collection            |     NA |        1 |
| non-anatlyical: administration       |     NA |        1 |
| possession                           |     NA |        1 |
| trafficking                          |     NA |        1 |
| use/attempted use                    |     NA |        1 |
| violation of period of ineligibility |     NA |        1 |
