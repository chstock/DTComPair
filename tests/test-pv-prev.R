library(DTComPair)

# Projecting to the study prevalence must reproduce the observed predictive values
# and keep each interval around its estimate.
data(Paired1)
acc <- acc.1test(tab.1test(d = d, y = y1, data = Paired1))
out <- pv.prev(pi = mean(Paired1$d), acc = acc)

stopifnot(abs(out["ppv_est"] - acc$ppv["est"]) < 1e-12)
stopifnot(abs(out["npv_est"] - acc$npv["est"]) < 1e-12)
stopifnot(out["npv_lcl"] < out["npv_est"], out["npv_est"] < out["npv_ucl"])
