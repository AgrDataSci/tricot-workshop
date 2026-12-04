# Which traits drive overall preference? Common bean tricot trials in Tanzania.
#
# Runs the which-traits-drive-preference workflow of tricot-analysis-workflows
# on the open tricot-data trials and draws the figure for session 17.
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

# 1. Trials -----------------------------------------------------------------
# on-farm common bean trials in Tanzania that ranked overall performance
idx = read.csv(file.path(td, "datasets.csv"))
tz = idx[idx$crop_name == "commonbean" & idx$country_iso3 == "TZA" &
           idx$type == "on-farm" & grepl("overall_performance", idx$ranked_traits), ]

pd = do.call("rbind", lapply(seq_len(nrow(tz)), function(i) {
  d = fromJSON(file.path(td, tz$path[i]))
  p = d$plot_data
  p = p[p$value_type == "rank", c("site_id", "genotype_name", "moment_days",
                                  "trait", "trait_original", "value")]
  p$trial_id = tz$trial_id[i]
  p
}))

# 2. One ranking per trait and site -----------------------------------------
# keep each trait's last collection moment, so overall performance is the
# post-harvest ranking, as the workflow asks for the reference
q = unique(pd[, c("trial_id", "trait", "trait_original", "moment_days")])
last = do.call("rbind", lapply(split(q, paste(q$trial_id, q$trait)), function(x) {
  x = x[x$moment_days == max(x$moment_days), ]
  x[order(x$trait_original), ][1, ]
}))
key = function(d) paste(d$trial_id, d$trait, d$trait_original, d$moment_days)
pd = pd[key(pd) %in% key(last), ]
pd$site = paste(pd$trial_id, pd$site_id)
pd$value = as.numeric(pd$value)

# overall plus the six traits ranked together on most sites. Partial
# correlations need every trait on every row, so only complete sites stay
traits = c("overall_performance", "yield_rank", "marketability", "grain_color",
           "maturity", "plant_survival", "germination")
pd = pd[pd$trait %in% traits & !is.na(pd$value), ]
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
R = lapply(R, function(m) m[keep, , drop = FALSE])

cat("sites", sum(keep), "trials", length(unique(sub(" .*", "", sites[keep]))), "\n")

# the network is not connected across trials. Row-level tau compares the
# three varieties on each farm, so it does not rely on connectivity
check_connectivity(as.rankings(R$overall_performance))

# 3. Marginal and partial association ---------------------------------------
rk = row_kendall_all(R)

set.seed(20261204)
assoc = trait_association(rk, "overall_performance", nboot = 500)

set.seed(20261204)
sel = backward_selection(rk, "overall_performance", nboot = 500)

print(assoc, digits = 2)
cat("Removed, in order:", paste(sel$removed, collapse = ", "), "\n")
print(sel$selected, digits = 2)

# 4. Figure -----------------------------------------------------------------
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

# ColorBrewer Set1 green for traits kept, Set1 grey for traits dropped
cols = c(`TRUE` = "#4DAF4A", `FALSE` = "#999999")

p = ggplot(dd, aes(x = est, y = trait, colour = kept)) +
  geom_segment(aes(x = lo, xend = hi, yend = trait), linewidth = 1.6, lineend = "round") +
  geom_point(size = 5) +
  geom_text(data = drop, aes(x = 0.02, y = trait, label = "dropped"),
            colour = "#999999", hjust = 0, size = 6.3, inherit.aes = FALSE) +
  facet_wrap(~ panel, scales = "free_x") +
  scale_colour_manual(values = cols, guide = "none") +
  scale_x_continuous(limits = c(0, 0.8), breaks = c(0, 0.4), expand = expansion(add = c(0.01, 0.02))) +
  labs(x = "Association with overall performance", y = NULL) +
  theme_classic(base_size = 20) +
  theme(strip.background = element_blank(),
        strip.text = element_text(size = 22, hjust = 0),
        axis.text = element_text(size = 18, colour = "#222222"),
        panel.spacing = grid::unit(1.5, "lines"),
        strip.clip = "off",
        plot.margin = margin(6, 40, 6, 6))

dir.create("assets/img/figures/17", showWarnings = FALSE, recursive = TRUE)
ggsave("assets/img/figures/17/trait-drivers-tanzania-bean.png", p,
       width = 7, height = 4.8, dpi = 300, bg = "white")
