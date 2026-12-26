# Changelog

## DTComPair version 1.3 (2026-12-25)

- Fixed the orientation of Tango confidence intervals for differences in
  sensitivity in
  [`sesp.diff.ci()`](https://chstock.github.io/DTComPair/reference/sesp.diff.ci.md).
  The confidence intervals are now consistent with the direction of the
  estimated difference.

- Corrected the calculation of negative predictive values in
  [`pv.prev()`](https://chstock.github.io/DTComPair/reference/pv.prev.md).
  The correction affects the NPV estimate and its confidence limits.

- Corrected the centering of Agresti-Min and Bonett-Price confidence
  intervals in
  [`sesp.diff.ci()`](https://chstock.github.io/DTComPair/reference/sesp.diff.ci.md).
  Confidence limits are now calculated using the adjusted proportions
  required by the respective methods.

- Corrected exact binomial p-values in
  [`sesp.exactbinom()`](https://chstock.github.io/DTComPair/reference/sesp.exactbinom.md).
  The revised calculation avoids p-values exceeding 1 and numerical
  overflow for large discordant counts.

- Fixed [`DLR()`](https://chstock.github.io/DTComPair/reference/DLR.md)
  to use the disease-status variable specified by the `diseasestatus`
  argument rather than assuming that the variable is named `d`.

- Improved input validation in
  [`tab.1test()`](https://chstock.github.io/DTComPair/reference/tab.1test.md)
  and
  [`tab.paired()`](https://chstock.github.io/DTComPair/reference/tab.paired.md).
  Numeric test results must now be coded as 0 or 1; other numeric values
  produce an error instead of being silently converted.

- Corrected an error in
  [`sesp.diff.ci()`](https://chstock.github.io/DTComPair/reference/sesp.diff.ci.md)
  affecting the confidence interval for the difference in sensitivity
  when `ci.method = "tango"`. The confidence interval now follows the
  convention of Test 2 minus Test 1, consistent with the reported point
  estimate.

- Fixed the `method.ci` element returned by
  [`acc.1test()`](https://chstock.github.io/DTComPair/reference/acc.1test.md)
  and
  [`acc.paired()`](https://chstock.github.io/DTComPair/reference/acc.paired.md),
  which held the name of the argument or variable, such as
  `"method.ci"`, instead of the method that was used.

- All updates were proposed by M-Colley - many thanks!

## DTComPair version 1.2.6 (2024-09-24)

CRAN release: 2024-09-24

- The functions
  [`acc.1test()`](https://chstock.github.io/DTComPair/reference/acc.1test.md)
  and
  [`acc.paired()`](https://chstock.github.io/DTComPair/reference/acc.paired.md)
  now allow the user (via the argument `method.ci`) to choose from a
  range of differnt types of confidence intervals.

## DTComPair version 1.2.4 (2024-04-10)

CRAN release: 2024-04-10

- The functions
  [`tab.paired()`](https://chstock.github.io/DTComPair/reference/tab.paired.md)
  and
  [`tab.1test()`](https://chstock.github.io/DTComPair/reference/tab.1test.md)
  now allow for data where all subjects are either diseased or
  nondiseased.
- A link to a package website and a hex sticker have been added.

## DTComPair version 1.2.2 (2023-08-20)

CRAN release: 2023-08-20

- Functions that compare sensitivity/ specificity and predictive values
  now return lists of vectors (instead of lists of lists).
- `Test 1` is consistently used as the reference test.
- In
  [`pv.gs()`](https://chstock.github.io/DTComPair/reference/pv.gs.md)and
  [`pv.wgs()`](https://chstock.github.io/DTComPair/reference/pv.wgs.md),
  it is now `diff.ppv <- ppv.2-ppv.1` (instead of
  `diff.ppv <- abs(ppv.1-ppv.2)`), and accordingly for negative
  predictive values.
- Added a new function
  ([`pv.prev()`](https://chstock.github.io/DTComPair/reference/pv.prev.md))
  to allow computation of positive and negative predictive values for
  different theoretical prevalences.
- Added a new function
  ([`sesp.gen.mcnemar()`](https://chstock.github.io/DTComPair/reference/sesp.gen.mcnemar.md))
  implementing a generalized McNemar’s test for a joint comparison of
  sensitivity and specificity.
- A redundant table in `man/dtcompair-package.rd` was deleted.

## DTComPair version 1.2.0 (2023-04-20)

CRAN release: 2023-04-21

- [`pv.rpv()`](https://chstock.github.io/DTComPair/reference/pv.rpv.md)
  now returns the full variance-covariance matrix (`Sigma`).
- [`ellipse.pv.rpv()`](https://chstock.github.io/DTComPair/reference/ellipse.pv.rpv.md)
  generates the data to plot a joint confidence region for rPPV and rNPV
  (depends on the `ellipse` package) (as in Moskowitz and Pepe, 2006).
- [`sesp.rel()`](https://chstock.github.io/DTComPair/reference/sesp.rel.md)
  calculates relative sensitivity and relative specificity (with Wald
  CIs and p-value).
- [`tpffpf.rel()`](https://chstock.github.io/DTComPair/reference/tpffpf.rel.md)
  calculates relative sensitivity (rTPF) and relative ‘one minus
  specificity’ (rFPF) (with Wald CIs and p-value), but it does not
  calculate their individual components (ie, TPFs and FPFs); this
  function is meant to be used with paired screen-positive designs,
  where only rTPF and rFPF are estimable form the data (see Cheng and
  Macaluso, 1997 or Alonzo, Pepe, Moskowitz, 2002).
- The new features were contributed by A. Discacciati - many thanks!

## DTComPair version 1.1.0 (2023-02-21)

CRAN release: 2023-02-23

- Restored compatibility with CRAN requirements.

## DTComPair version 1.0.3 (2014-02-14)

CRAN release: 2014-02-16

- Corrected an error in `sesp.diff.ci` (detected by F. Gimenez - many
  thanks!).
- Minor documentation update.

## DTComPair version 1.0.2 (2013-11-12)

CRAN release: 2013-11-15

- Corrected an error in function `sesp.exactbinom` (detected by J.
  Swiecicki - many thanks!).
- Minor documentation update.
