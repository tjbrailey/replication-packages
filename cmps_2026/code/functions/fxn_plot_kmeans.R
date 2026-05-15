
fxn_plot_kmeans <- function(x){
  plot <- factoextra::fviz_cluster(
    object = df_pmc_kmeans[[x]], 
    data = df_pmc_sub,
    geom = "point", 
    ellipse = FALSE, 
    ggtheme = theme_bw(), 
    main = "") +
    labs(x = "Dimension 1", 
         y = "Dimension 2",
         color = "",
         shape = "") +
    theme(legend.position = "bottom",
          aspect.ratio = 1,
          text = element_text(size = 18, family = "LM Roman 10")) +
    scale_fill_grey() +
    scale_color_grey()
  return(plot)}
