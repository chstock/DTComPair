library(DTComPair)

# The result records the confidence interval method that was used.
tab1 <- read.tab.1test(a = 40, b = 5, c = 10, d = 45)
stopifnot(identical(acc.1test(tab1)$method.ci, "waldci"))
stopifnot(identical(acc.1test(tab1, method.ci = "exactci")$method.ci, "exactci"))
m <- "logitci"
stopifnot(identical(acc.1test(tab1, method.ci = m)$method.ci, "logitci"))

data(Paired1)
tab2 <- tab.paired(d, y1, y2, data = Paired1)
res <- acc.paired(tab2)
stopifnot(identical(res$Test1$method.ci, "waldci"))
res <- acc.paired(tab2, method.ci = "scoreci")
stopifnot(identical(res$Test1$method.ci, "scoreci"))
stopifnot(identical(res$Test2$method.ci, "scoreci"))
