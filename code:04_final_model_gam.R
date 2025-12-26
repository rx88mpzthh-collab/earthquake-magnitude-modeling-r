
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

[History restored from /Users/elif/.Rapp.history]

> load("/Users/elif/Desktop/final_gam_model.rds")
Error in load("/Users/elif/Desktop/final_gam_model.rds") : 
  bad restore file magic number (file may be corrupted) -- no data loaded
In addition: Warning messages:
1: In readChar(con, 5L, useBytes = TRUE) :
  truncating string with embedded nuls
2: file ‘final_gam_model.rds’ has magic number 'X'
  Use of save versions prior to 2 is deprecated 
> library(tidyverse)
── Attaching core tidyverse packages ────────────────── tidyverse 2.0.0 ──
✔ dplyr     1.1.4     ✔ readr     2.1.6
✔ forcats   1.0.1     ✔ stringr   1.6.0
✔ ggplot2   4.0.1     ✔ tibble    3.3.0
✔ lubridate 1.9.4     ✔ tidyr     1.3.1
✔ purrr     1.2.0     
── Conflicts ──────────────────────────────────── tidyverse_conflicts() ──
✖ dplyr::filter() masks stats::filter()
✖ dplyr::lag()    masks stats::lag()
ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors
> library(mgcv)
Loading required package: nlme

Attaching package: ‘nlme’

The following object is masked from ‘package:dplyr’:

    collapse

This is mgcv 1.9-3. For overview type 'help("mgcv-package")'.
> 
> akdeniz <- readr::read_csv("/Users/elif/Desktop/yeni proje/akdeniz_events.csv", show_col_types = FALSE)
                                                                                                             
> 
> # mag1 ölçek düzeltmesi (max 10’un altına inene kadar /10)
> while (max(akdeniz$mag1, na.rm = TRUE) > 10) {
+   akdeniz <- akdeniz %>% mutate(mag1 = mag1 / 10)
+ }
> 
> df <- akdeniz %>% select(mag1, depth_km, latitude, longitude) %>% drop_na()
> 
> # Final GAM (tüm veride)
> final_gam <- gam(mag1 ~ s(depth_km) + s(latitude) + s(longitude), data = df)
> 
> summary(final_gam)

Family: gaussian 
Link function: identity 

Formula:
mag1 ~ s(depth_km) + s(latitude) + s(longitude)

Parametric coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  1.36053    0.03113    43.7   <2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Approximate significance of smooth terms:
               edf Ref.df     F p-value   
s(depth_km)  1.705  2.111 1.536 0.22272   
s(latitude)  8.295  8.856 3.032 0.00194 **
s(longitude) 3.702  4.590 2.197 0.06386 . 
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

R-sq.(adj) =  0.0441   Deviance explained = 6.66%
GCV = 0.57765  Scale est. = 0.56303   n = 581
> 
> # Smooth etkileri görselleştir
> plot(final_gam, pages = 1)
> 
> # Kaydet
> saveRDS(final_gam, "final_gam_model.rds")
> 
> load("/Users/elif/Desktop/final_gam_model.rds")
Error in load("/Users/elif/Desktop/final_gam_model.rds") : 
  bad restore file magic number (file may be corrupted) -- no data loaded
In addition: Warning messages:
1: In readChar(con, 5L, useBytes = TRUE) :
  truncating string with embedded nuls
2: file ‘final_gam_model.rds’ has magic number 'X'
  Use of save versions prior to 2 is deprecated 
> final_gam <- readRDS("/Users/elif/Desktop/final_gam_model.rds")
> final_gam

Family: gaussian 
Link function: identity 

Formula:
mag1 ~ s(depth_km) + s(latitude) + s(longitude)

Estimated degrees of freedom:
1.7 8.3 3.7  total = 14.7 

GCV score: 0.5776471     
> summary(final_gam)

Family: gaussian 
Link function: identity 

Formula:
mag1 ~ s(depth_km) + s(latitude) + s(longitude)

Parametric coefficients:
            Estimate Std. Error t value Pr(>|t|)    
(Intercept)  1.36053    0.03113    43.7   <2e-16 ***
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

Approximate significance of smooth terms:
               edf Ref.df     F p-value   
s(depth_km)  1.705  2.111 1.536 0.22272   
s(latitude)  8.295  8.856 3.032 0.00194 **
s(longitude) 3.702  4.590 2.197 0.06386 . 
---
Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

R-sq.(adj) =  0.0441   Deviance explained = 6.66%
GCV = 0.57765  Scale est. = 0.56303   n = 581
> plot(final_gam, pages = 1)
> 
> save(final_gam, file = "/Users/elif/Desktop/final_gam_model.RData")
> 
> load("/Users/elif/Desktop/final_gam_model.RData")
> final_gam

Family: gaussian 
Link function: identity 

Formula:
mag1 ~ s(depth_km) + s(latitude) + s(longitude)

Estimated degrees of freedom:
1.7 8.3 3.7  total = 14.7 

GCV score: 0.5776471     
> 
> pdf("/Users/elif/Desktop/gam_smooths.pdf", width = 10, height = 7)
> plot(final_gam, pages = 1, shade = TRUE, seWithMean = TRUE)
> dev.off()
null device 
          1 
> 
> 