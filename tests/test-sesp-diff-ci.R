library(DTComPair)

# Helper to compute Tango (1998) squared score statistic for delta = (n_pos_neg - n_neg_pos) / n
# where pos_count is the discordant count favoring test 2 and neg_count favors test 1.
tango_score_z2 <- function(pos_count, neg_count, n, delta) {
  a <- 2 * n
  b_coef <- -neg_count - pos_count + (2 * n - pos_count + neg_count) * delta
  c_coef <- -neg_count * delta * (1 - delta)
  q <- (sqrt(b_coef^2 - 4 * a * c_coef) - b_coef) / (2 * a)
  (pos_count - neg_count - n * delta)^2 / (n * (2 * q + delta * (1 - delta)))
}

# Near-null paired table: diseased has b = 1, c = 0 (sens.diff = +0.05),
# non-diseased has b = 1, c = 0 (spec.diff = -0.05).
tab <- read.tab.paired(17, 1, 0, 2,
                       2, 1, 0, 17)
out <- sesp.diff.ci(tab, ci.method = "tango")

sens_ci <- out$sensitivity[c("diff.lcl", "diff.ucl")]
spec_ci <- out$specificity[c("diff.lcl", "diff.ucl")]

stopifnot(abs(out$sensitivity["diff"] - 0.05) < 1e-12)
stopifnot(abs(out$specificity["diff"] + 0.05) < 1e-12)
stopifnot(sens_ci[1] <= out$sensitivity["diff"], out$sensitivity["diff"] <= sens_ci[2])
stopifnot(spec_ci[1] <= out$specificity["diff"], out$specificity["diff"] <= spec_ci[2])

# Because sens.diff = +0.05 and spec.diff = -0.05 have equal discordant totals (1, 0) and n = 20,
# their Tango score intervals must be mirror images about zero, not identical.
stopifnot(max(abs(sens_ci - sort(-spec_ci))) < 1e-5)
stopifnot(sens_ci[1] + sens_ci[2] > 0)
stopifnot(spec_ci[1] + spec_ci[2] < 0)

# Both endpoints must satisfy Tango's score equation at alpha = 0.05.
z2_target <- qnorm(1 - 0.05 / 2)^2
stopifnot(abs(tango_score_z2(1, 0, 20, sens_ci[1]) - z2_target) < 1e-4)
stopifnot(abs(tango_score_z2(1, 0, 20, sens_ci[2]) - z2_target) < 1e-4)
stopifnot(abs(tango_score_z2(0, 1, 20, spec_ci[1]) - z2_target) < 1e-4)
stopifnot(abs(tango_score_z2(0, 1, 20, spec_ci[2]) - z2_target) < 1e-4)

# Reversed discordant counts (sens.diff = -0.05, spec.diff = +0.05) with non-default alpha.
tab_rev <- read.tab.paired(17, 0, 1, 2,
                           2, 0, 1, 17)
out_rev <- sesp.diff.ci(tab_rev, ci.method = "tango", alpha = 0.10)
stopifnot(max(abs(out_rev$sensitivity[c("diff.lcl", "diff.ucl")] -
                    sort(-out_rev$specificity[c("diff.lcl", "diff.ucl")]))) < 1e-5)
stopifnot(out_rev$sensitivity["diff.lcl"] + out_rev$sensitivity["diff.ucl"] < 0)
stopifnot(out_rev$specificity["diff.lcl"] + out_rev$specificity["diff.ucl"] > 0)

# Larger difference example from documentation remains consistent.
t1 <- read.tab.paired(18, 14, 0, 18,
                      18, 12, 2, 18)
out_t1 <- sesp.diff.ci(t1, ci.method = "tango")
stopifnot(out_t1$sensitivity["diff.lcl"] <= out_t1$sensitivity["diff"])
stopifnot(out_t1$sensitivity["diff"] <= out_t1$sensitivity["diff.ucl"])
stopifnot(out_t1$specificity["diff.lcl"] <= out_t1$specificity["diff"])
stopifnot(out_t1$specificity["diff"] <= out_t1$specificity["diff.ucl"])
stopifnot(abs(tango_score_z2(14, 0, 50, out_t1$sensitivity["diff.lcl"]) - z2_target) < 1e-4)
stopifnot(abs(tango_score_z2(14, 0, 50, out_t1$sensitivity["diff.ucl"]) - z2_target) < 1e-4)

# Agresti-Min intervals must match PropCIs::diffpropci.mp().
ci_names <- c("diff.lcl", "diff.ucl")
out_am <- sesp.diff.ci(t1, ci.method = "agresti-min")
ref_sens <- PropCIs::diffpropci.mp(0, 14, 50, 0.95)$conf.int
ref_spec <- PropCIs::diffpropci.mp(12, 2, 50, 0.95)$conf.int
stopifnot(max(abs(out_am$sensitivity[ci_names] - ref_sens)) < 1e-12)
stopifnot(max(abs(out_am$specificity[ci_names] - ref_spec)) < 1e-12)

# Bonett-Price limits from the example in the manual of statpsych::ci.prop.ps().
t2 <- read.tab.paired(6, 26, 4, 12,
                      6, 4, 26, 12)
out_bp <- sesp.diff.ci(t2, ci.method = "bonett-price")
ref_bp <- c(0.2548067, 0.6251933)
stopifnot(max(abs(out_bp$sensitivity[ci_names] - ref_bp)) < 1e-7)
stopifnot(max(abs(out_bp$specificity[ci_names] - ref_bp)) < 1e-7)
