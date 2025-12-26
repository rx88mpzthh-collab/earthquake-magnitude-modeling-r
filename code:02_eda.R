
R version 4.5.2 (2025-10-31) -- "[Not] Part in a Rumble"
Copyright (C) 2025 The R Foundation for Statistical Computing
Platform: aarch64-apple-darwin20

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

  Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

[R.app GUI 1.82 (8556) aarch64-apple-darwin20]

[Workspace restored from /Users/elif/.RData]
[History restored from /Users/elif/.Rapp.history]

> install.packages(c("lava", "modeldata"), dependencies = TRUE)
Installing packages into ‘/Users/elif/Library/R/arm64/4.5/library’
(as ‘lib’ is unspecified)
--- Please select a CRAN mirror for use in this session ---
Warning: dependencies ‘Rgraphviz’, ‘graph’ are not available
also installing the dependencies ‘dotCall64’, ‘TH.data’, ‘plyr’, ‘zoo’, ‘rbibutils’, ‘pkgbuild’, ‘diffobj’, ‘lazyeval’, ‘spam’, ‘maps’, ‘abind’, ‘doParallel’, ‘multcomp’, ‘mvtnorm’, ‘reshape2’, ‘sandwich’, ‘RcppArmadillo’, ‘minqa’, ‘nloptr’, ‘reformulas’, ‘Rdpack’, ‘timereg’, ‘pracma’, ‘admisc’, ‘SparseM’, ‘MatrixModels’, ‘htmlwidgets’, ‘quadprog’, ‘brio’, ‘desc’, ‘pkgload’, ‘praise’, ‘waldo’, ‘rex’, ‘ellipse’, ‘fields’, ‘geepack’, ‘igraph’, ‘lavaSearch2’, ‘lme4’, ‘mets’, ‘optimx’, ‘polycor’, ‘quantreg’, ‘rgl’, ‘targeted’, ‘testthat’, ‘visNetwork’, ‘covr’

trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/dotCall64_1.2.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/TH.data_1.1-5.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/plyr_1.8.9.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/zoo_1.8-15.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/rbibutils_2.4.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/pkgbuild_1.4.8.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/diffobj_0.3.6.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/lazyeval_0.2.2.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/spam_2.11-1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/maps_3.4.3.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/abind_1.4-8.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/doParallel_1.0.17.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/multcomp_1.4-29.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/mvtnorm_1.3-3.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/reshape2_1.4.5.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/sandwich_3.1-1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/RcppArmadillo_15.2.3-1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/minqa_1.2.8.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/nloptr_2.2.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/reformulas_0.4.3.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/Rdpack_2.6.4.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/timereg_2.0.7.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/pracma_2.4.6.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/admisc_0.39.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/SparseM_1.84-2.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/MatrixModels_0.5-4.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/htmlwidgets_1.6.4.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/quadprog_1.5-8.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/brio_1.1.5.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/desc_1.4.3.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/pkgload_1.4.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/praise_1.0.0.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/waldo_0.6.2.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/rex_1.2.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/ellipse_0.5.0.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/fields_17.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/geepack_1.3.13.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/igraph_2.2.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/lavaSearch2_2.0.3.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/lme4_1.1-38.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/mets_1.3.8.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/optimx_2025-4.9.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/polycor_0.8-2.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/quantreg_6.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/rgl_1.3.31.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/targeted_0.7.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/testthat_3.3.1.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/visNetwork_2.1.4.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/covr_3.6.5.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/lava_1.8.2.tgz'
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/modeldata_1.5.1.tgz'
Warning in download.packages(pkgs, destdir = tmpd, available = available,  :
  download of package ‘TH.data’ failed
Warning in download.packages(pkgs, destdir = tmpd, available = available,  :
  download of package ‘mets’ failed

The downloaded binary packages are in
	/var/folders/6b/10xqhh152h7b8wk202vsvxz40000gp/T//RtmpPanB1R/downloaded_packages
Warning messages:
1: In download.file(urls, destfiles, "libcurl", mode = "wb", ...) :
  URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/TH.data_1.1-5.tgz': Timeout of 60 seconds was reached
2: In download.file(urls, destfiles, "libcurl", mode = "wb", ...) :
  URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/mets_1.3.8.tgz': Timeout of 60 seconds was reached
3: In download.file(urls, destfiles, "libcurl", mode = "wb", ...) :
  some files were not downloaded
> install.packages("tidymodels", dependencies = TRUE)
Installing package into ‘/Users/elif/Library/R/arm64/4.5/library’
(as ‘lib’ is unspecified)
trying URL 'https://vps.fmvz.usp.br/CRAN/bin/macosx/big-sur-arm64/contrib/4.5/tidymodels_1.4.1.tgz'
Content type 'application/x-gzip' length 85090 bytes (83 KB)
==================================================
downloaded 83 KB


The downloaded binary packages are in
	/var/folders/6b/10xqhh152h7b8wk202vsvxz40000gp/T//RtmpPanB1R/downloaded_packages
> 
> library(tidymodels)
── Attaching packages ──────────────────────────────── tidymodels 1.4.1 ──
✔ broom        1.0.11     ✔ recipes      1.3.1 
✔ dials        1.4.2      ✔ rsample      1.3.1 
✔ dplyr        1.1.4      ✔ tailor       0.1.0 
✔ ggplot2      4.0.1      ✔ tidyr        1.3.1 
✔ infer        1.1.0      ✔ tune         2.0.1 
✔ modeldata    1.5.1      ✔ workflows    1.3.0 
✔ parsnip      1.4.0      ✔ workflowsets 1.1.1 
✔ purrr        1.2.0      ✔ yardstick    1.3.2 
── Conflicts ─────────────────────────────────── tidymodels_conflicts() ──
✖ purrr::discard() masks scales::discard()
✖ dplyr::filter()  masks stats::filter()
✖ dplyr::lag()     masks stats::lag()
✖ recipes::step()  masks stats::step()
• Learn how to get started at https://www.tidymodels.org/start/
> tidymodels_prefer()
> 
> 
> # mag1 scale fix (auto)
> # hedef: mag1 tipik olarak 0-10 arası olmalı
> while (max(akdeniz$mag1, na.rm = TRUE) > 10) {
+   akdeniz <- akdeniz %>% mutate(mag1 = mag1 / 10)
+ }
Error: object 'akdeniz' not found
> 
> akdeniz %>% summarise(
+   min_mag = min(mag1, na.rm = TRUE),
+   mean_mag = mean(mag1, na.rm = TRUE),
+   max_mag = max(mag1, na.rm = TRUE)
+ )
Error: object 'akdeniz' not found
> 
> library(tidyverse)
── Attaching core tidyverse packages ────────────────── tidyverse 2.0.0 ──
✔ forcats   1.0.1     ✔ stringr   1.6.0
✔ lubridate 1.9.4     ✔ tibble    3.3.0
✔ readr     2.1.6     
── Conflicts ──────────────────────────────────── tidyverse_conflicts() ──
✖ readr::col_factor() masks scales::col_factor()
✖ purrr::discard()    masks scales::discard()
✖ dplyr::filter()     masks stats::filter()
✖ stringr::fixed()    masks recipes::fixed()
✖ dplyr::lag()        masks stats::lag()
✖ readr::spec()       masks yardstick::spec()
ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors
> library(glmnet)
Loading required package: Matrix

Attaching package: ‘Matrix’

The following objects are masked from ‘package:tidyr’:

    expand, pack, unpack

Loaded glmnet 4.1-10
> library(mgcv)
Loading required package: nlme

Attaching package: ‘nlme’

The following object is masked from ‘package:dplyr’:

    collapse

This is mgcv 1.9-3. For overview type 'help("mgcv-package")'.
> library(ranger)
ranger 0.17.0 using 2 threads (default). Change with num.threads in ranger() and predict(), options(Ncpus = N), options(ranger.num.threads = N) or environment variable R_RANGER_NUM_THREADS.
> 
> set.seed(42)
> akdeniz <- readr::read_csv("/Users/elif/Desktop/yeni proje/akdeniz_events.csv", show_col_types = FALSE)
                                                                                                             
> 
> # mag1 auto-fix
> while (max(akdeniz$mag1, na.rm = TRUE) > 10) {
+   akdeniz <- akdeniz %>% mutate(mag1 = mag1 / 10)
+ }
> 
> df <- akdeniz %>% select(mag1, depth_km, latitude, longitude) %>% drop_na()
> 
> # 5-fold indices
> k <- 5
> fold_id <- sample(rep(1:k, length.out = nrow(df)))
> 
> rmse <- function(y, yhat) sqrt(mean((y - yhat)^2))
> 
> rmse_lm <- rmse_lasso <- rmse_gam <- rmse_rf <- numeric(k)
> 
> for (f in 1:k) {
+   train <- df[fold_id != f, ]
+   test  <- df[fold_id == f, ]
+ 
+   # 1) Linear
+   m1 <- lm(mag1 ~ depth_km + latitude + longitude, data = train)
+   p1 <- predict(m1, newdata = test)
+   rmse_lm[f] <- rmse(test$mag1, p1)
+ 
+   # 2) LASSO (glmnet) - simple lambda CV inside each fold
+   x_tr <- model.matrix(mag1 ~ depth_km + latitude + longitude, train)[,-1]
+   y_tr <- train$mag1
+   x_te <- model.matrix(mag1 ~ depth_km + latitude + longitude, test)[,-1]
+ 
+   cvfit <- cv.glmnet(x_tr, y_tr, alpha = 1)   # alpha=1 => lasso
+   p2 <- predict(cvfit, newx = x_te, s = "lambda.min")
+   rmse_lasso[f] <- rmse(test$mag1, as.numeric(p2))
+ 
+   # 3) GAM
+   m3 <- mgcv::gam(mag1 ~ s(depth_km) + s(latitude) + s(longitude), data = train)
+   p3 <- predict(m3, newdata = test)
+   rmse_gam[f] <- rmse(test$mag1, p3)
+ 
+   # 4) Random Forest
+   m4 <- ranger::ranger(mag1 ~ depth_km + latitude + longitude, data = train, num.trees = 500)
+   p4 <- predict(m4, data = test)$predictions
+   rmse_rf[f] <- rmse(test$mag1, p4)
+ }
> 
> results <- tibble(
+   model = c("Linear", "LASSO", "GAM", "Random Forest"),
+   rmse_mean = c(mean(rmse_lm), mean(rmse_lasso), mean(rmse_gam), mean(rmse_rf)),
+   rmse_sd   = c(sd(rmse_lm), sd(rmse_lasso), sd(rmse_gam), sd(rmse_rf))
+ ) %>% arrange(rmse_mean)
> 
> print(results)
# A tibble: 4 × 3
  model         rmse_mean rmse_sd
  <chr>             <dbl>   <dbl>
1 GAM               0.761  0.0356
2 Random Forest     0.764  0.0450
3 LASSO             0.768  0.0330
4 Linear            0.770  0.0343
> readr::write_csv(results, "model_rmse_comparison.csv")
                                                                        
> 
> 