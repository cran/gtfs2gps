## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)
has_ggplot <- requireNamespace("ggplot2", quietly = TRUE)

## ----eval = FALSE-------------------------------------------------------------
# install.packages("gtfs2gps")

## ----message = FALSE, warning = FALSE-----------------------------------------
library("gtfs2gps")

# path to gtfs file
gtfs_file <- system.file("extdata/poa.zip", package = "gtfs2gps")

# read gtfs to memory
poa <- gtfs2gps::read_gtfs(gtfs_file)

names(poa)

## ----poa_shapes_sf, message = FALSE, warning = FALSE, eval = has_ggplot-------
library(ggplot2)

# get spatial geometries of GTFS
shapes_sf <- gtfstools::get_shapes_geometry(poa)
stops_sf <- gtfstools::get_stops_geometry(poa)

ggplot() +
  geom_sf(data = shapes_sf) +
  geom_sf(data = stops_sf, color = "red", size = .2)

## ----fix_gtfs, message = FALSE, warning = FALSE-------------------------------
# quick fix
poa_fixed <- gtfstools::fix_gtfs(
  gtfs = poa,
  max_speed = 25,
  min_dwell_time = 30
  )

## ----message = FALSE, warning = FALSE-----------------------------------------
poa_gps <- gtfs2gps(
  gtfs_data = poa_fixed,
  spatial_resolution = 100
  )

## ----message = FALSE----------------------------------------------------------
head(poa_gps)

## ----message = FALSE, eval = has_ggplot---------------------------------------
poa_gps100 <- poa_gps[1:100, ]

# points
points_sf <- gtfs2gps::gps_as_sfpoints(poa_gps100)

ggplot() +
  geom_sf(data = points_sf, aes(color = as.numeric(speed))) +
  scale_color_viridis_c(option = "cividis") +
  labs(color = "Speed (km/h)")

## ----message = FALSE, eval = has_ggplot---------------------------------------
# linestring
linestring_sf <- gtfs2gps::gps_as_sflinestring(poa_gps100)

ggplot() +
  geom_sf(data = linestring_sf, aes(color = as.numeric(speed))) +
  scale_color_viridis_c(option = "cividis") +
  labs(color = "Speed (km/h)")


## ----equation, echo = FALSE, message = FALSE----------------------------------
knitr::include_graphics("../man/figures/equation1.png")

