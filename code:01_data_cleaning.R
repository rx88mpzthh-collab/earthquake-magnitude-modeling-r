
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

> library(tidyverse)
── Attaching core tidyverse packages ─────────────────────── tidyverse 2.0.0 ──
✔ dplyr     1.1.4     ✔ readr     2.1.6
✔ forcats   1.0.1     ✔ stringr   1.6.0
✔ ggplot2   4.0.1     ✔ tibble    3.3.0
✔ lubridate 1.9.4     ✔ tidyr     1.3.1
✔ purrr     1.2.0     
── Conflicts ───────────────────────────────────────── tidyverse_conflicts() ──
✖ dplyr::filter() masks stats::filter()
✖ dplyr::lag()    masks stats::lag()
ℹ Use the conflicted package (<http://conflicted.r-lib.org/>) to force all conflicts to become errors
> library(stringr)
> library(lubridate)
> path <- "20250101-20250131_GSE2.txt"
> lines <- readr::read_lines(path)
Error: '20250101-20250131_GSE2.txt' does not exist in current working directory ('/Users/elif').
> path <- "/Users/elif/Desktop/yeni proje/20250101-20250131_GSE2.txt"
> lines <- readr::read_lines(path)
                                                                                                             
> event_start <- which(str_starts(lines))
> 
> event_start <- which(str_starts(lines,"EVENT "))
> blocks <- purrr::map2(
+ event_start,
+ c(event_start[-1] -1, length(lines)),
+  ~ lines [.x:.y]
+ )
> parse_one_event <- function(block) <- {
Error: unexpected assignment in "parse_one_event <- function(block) <-"
> parse_one_event <- function(block) {
+ ev_id <- str_match(block[1],"^EVENT\\s+(\\d+)")[,2]
+ i_sum <- which(str_detect(block, "^\\d{4}/\\d{2}/\\d{2}\\s+\\d{2}:\\d{2}:\\d{2}"))[1]
+   sum_line <- block[i_sum]
+ 
+   # Extract: date, time, lat, lon, depth, mag type, mag1 (value)
+   m <- str_match(
+     sum_line,
+     "^(\\d{4}/\\d{2}/\\d{2})\\s+(\\d{2}:\\d{2}:\\d{2}\\.\\d)\\s+([\\d\\.]+)\\s+([\\d\\.]+)\\s+([\\d\\.]+).+\\s([A-Za-z]{1,3})\\s+([\\d\\.]+)"
+   )
+ 
+   date_str <- m[,2]
+   time_str <- m[,3]
+   lat      <- as.numeric(m[,4])
+   lon      <- as.numeric(m[,5])
+   depth    <- as.numeric(m[,6])
+   mag_type <- m[,7]
+   mag1     <- as.numeric(m[,8])
+ 
+   # Build datetime (Europe/Istanbul)
+   datetime <- ymd_hms(
+     paste(date_str, str_replace(time_str, "\\.(\\d)$", ".\\1")),
+     tz = "Europe/Istanbul"
+   )
+ 
+   # Location line:
+   # - either single word like "AKDENIZ"
+   # - or any line containing "(PROVINCE)"
+   loc_candidates <- block[
+     str_detect(block, "^[A-ZÇĞİÖŞÜ]{3,}$") |
+       str_detect(block, "\\([A-ZÇĞİÖŞÜ]+\\)")
+   ]
+   location <- if (length(loc_candidates) > 0) loc_candidates[1] else NA_character_
+ 
+   # Province from parentheses
+   province <- str_match(location, "\\(([^\\)]+)\\)")[,2]
+   province <- ifelse(is.na(province), NA_character_, str_to_upper(province))
+ 
+   tibble(
+     event_id = ev_id,
+     datetime = datetime,
+     latitude = lat,
+     longitude = lon,
+     depth_km = depth,
+     mag_type = mag_type,
+     mag1 = mag1,
+     location_raw = location,
+     province = province
+   )
+ }
> 
> # 4) Parse all events --------------------------------------------------------
> events <- purrr::map_dfr(blocks, parse_one_event)
> 
> # 5) Mediterranean filter (Akdeniz) -----------------------------------------
> # A) Events whose location line is literally "AKDENIZ"
> akdeniz_A <- events %>%
+   filter(location_raw == "AKDENIZ")
> 
> # B) Events whose province is in Mediterranean Region provinces
> akdeniz_iller <- c("ANTALYA","MERSIN","ADANA","HATAY","ISPARTA","BURDUR","KAHRAMANMARAS","OSMANIYE")
> akdeniz_B <- events %>%
+   filter(province %in% akdeniz_iller)
> 
> # Combined (deduplicated)
> akdeniz <- bind_rows(akdeniz_A, akdeniz_B) %>%
+   distinct(event_id, .keep_all = TRUE) %>%
+   arrange(datetime)
> 
> # 6) Save + quick checks -----------------------------------------------------
> readr::write_csv(akdeniz, "akdeniz_events.csv")
                                                                        
> 
> cat("Total events parsed:", nrow(events), "\n")
Total events parsed: 2754 
> cat("Mediterranean (Akdeniz) events:", nrow(akdeniz), "\n")
Mediterranean (Akdeniz) events: 581 
> 
> # Optional quick plots
> ggplot(akdeniz, aes(mag1)) + geom_histogram(bins = 25) + labs(title = "Akdeniz - Magnitude (Mag1)")
> ggplot(akdeniz, aes(depth_km)) + geom_histogram(bins = 25) + labs(title = "Akdeniz - Depth (km)"))
Error: unexpected ')' in "ggplot(akdeniz, aes(depth_km)) + geom_histogram(bins = 25) + labs(title = "Akdeniz - Depth (km)"))"
> # ============================================================
> # 2025_01 GSE2 TXT -> Parse -> Mediterranean (Akdeniz) Filter
> # Output: akdeniz_events.csv
> # ============================================================
> 
> library(tidyverse)
> library(stringr)
> library(lubridate)
> 
> path <- "/Users/elif/Desktop/yeni proje/20250101-20250131_GSE2.txt"
> 
> # 1) Read file lines ---------------------------------------------------------
> lines <- readr::read_lines(path)
                                                                                                             
> 
> # 2) Split into EVENT blocks -------------------------------------------------
> event_start <- which(str_starts(lines, "EVENT "))
> blocks <- purrr::map2(
+   event_start,
+   c(event_start[-1] - 1, length(lines)),
+   ~ lines[.x:.y]
+ )
> 
> # 3) Parse one EVENT block ---------------------------------------------------
> parse_one_event <- function(block) {
+   # EVENT id
+   ev_id <- str_match(block[1], "^EVENT\\s+(\\d+)")[,2]
+ 
+   # Summary line: first line starting with date+time
+   i_sum <- which(str_detect(block, "^\\d{4}/\\d{2}/\\d{2}\\s+\\d{2}:\\d{2}:\\d{2}"))[1]
+   sum_line <- block[i_sum]
+ 
+   # Extract: date, time, lat, lon, depth, mag type, mag1 (value)
+   m <- str_match(
+     sum_line,
+     "^(\\d{4}/\\d{2}/\\d{2})\\s+(\\d{2}:\\d{2}:\\d{2}\\.\\d)\\s+([\\d\\.]+)\\s+([\\d\\.]+)\\s+([\\d\\.]+).+\\s([A-Za-z]{1,3})\\s+([\\d\\.]+)"
+   )
+ 
+   date_str <- m[,2]
+   time_str <- m[,3]
+   lat      <- as.numeric(m[,4])
+   lon      <- as.numeric(m[,5])
+   depth    <- as.numeric(m[,6])
+   mag_type <- m[,7]
+   mag1     <- as.numeric(m[,8])
+ 
+   # Build datetime (Europe/Istanbul)
+   datetime <- ymd_hms(
+     paste(date_str, str_replace(time_str, "\\.(\\d)$", ".\\1")),
+     tz = "Europe/Istanbul"
+   )
+ 
+   # Location line:
+   # - either single word like "AKDENIZ"
+   # - or any line containing "(PROVINCE)"
+   loc_candidates <- block[
+     str_detect(block, "^[A-ZÇĞİÖŞÜ]{3,}$") |
+       str_detect(block, "\\([A-ZÇĞİÖŞÜ]+\\)")
+   ]
+   location <- if (length(loc_candidates) > 0) loc_candidates[1] else NA_character_
+ 
+   # Province from parentheses
+   province <- str_match(location, "\\(([^\\)]+)\\)")[,2]
+   province <- ifelse(is.na(province), NA_character_, str_to_upper(province))
+ 
+   tibble(
+     event_id = ev_id,
+     datetime = datetime,
+     latitude = lat,
+     longitude = lon,
+     depth_km = depth,
+     mag_type = mag_type,
+     mag1 = mag1,
+     location_raw = location,
+     province = province
+   )
+ }
> 
> # 4) Parse all events --------------------------------------------------------
> events <- purrr::map_dfr(blocks, parse_one_event)
> 
> # 5) Mediterranean filter (Akdeniz) -----------------------------------------
> # A) Events whose location line is literally "AKDENIZ"
> akdeniz_A <- events %>%
+   filter(location_raw == "AKDENIZ")
> 
> # B) Events whose province is in Mediterranean Region provinces
> akdeniz_iller <- c("ANTALYA","MERSIN","ADANA","HATAY","ISPARTA","BURDUR","KAHRAMANMARAS","OSMANIYE")
> akdeniz_B <- events %>%
+   filter(province %in% akdeniz_iller)
> 
> # Combined (deduplicated)
> akdeniz <- bind_rows(akdeniz_A, akdeniz_B) %>%
+   distinct(event_id, .keep_all = TRUE) %>%
+   arrange(datetime)
> 
> # 6) Save + quick checks -----------------------------------------------------
> readr::write_csv(akdeniz, "akdeniz_events.csv")
                                                                        
> 
> cat("Total events parsed:", nrow(events), "\n")
Total events parsed: 2754 
> cat("Mediterranean (Akdeniz) events:", nrow(akdeniz), "\n")
Mediterranean (Akdeniz) events: 581 
> 
> # Optional quick plots
> ggplot(akdeniz, aes(mag1)) + geom_histogram(bins = 25) + labs(title = "Akdeniz - Magnitude (Mag1)")
> ggplot(akdeniz, aes(depth_km)) + geom_histogram(bins = 25) + labs(title = "Akdeniz - Depth (km)")
> 
> 