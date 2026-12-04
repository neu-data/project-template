# Chisqor ggplot2 theme and colour scales
# Palette sampled from the Chisqor logo — see https://github.com/neu-data/.github/blob/main/BRAND.md

chisqor_cols <- c(
  teal       = "#055F56",
  blue       = "#0B376C",
  navy       = "#04242F",
  teal_light = "#5FA39B",
  blue_light = "#6C8DB8",
  grey       = "#8A99A3"
)

theme_chisqor <- function(base_size = 11, base_family = "") {
  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      plot.title       = ggplot2::element_text(face = "bold", colour = chisqor_cols[["navy"]]),
      plot.subtitle    = ggplot2::element_text(colour = chisqor_cols[["teal"]]),
      plot.caption     = ggplot2::element_text(colour = chisqor_cols[["grey"]], hjust = 0),
      axis.title       = ggplot2::element_text(colour = chisqor_cols[["navy"]]),
      panel.grid.minor = ggplot2::element_blank(),
      strip.text       = ggplot2::element_text(face = "bold", colour = chisqor_cols[["navy"]]),
      legend.position  = "bottom"
    )
}

scale_colour_chisqor <- function(...) ggplot2::scale_colour_manual(values = unname(chisqor_cols), ...)
scale_fill_chisqor   <- function(...) ggplot2::scale_fill_manual(values = unname(chisqor_cols), ...)
