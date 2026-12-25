library(DTComPair)

# The result must not depend on the name of the disease status column,
# and an unrelated column called "d" must not be used.
data(Paired1)
ref <- DLR("~ 1", "~ y1", "d", Paired1)
dat <- Paired1
names(dat)[names(dat) == "d"] <- "disease"
stopifnot(isTRUE(all.equal(DLR("~ 1", "~ y1", "disease", dat)$DLR, ref$DLR)))
dat$d <- 1 - dat$disease
stopifnot(isTRUE(all.equal(DLR("~ 1", "~ y1", "disease", dat)$DLR, ref$DLR)))
