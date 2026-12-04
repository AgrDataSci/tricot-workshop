# Which traits drive overall preference? Two open tricot-data examples.
#
#   1. Common beans in Tanzania. The which-traits-drive-preference workflow of
#      tricot-analysis-workflows, marginal and partial association with
#      overall performance and backward selection.
#   2. Sorghum in Kenya. Marginal association only. Farmers ranked
#      marketability, grain colour and taste almost the same, so the partial
#      correlations are unstable (bootstrap intervals span -1 to 1) and the
#      selection is not reported. The figure shows the echo instead.
#
# Run from the repository root, with local clones of tricot-data and
# tricot-analysis-workflows:
#   Rscript script/trait-drivers.R ../tricot-data ../tricot-analysis-workflows
#
# Data: tricot-data, CC0 1.0, https://doi.org/10.5281/zenodo.17112491
# Method: https://github.com/AgrDataSci/tricot-analysis-workflows/tree/main/use-cases/which-traits-drive-preference

library("jsonlite")
library("PlackettLuce")
library("ggplot2")

args = commandArgs(trailingOnly = TRUE)
td = if (length(args) > 0) args[1] else "../tricot-data"
taw = if (length(args) > 1) args[2] else "../tricot-analysis-workflows"

source(file.path(taw, "use-cases/which-traits-drive-preference/script/helper/functions.R"))

out_dir = "assets/img/figures/17"
dir.create(out_dir, showWarnings = FALSE, recursive = TRUE)

idx = read.csv(file.path(td, "datasets.csv"))

# ColorBrewer Set1
green = "#4DAF4A"
grey = "#999999"
blue = "#377EB8"
orange = "#FF7F00"
purple = "#984EA3"

# Read the rankings of the on-farm trials of one crop and country that ranked
# overall performance. Each trait keeps its last collection moment, so overall
# performance is the end-of-season ranking, as the workflow asks for the
# reference
read_rankings = function(crop, iso3) {

  tr = idx[idx$crop_name == crop & idx$country_iso3 == iso3 &
             idx$type == "on-farm" & grepl("overall_performance", idx$ranked_traits), ]

  pd = do.call("rbind", lapply(seq_len(nrow(tr)), function(i) {
    d = fromJSON(file.path(td, tr$path[i]))
    p = d$plot_data
    p = p[p$value_type == "rank", c("site_id", "genotype_name", "moment_days",
                                    "trait", "trait_original", "value")]
    p$trial_id = tr$trial_id[i]
    p
  }))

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
# trait stay, so all traits are compared on the same farms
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

  cat("farms", sum(keep), "trials", length(unique(sub(" .*", "", sites[keep]))), "\n")

  # row-level tau compares the three varieties on each farm, so it does not
  # rely on the comparison network being connected across trials
  check_connectivity(as.rankings(R[[1]][keep, , drop = FALSE]))

  lapply(R, function(m) m[keep, , drop = FALSE])

}

theme_slide = function() {
  theme_classic(base_size = 20) +
    theme(strip.background = element_blank(),
          strip.text = element_text(size = 22, hjust = 0),
          strip.clip = "off",
          axis.text = element_text(size = 18, colour = "#222222"),
          panel.spacing = grid::unit(1.5, "lines"),
          plot.margin = margin(6, 40, 6, 6))
}

# 1. Common beans in Tanzania -----------------------------------------------
# overall plus the six traits ranked together on the most farms. Partial
# correlations need every trait on every row
bean_traits = c("overall_performance", "yield_rank", "marketability", "grain_color",
                "maturity", "plant_survival", "germination")

R = rank_matrices(read_rankings("commonbean", "TZA"), bean_traits)
rk = row_kendall_all(R)

set.seed(20261204)
assoc = trait_association(rk, "overall_performance", nboot = 500)
set.seed(20261204)
sel = backward_selection(rk, "overall_performance", nboot = 500)

print(assoc, digits = 2)
cat("Removed, in order:", paste(sel$removed, collapse = ", "), "\n")
print(sel$selected, digits = 2)

labels = c(yield_rank = "Yield", marketability = "Marketability",
           grain_color = "Grain colour", maturity = "Maturity",
           plant_survival = "Plant survival", germination = "Germination")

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
            colour = grey, hjust = 0, size = 6.3, inherit.aes = FALSE) +
  facet_wrap(~ panel, scales = "free_x") +
  scale_colour_manual(values = c(`TRUE` = green, `FALSE` = grey), guide = "none") +
  scale_x_continuous(limits = c(0, 0.8), breaks = c(0, 0.4),
                     expand = expansion(add = c(0.01, 0.02))) +
  labs(x = "Association with overall performance", y = NULL) +
  theme_slide()

ggsave(file.path(out_dir, "trait-drivers-tanzania-bean.png"), p,
       width = 7, height = 4.8, dpi = 300, bg = "white")

# 2. Sorghum in Kenya -------------------------------------------------------
# every farm ranked overall and all eleven traits
sorghum_traits = c("overall_performance", "marketability", "taste", "color",
                   "plant_height_rank", "disease_resistance", "striga_resistance",
                   "yield_rank", "bird_damage", "maturity", "pest_resistance", "vigor")

R = rank_matrices(read_rankings("sorghum", "KEN"), sorghum_traits)

# bird damage asks which variety birds damaged most (1 = most damaged).
# Reverse it so that, as for every other trait, rank 1 is the best
m = R$bird_damage
m[m > 0] = 4 - m[m > 0]
R$bird_damage = m

rk = row_kendall_all(R)

set.seed(20261204)
assoc = trait_association(rk, "overall_performance", nboot = 500)
tau = average_tau(rk)

print(assoc[, c("trait", "tau", "tau_lower", "tau_upper")], digits = 2)
print(round(tau, 2))

# traits that farmers rank alike, Kendall tau of 0.75 or more between them
groups = c(marketability = "a", taste = "a", color = "a",
           disease_resistance = "b", striga_resistance = "b",
           pest_resistance = "c", vigor = "c")
for (g in unique(groups)) {
  t = names(groups)[groups == g]
  cat("group", g, "lowest tau within:", round(min(tau[t, t][upper.tri(tau[t, t])]), 2), "\n")
}

labels = c(marketability = "Marketability", taste = "Taste", color = "Grain colour",
           plant_height_rank = "Plant height", disease_resistance = "Disease resistance",
           striga_resistance = "Striga resistance", yield_rank = "Yield",
           bird_damage = "Less bird damage", maturity = "Maturity",
           pest_resistance = "Pest resistance", vigor = "Vigour")

ss = data.frame(trait = labels[assoc$trait], est = assoc$tau,
                lo = assoc$tau_lower, hi = assoc$tau_upper,
                group = ifelse(assoc$trait %in% names(groups), groups[assoc$trait], "none"))
ss$trait = factor(ss$trait, levels = rev(labels[sorghum_traits[-1]]))

# a bracket and a label to the right of each group of traits ranked alike
br = do.call("rbind", lapply(c("a", "b", "c"), function(g) {
  y = as.integer(ss$trait[ss$group == g])
  data.frame(group = g, y0 = min(y) - 0.3, y1 = max(y) + 0.3)
}))
br$label = "ranked alike"

cols = c(a = blue, b = orange, c = purple, none = grey)

p = ggplot(ss, aes(x = est, y = trait, colour = group)) +
  geom_segment(aes(x = lo, xend = hi, yend = trait), linewidth = 1.6, lineend = "round") +
  geom_point(size = 5) +
  geom_segment(data = br, aes(x = 0.98, xend = 0.98, y = y0, yend = y1, colour = group),
               linewidth = 1.2, inherit.aes = FALSE) +
  geom_text(data = br, aes(x = 1.01, y = (y0 + y1) / 2, label = label, colour = group),
            hjust = 0, size = 6.3, inherit.aes = FALSE) +
  scale_colour_manual(values = cols, guide = "none") +
  scale_x_continuous(limits = c(0, 1), breaks = c(0, 0.4, 0.8), oob = scales::oob_keep,
                     expand = expansion(add = c(0.01, 0))) +
  coord_cartesian(clip = "off") +
  labs(x = "Kendall tau with overall performance", y = NULL) +
  theme_slide() +
  theme(plot.margin = margin(6, 150, 6, 6))

ggsave(file.path(out_dir, "trait-drivers-kenya-sorghum.png"), p,
       width = 7, height = 5.2, dpi = 300, bg = "white")
