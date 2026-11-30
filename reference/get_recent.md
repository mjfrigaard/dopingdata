# Return the most recent modification date

Return the most recent modification date

## Usage

``` r
get_recent(pth = ".", full = FALSE)
```

## Arguments

- pth:

  path to file or folder

- full:

  return datetime (instead of date)

## Value

A named character vector: `"dstmp"` containing the most recent
modification date, or `"dtstmp"` containing the full datetime when
`full = TRUE`.

## Examples

``` r
if (FALSE) { # \dontrun{
# invalid path raises an error
get_recent("wrong")
} # }
get_recent(tempdir())
#> ✔ The last modified date in '/tmp/Rtmp9pOu2C': 2026-11-30
#>        dstmp 
#> "2026-11-30" 
get_recent(tempdir(), full = TRUE)
#> ✔ The last modified datetime in '/tmp/Rtmp9pOu2C': 2026-11-30 19:24:05.80599927902222
#>                               dtstmp 
#> "2026-11-30 19:24:05.80599927902222" 
```
