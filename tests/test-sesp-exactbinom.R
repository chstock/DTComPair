library(DTComPair)

# Two-sided exact p-values must agree with stats::binom.test(), also for equal
# discordant counts and for more than 1023 discordant pairs.
for (bc in list(c(3, 3), c(600, 650), c(2, 9))) {
  tab <- read.tab.paired(10, bc[1], bc[2], 5,
                         10, bc[1], bc[2], 5)
  out <- sesp.exactbinom(tab)
  p <- stats::binom.test(bc[1], sum(bc), 0.5)$p.value
  stopifnot(isTRUE(all.equal(out$sensitivity[["p.value"]], p)))
  stopifnot(isTRUE(all.equal(out$specificity[["p.value"]], p)))
}
