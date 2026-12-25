library(DTComPair)

# Values other than 0 and 1 must be rejected, not truncated to integers.
rejected <- function(expr) {
  msg <- tryCatch({ expr; "" }, error = conditionMessage)
  grepl("must be coded as 0 or 1", msg)
}
b <- c(1, 1, 0, 0)
score <- c(0.9, 0.6, 0.4, 0.2)
stopifnot(rejected(tab.1test(b, score)))
stopifnot(rejected(tab.1test(b + 0.5, b)))
stopifnot(rejected(tab.paired(b, score, b)))
stopifnot(rejected(tab.paired(b, b, score)))
stopifnot(rejected(tab.paired(b + 0.5, b, b)))
stopifnot(identical(tab.paired(b, b, b)$diseased[3, 3], 2))
