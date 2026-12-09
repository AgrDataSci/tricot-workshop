# Which traits drive overall preference? Two tricot-data examples for session 17.
#
#   1. Common beans in Tanzania, from the open tricot-data release.
#   2. Sorghum in Kenya and Tanzania, pooled across trials. These trials are in
#      the v2.0.0 release set. Until that release is out, pass a clone of the
#      private tricot-data-raw as the third argument.
#
# Both run the which-traits-drive-preference workflow of
# tricot-analysis-workflows. Kendall tau between each trait and overall
# performance on its own, then partial correlations with the other traits and
# backward selection until every 95% interval excludes zero.
#
# Run from the repository root:
#   Rscript script/trait-drivers.R ../tricot-data ../tricot-analysis-workflows [../tricot-data-raw]
#
# Data: tricot-data, CC0 1.0, https://doi.org/10.5281/zenodo.17112491
# Method: https://github.com/AgrDataSci/tricot-analysis-workflows/tree/main/use-cases/which-traits-drive-preference

library("jsonlite")
library("PlackettLuce")
library("ggplot2")

args = commandArgs(trailingOnly = TRUE)
td = if (length(args) > 0) args[1] else "../tricot-data"
taw = if (length(args) > 1) args[2] else "../tricot-analysis-workflows"
td_sorghum = if (length(args) > 2) args[3] else td

source(file.path(taw, "use-cases/which-traits-drive-preference/script/helper/functions.R"))

out_dir = "assets/img/figures/17"
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

# Read the rankings of the farmer-managed on-farm trials of one crop that
# ranked overall performance. Each trait keeps its last collection moment, so
# overall performance is the end-of-season ranking, as the workflow asks for
# the reference. Legacy files record no moment day and hold one moment
read_rankings = function(root, crop, iso3) {

  idx = read.csv(file.path(root, "datasets.csv"))
  tr = idx[idx$crop_name == crop & idx$country_iso3 %in% iso3 &
             idx$type == "on-farm" & grepl("tricot", idx$management) &
             grepl("overall_performance", idx$ranked_traits), ]

  pd = do.call("rbind", lapply(seq_len(nrow(tr)), function(i) {
    d = fromJSON(file.path(root, tr$path[i]))
    p = d$plot_data
    p = p[p$value_type == "rank", c("site_id", "genotype_name", "moment_days",
                                    "trait", "trait_original", "value")]
    p$trial_id = tr$trial_id[i]
    p
  }))

  pd$moment_days[is.na(pd$moment_days)] = 0

  q = unique(pd[, c("trial_id", "trait", "trait_original", "moment_days")])
  last = do.call("rbind", lapply(split(q, paste(q$trial_id, q$trait)), function(x) {
    x = x[x$moment_days == max(x$moment_days), ]
    x[order(x$trait_original), ][1, ]
  }))
  key = function(d) paste(d$trial_id, d$trait, d$trait_original, d$moment_days)
  pd = pd[key(pd) %in% key(last), ]
  pd$site = paste(pd$trial_id, pd$site_id)
  pd$value = as.numeric(pd$value)
  pd[!is.na(pd$value), ]

}

# One matrix per trait, farms in rows and varieties in columns, rank 1 to 3
# and 0 where a variety was not on that farm. Only farms that ranked every
# trait stay, because partial correlations need every trait on every row
rank_matrices = function(pd, traits) {

  pd = pd[pd$trait %in% traits, ]
  sites = sort(unique(pd$site))
  genos = sort(unique(pd$genotype_name))

  R = lapply(setNames(traits, traits), function(t) {
    m = matrix(0, length(sites), length(genos), dimnames = list(NULL, genos))
    y = pd[pd$trait == t, ]
    m[cbind(match(y$site, sites), match(y$genotype_name, genos))] = y$value
    m
  })

  has = sapply(R, function(m) rowSums(m > 0) >= 2)
  keep = rowSums(has) == length(traits)

  trials = unique(sub(" .*", "", sites[keep]))
  cat("farms", sum(keep), "trials", length(trials), "\n")

  # row-level tau compares the three varieties on each farm, so it does not
  # rely on the comparison network being connected across trials
  check_connectivity(as.rankings(R[[1]][keep, , drop = FALSE]))

  out = lapply(R, function(m) m[keep, , drop = FALSE])
  attr(out, "trials") = trials
  out

}

# Marginal and partial association, with backward selection
drivers = function(R) {

  rk = row_kendall_all(R)

  set.seed(20261204)
  assoc = trait_association(rk, "overall_performance", nboot = 500)
  set.seed(20261204)
  sel = backward_selection(rk, "overall_performance", nboot = 500)

  print(assoc, digits = 2)
  cat("Removed, in order:", paste(sel$removed, collapse = ", "), "\n")
  print(sel$selected, digits = 2)
  print(round(average_tau(rk), 2))

  list(assoc = assoc, sel = sel)

}

# Two panels, on its own and with the others. ColorBrewer Dark2 teal for
# traits kept, grey for traits dropped (colour-blind safe)
plot_drivers = function(res, labels, file, width = 7) {

  assoc = res$assoc
  sel = res$sel
  assoc$kept = assoc$trait %in% sel$selected$trait
  lev = labels[assoc$trait[order(assoc$tau)]]

  marg = data.frame(panel = "On its own", trait = labels[assoc$trait],
                    est = assoc$tau, lo = assoc$tau_lower, hi = assoc$tau_upper,
                    kept = assoc$kept)
  part = data.frame(panel = "With the others", trait = labels[sel$selected$trait],
                    est = sel$selected$partial, lo = sel$selected$partial_lower,
                    hi = sel$selected$partial_upper, kept = TRUE)
  drop = data.frame(panel = "With the others", trait = labels[sel$removed])

  dd = rbind(marg, part)
  dd$trait = factor(dd$trait, levels = lev)
  dd$panel = factor(dd$panel, levels = c("On its own", "With the others"))
  drop$trait = factor(drop$trait, levels = lev)
  drop$panel = factor(drop$panel, levels = levels(dd$panel))

  p = ggplot(dd, aes(x = est, y = trait, colour = kept)) +
    geom_segment(aes(x = lo, xend = hi, yend = trait), linewidth = 1.6, lineend = "round") +
    geom_point(size = 5) +
    geom_text(data = drop, aes(x = 0.02, y = trait, label = "dropped"),
              colour = "#999999", hjust = 0, size = 6.3, inherit.aes = FALSE) +
    facet_wrap(~ panel, scales = "free_x") +
    scale_colour_manual(values = c(`TRUE` = "#1b9e77", `FALSE` = "#999999"), guide = "none") +
    scale_x_continuous(limits = c(0, 0.85), breaks = c(0, 0.4),
                       expand = expansion(add = c(0.01, 0.02))) +
    labs(x = "Association with overall performance", y = NULL) +
    theme_classic(base_size = 20) +
    theme(strip.background = element_blank(),
          strip.text = element_text(size = 22, hjust = 0),
          strip.clip = "off",
          axis.text = element_text(size = 18, colour = "#222222"),
          panel.spacing = grid::unit(1.5, "lines"),
          plot.margin = margin(6, 60, 6, 6))

  ggsave(file, p, width = width, height = 4.8, dpi = 300, bg = "white")

}

# 1. Common beans in Tanzania -----------------------------------------------
# overall plus the six traits ranked together on the most farms
bean_traits = c("overall_performance", "yield_rank", "marketability", "grain_color",
                "maturity", "plant_survival", "germination")

bean = drivers(rank_matrices(read_rankings(td, "commonbean", "TZA"), bean_traits))

plot_drivers(bean,
             c(yield_rank = "Yield", marketability = "Marketability",
               grain_color = "Grain colour", maturity = "Maturity",
               plant_survival = "Plant survival", germination = "Germination"),
             file.path(out_dir, "trait-drivers-tanzania-bean.png"))

# 2. Sorghum in Kenya and Tanzania ------------------------------------------
# overall plus the six traits ranked together on the most farms across the
# sorghum trials. Only trials in Kenya and Tanzania share all six
sorghum_traits = c("overall_performance", "yield_rank", "marketability", "taste",
                   "maturity", "disease_resistance", "pest_resistance")

R = rank_matrices(read_rankings(td_sorghum, "sorghum", c("KEN", "TZA")), sorghum_traits)
sorghum = drivers(R)

idx = read.csv(file.path(td_sorghum, "datasets.csv"))
print(idx[idx$trial_id %in% attr(R, "trials"),
          c("trial_id", "country_iso3", "data_producer", "start_date")])

plot_drivers(sorghum,
             c(yield_rank = "Yield", marketability = "Marketability", taste = "Taste",
               maturity = "Maturity", disease_resistance = "Disease resistance",
               pest_resistance = "Pest resistance"),
             file.path(out_dir, "trait-drivers-sorghum.png"), width = 7.6)
