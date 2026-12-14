# A tricot trial in a box, with common bean. Sessions 15, 16 and 22 to 24.
#
# Each participant plays a farmer. They receive a package of three bean
# varieties, coded A, B and C, and a card for each data collection moment that
# shows how their three plots did. They record what they see in the ClimMob
# forms of a training project, on their phones, as farmers would. The
# facilitator downloads the data and the room analyses its own trial, knowing
# the truth that the simulation built in.
#
# The simulation has eight varieties and two kinds of farm, irrigated and
# rainfed. Two varieties do best with irrigation and two others under rainfed
# conditions, so a Plackett-Luce tree on the farm type finds two groups. Overall
# preference follows yield most, then disease resistance, then emergence.
# With about 30 participants the tree usually finds the split, and a smaller room
# may not, which is a lesson of its own.
#
# Adapted from an eggplant exercise that Kauê de Sousa built for a tricot
# training in 2023. The crop is simulated, so this version uses common bean,
# and drawings replace the photos of the original.
#
# Run from the repository root.
#
# 1. Design the trial and print the cards, in the language of the session
#    (en, fr, es, pt, sw or nb), for N participants.
#      Rscript script/bean-trial.R design 30 en
#    Writes, in bean-trial/,
#      packages.csv     the package of each participant, to load into ClimMob
#      cards.pdf        one card per participant and data collection moment
#      answer-key.csv   the true ranking on each card, for the facilitator
#      truth.csv        the true worth of each variety by farm type
#
# 2. Collect the answers in ClimMob, or on paper, and save them as a CSV file
#    with one row per package and the columns package, farm (irrigated or
#    rainfed), and the best and worst letter of each trait,
#    emergence_best, emergence_worst, disease_best, disease_worst, yield_best,
#    yield_worst, overall_best, overall_worst. Letters may be A, B, C or 1, 2, 3.
#
# 3. Analyse, and compare with the truth.
#      Rscript script/bean-trial.R analyse bean-trial/answers.csv
#
# To rehearse, write answers from the answer key, with a few recording errors.
#      Rscript script/bean-trial.R simulate
#
# The figures of the slides in sessions 15 and 24 come from
#      Rscript script/bean-trial.R figures
#
# The cards follow a balanced design. Each new package takes a set of three
# varieties not yet dealt that holds the varieties seen least so far. Real tricot
# trials assign packages with ClimMobTools::randomise().

library("PlackettLuce")
library("ggplot2")

out_dir = "bean-trial"
set.seed(as.integer(Sys.getenv("BEAN_SEED", "2023")))  # another seed gives another trial

varieties = paste("Variety", 1:8)
farms = c("irrigated", "rainfed")

# true log-worth of each variety, by trait and farm type
truth_worth = function() {
  emergence = c(0.6, 0.2, 0.0, 0.4, -0.2, 0.1, -0.4, 0.3)
  disease = c(0.1, -0.3, 0.5, 0.0, 0.4, -0.1, 0.3, -0.5)
  yield_irrigated = c(1.0, 0.8, 0.2, 0.0, -0.1, 0.1, -0.8, -0.6)
  yield_rainfed = c(-0.6, -0.4, 0.2, 0.1, 0.0, 0.1, 0.9, 0.7)
  rows = list()
  for (f in farms) {
    y = if (f == "irrigated") yield_irrigated else yield_rainfed
    overall = 1.0 * y + 0.4 * disease + 0.2 * emergence
    rows[[f]] = data.frame(variety = varieties, farm = f, emergence = emergence,
                           disease = disease, yield = y, overall = overall)
  }
  do.call(rbind, rows)
}

traits = c("emergence", "disease", "yield", "overall")

LABELS = list(
  en = c(package = "Package", farm = "Farm", irrigated = "irrigated", rainfed = "rainfed",
         moment1 = "Four weeks after planting", moment2 = "At harvest",
         emergence = "Emergence, seedlings out of 10", disease = "Disease on the leaves",
         yield = "Pods harvested", overall = "The plot as a whole",
         record = "Record what you see in the form, for plots A, B and C"),
  fr = c(package = "Paquet", farm = "Exploitation", irrigated = "irriguée", rainfed = "pluviale",
         moment1 = "Quatre semaines après le semis", moment2 = "À la récolte",
         emergence = "Levée, plantules sur 10", disease = "Maladies sur les feuilles",
         yield = "Gousses récoltées", overall = "La parcelle dans son ensemble",
         record = "Notez ce que vous voyez dans le formulaire, pour les parcelles A, B et C"),
  es = c(package = "Paquete", farm = "Finca", irrigated = "con riego", rainfed = "de secano",
         moment1 = "Cuatro semanas después de la siembra", moment2 = "En la cosecha",
         emergence = "Emergencia, plántulas de 10", disease = "Enfermedades en las hojas",
         yield = "Vainas cosechadas", overall = "La parcela en su conjunto",
         record = "Registre lo que ve en el formulario, para las parcelas A, B y C"),
  pt = c(package = "Pacote", farm = "Propriedade", irrigated = "irrigada", rainfed = "de sequeiro",
         moment1 = "Quatro semanas após o plantio", moment2 = "Na colheita",
         emergence = "Emergência, plântulas de 10", disease = "Doenças nas folhas",
         yield = "Vagens colhidas", overall = "A parcela como um todo",
         record = "Registre o que você vê no formulário, para as parcelas A, B e C"),
  sw = c(package = "Kifurushi", farm = "Shamba", irrigated = "la umwagiliaji", rainfed = "la mvua",
         moment1 = "Wiki nne baada ya kupanda", moment2 = "Wakati wa mavuno",
         emergence = "Kuota, miche kati ya 10", disease = "Magonjwa kwenye majani",
         yield = "Maganda yaliyovunwa", overall = "Kitalu kwa ujumla",
         record = "Andika unachokiona kwenye fomu, kwa vitalu A, B na C"),
  nb = c(package = "Pakke", farm = "Gård", irrigated = "med vanning", rainfed = "uten vanning",
         moment1 = "Fire uker etter planting", moment2 = "Ved innhøsting",
         emergence = "Spiring, frøplanter av 10", disease = "Sykdom på bladene",
         yield = "Belger høstet", overall = "Ruta som helhet",
         record = "Registrer det du ser i skjemaet, for rutene A, B og C")
)

# balanced packages of three varieties
deal_packages = function(n) {
  triads = t(combn(length(varieties), 3))
  used = integer(nrow(triads))
  seen = integer(length(varieties))
  pk = matrix(0L, nrow = n, ncol = 3)
  for (i in seq_len(n)) {
    score = rowSums(matrix(seen[triads], ncol = 3)) + 100 * used
    best = which(score == min(score))
    k = best[sample.int(length(best), 1)]
    pk[i, ] = sample(triads[k, ])
    used[k] = used[k] + 1L
    seen[triads[k, ]] = seen[triads[k, ]] + 1L
  }
  data.frame(package = seq_len(n), farm = rep(farms, length.out = n)[sample(n)],
             option_a = varieties[pk[, 1]], option_b = varieties[pk[, 2]],
             option_c = varieties[pk[, 3]])
}

# the ranking a farmer sees on one plot set, drawn from the Plackett-Luce model
# with Gumbel noise, and the counts drawn on the card in that order
see = function(worth, trait) {
  u = worth + -log(-log(runif(3)))
  r = rank(-u)  # 1 best, 3 worst, per option A, B, C
  level = switch(trait,
    emergence = sort(sample(3:10, 3), decreasing = TRUE),
    disease = sort(sample(1:16, 3)),           # spots on a leaf, fewer is better
    yield = sort(sample(4:16, 3), decreasing = TRUE),
    overall = c(1, 0.78, 0.56))                # plant size
  list(rank = r, value = level[r])
}

design = function(n, lang) {
  dir.create(out_dir, showWarnings = FALSE)
  tw = truth_worth()
  pk = deal_packages(n)
  key = list()
  for (i in seq_len(n)) {
    v = unlist(pk[i, c("option_a", "option_b", "option_c")])
    for (t in traits) {
      w = tw[match(paste(v, pk$farm[i]), paste(tw$variety, tw$farm)), t]
      s = see(w * 2.5, t)
      key[[length(key) + 1]] = data.frame(package = i, farm = pk$farm[i], trait = t,
                                          option = c("A", "B", "C"), variety = v,
                                          rank = s$rank, shown = s$value)
    }
  }
  key = do.call(rbind, key)
  write.csv(pk, file.path(out_dir, "packages.csv"), row.names = FALSE)
  write.csv(key, file.path(out_dir, "answer-key.csv"), row.names = FALSE)
  write.csv(tw, file.path(out_dir, "truth.csv"), row.names = FALSE)
  print_cards(pk, key, LABELS[[lang]], file.path(out_dir, "cards.pdf"))
  cat("Wrote", n, "packages to", out_dir, "\n")
  cat("Packages per variety:", table(factor(unlist(pk[, 3:5]), levels = varieties)), "\n")
}

# drawings ------------------------------------------------------------------
green = "#3f7d3a"; dark = "#34512f"; purple = "#4b2a5e"; brown = "#7a5230"; soil = "#6b4f3a"

ellipse = function(x, y, a, b, angle = 0, ...) {
  t = seq(0, 2 * pi, length.out = 60)
  px = a * cos(t); py = b * sin(t)
  polygon(x + px * cos(angle) - py * sin(angle), y + px * sin(angle) + py * cos(angle), ...)
}

draw_tray = function(x, y, w, h, n) {
  rect(x, y, x + w, y + h, col = "#efe6d8", border = brown, lwd = 2)
  cw = w / 5; ch = h / 2
  cells = sample(10, n)
  for (k in 0:9) {
    cx = x + (k %% 5) * cw; cy = y + (k %/% 5) * ch
    rect(cx + cw * 0.08, cy + ch * 0.08, cx + cw * 0.92, cy + ch * 0.92, col = soil, border = NA)
    if ((k + 1) %in% cells) {
      mx = cx + cw / 2; my = cy + ch / 2
      segments(mx, my - ch * 0.28, mx, my + ch * 0.05, col = "#a6e07a", lwd = 3)
      ellipse(mx - cw * 0.17, my + ch * 0.14, cw * 0.2, ch * 0.12, 0.5, col = "#a6e07a", border = "#e8f7d8")
      ellipse(mx + cw * 0.17, my + ch * 0.14, cw * 0.2, ch * 0.12, -0.5, col = "#a6e07a", border = "#e8f7d8")
    }
  }
}

draw_leaf = function(x, y, w, h, spots) {
  # a trifoliate bean leaf, with angular brown spots of disease
  cx = x + w / 2; cy = y + h * 0.45
  segments(cx, y + h * 0.02, cx, cy, col = dark, lwd = 2)
  leaflets = list(c(0, h * 0.24, 0), c(-w * 0.22, 0, 0.9), c(w * 0.22, 0, -0.9))
  for (l in leaflets) ellipse(cx + l[1], cy + l[2], w * 0.15, h * 0.22, l[3], col = "#8fbf6a", border = dark, lwd = 1.5)
  for (k in seq_len(spots)) {
    l = leaflets[[sample(3, 1)]]
    r = sqrt(runif(1)) * 0.75; a = runif(1, 0, 2 * pi)
    px = r * w * 0.12 * cos(a); py = r * h * 0.18 * sin(a)
    sx = cx + l[1] + px * cos(l[3]) - py * sin(l[3]); sy = cy + l[2] + px * sin(l[3]) + py * cos(l[3])
    d = w * 0.026
    polygon(sx + d * c(-1, 0.6, 1, -0.4), sy + d * c(-0.6, -1, 0.7, 1), col = brown, border = NA)
  }
}

draw_pod = function(x, y, s, angle = 0) {
  # a green bean pod, slightly curved, with the bumps of its seeds
  t = seq(-1, 1, length.out = 30)
  px = s * 0.9 * t; py = s * 0.18 * t^2
  ox = c(px, rev(px)); oy = c(py + s * 0.14, rev(py - s * 0.14))
  polygon(x + ox * cos(angle) - oy * sin(angle), y + ox * sin(angle) + oy * cos(angle),
          col = "#6fa04a", border = "#3f6b2a", lwd = 1)
  for (k in c(-0.55, -0.18, 0.18, 0.55)) {
    bx = s * 0.9 * k; by = s * 0.18 * k^2
    ellipse(x + bx * cos(angle) - by * sin(angle), y + bx * sin(angle) + by * cos(angle),
            s * 0.13, s * 0.09, angle, col = "#8cbf62", border = NA)
  }
}

draw_pods = function(x, y, w, h, n) {
  cols = 3; rows = 6
  s = w / cols * 0.44
  for (k in seq_len(n) - 1) {
    draw_pod(x + (k %% cols + 0.5) * w / cols, y + h - (k %/% cols + 0.6) * h / rows, s)
  }
}

trifoliate = function(x, y, s, angle = 0) {
  for (a in c(0, 2.1, -2.1)) {
    ellipse(x + s * 0.9 * sin(angle + a), y + s * 0.9 * cos(angle + a), s * 0.55, s * 0.85, -(angle + a),
            col = "#5f9e4f", border = "#3f6b2a", lwd = 0.6)
  }
}

draw_plant = function(x, y, w, h, size) {
  # a bush bean plant, smaller and with fewer pods when it did badly
  rect(x - w * 0.2, y, x + w * 1.2, y + h * 0.08, col = soil, border = NA)
  bx = x + w / 2; base = y + h * 0.08
  top = base + h * 0.75 * size
  ends = c(-0.32, 0, 0.32) * w * size
  for (e in ends) segments(bx, base, bx + e, top, col = dark, lwd = 2)
  nl = round(7 * size)
  for (k in seq_len(nl)) {
    e = ends[(k - 1) %% 3 + 1]; f = 0.45 + 0.55 * k / nl
    trifoliate(bx + e * f, base + (top - base) * f, w * 0.075 * size, runif(1, -0.6, 0.6))
  }
  for (k in seq_len(round(6 * size))) {
    e = ends[(k - 1) %% 3 + 1]; f = 0.25 + 0.35 * ((k - 1) %/% 3) / 2
    draw_pod(bx + e * f + w * 0.03, base + (top - base) * f - h * 0.05, w * 0.085, -1.35)
  }
}

draw_card = function(p, key, lab, m) {
  # one page, one package at one data collection moment. Large drawings and type,
  # with a white gap between the three plots, for readers with low vision
  moments = list(c("emergence", "disease"), c("yield", "overall"))
  plot.new(); par(mar = c(0, 0, 0, 0)); plot.window(xlim = c(0, 3), ylim = c(0, 2.2), xaxs = "i", yaxs = "i")
  text(0.04, 2.13, sprintf("%s %02d", lab[["package"]], p$package), adj = 0, cex = 2.2, font = 2, col = dark)
  text(2.96, 2.13, paste0(lab[["farm"]], " ", lab[[p$farm]]), adj = 1, cex = 1.8, font = 2, col = dark)
  text(1.5, 2.13, lab[[paste0("moment", m)]], cex = 1.8, font = 2, col = "#18231a")
  for (r in 1:2) {
    t = moments[[m]][r]
    y0 = 1.07 - (r - 1) * 0.98
    text(0.04, y0 + 0.93, lab[[t]], adj = 0, cex = 1.7, font = 2, col = "#18231a")
    for (j in 1:3) {
      x0 = (j - 1) + 0.04
      v = key$shown[key$package == p$package & key$trait == t & key$option == LETTERS[j]]
      text(x0 + 0.46, y0 + 0.8, LETTERS[j], cex = 2.8, font = 2, col = dark)
      switch(t,
        emergence = draw_tray(x0 + 0.02, y0 + 0.04, 0.88, 0.64, v),
        disease = draw_leaf(x0 + 0.02, y0 + 0.02, 0.88, 0.74, v),
        yield = draw_pods(x0, y0 + 0.0, 0.92, 0.7, v),
        overall = draw_plant(x0 + 0.1, y0 + 0.02, 0.72, 0.72, v))
    }
  }
  text(1.5, 0.035, lab[["record"]], cex = 1.3, col = "#18231a")
}

print_cards = function(pk, key, lab, file) {
  if (capabilities("cairo")) cairo_pdf(file, width = 11.69, height = 8.27, onefile = TRUE)
  else pdf(file, width = 11.69, height = 8.27)
  for (i in seq_len(nrow(pk))) for (m in 1:2) draw_card(pk[i, ], key, lab, m)
  invisible(dev.off())
}

# answers and analysis ---------------------------------------------------------
simulate_answers = function(error = 0.05) {
  key = read.csv(file.path(out_dir, "answer-key.csv"))
  pk = read.csv(file.path(out_dir, "packages.csv"))
  ans = data.frame(package = pk$package, farm = pk$farm)
  for (t in traits) {
    k = key[key$trait == t, ]
    best = k$option[k$rank == 1][order(k$package[k$rank == 1])]
    worst = k$option[k$rank == 3][order(k$package[k$rank == 3])]
    flip = runif(length(best)) < error  # a recording error swaps best and worst
    ans[[paste0(t, "_best")]] = ifelse(flip, worst, best)
    ans[[paste0(t, "_worst")]] = ifelse(flip, best, worst)
  }
  write.csv(ans, file.path(out_dir, "answers.csv"), row.names = FALSE)
  cat("Simulated answers in", file.path(out_dir, "answers.csv"), "\n")
}

as_letter = function(x) {
  x = toupper(trimws(as.character(x)))
  x[x %in% c("1", "2", "3")] = LETTERS[as.integer(x[x %in% c("1", "2", "3")])]
  x
}

rank_trait = function(ans, pk, t) {
  b = as_letter(ans[[paste0(t, "_best")]]); w = as_letter(ans[[paste0(t, "_worst")]])
  ok = b %in% LETTERS[1:3] & w %in% LETTERS[1:3] & b != w
  R = matrix(0, nrow = nrow(ans), ncol = length(varieties), dimnames = list(NULL, varieties))
  for (i in which(ok)) {
    v = unlist(pk[pk$package == ans$package[i], c("option_a", "option_b", "option_c")])
    names(v) = LETTERS[1:3]
    R[i, v[b[i]]] = 1; R[i, v[w[i]]] = 3
    R[i, v[setdiff(LETTERS[1:3], c(b[i], w[i]))]] = 2
  }
  list(R = as.rankings(R[ok, , drop = FALSE]), ok = ok)
}

analyse = function(file) {
  ans = read.csv(file, colClasses = "character")
  ans$package = as.integer(ans$package)
  pk = read.csv(file.path(dirname(file), "packages.csv"))
  tw = read.csv(file.path(dirname(file), "truth.csv"))
  res = list()
  for (t in traits) {
    rk = rank_trait(ans, pk, t)
    cat("\n", t, ": ", sum(rk$ok), " valid answers\n", sep = "")
    for (f in farms) {
      sub = rk$R[ans$farm[rk$ok] == f]
      if (length(sub) < 5) next
      est = coef(PlackettLuce(sub), ref = NULL)
      tr = tw[tw$farm == f, ]
      tr = tr[[t]][match(names(est), tr$variety)]
      tau = cor(est, tr, method = "kendall")
      cat("  ", f, " farms, Kendall tau with the truth ", round(tau, 2), "\n", sep = "")
      res[[paste(t, f)]] = data.frame(trait = t, farm = f, variety = names(est),
                                      estimate = as.numeric(est - mean(est)),
                                      truth = (tr - mean(tr)) / sd(tr) * sd(est))
    }
  }
  # does the ranking change with the farm type? a Plackett-Luce tree on overall preference
  rk = rank_trait(ans, pk, "overall")
  g = group(rk$R, index = seq_len(length(rk$R)))
  d = data.frame(farm = factor(ans$farm[rk$ok]))
  d$G = g
  tree = pltree(G ~ farm, data = d, minsize = 10, alpha = 0.05)
  split = length(partykit::nodeids(tree, terminal = TRUE)) > 1
  cat("\nPlackett-Luce tree of overall preference on the farm type:",
      if (split) "it splits irrigated from rainfed farms" else "no split, more answers are needed", "\n")
  res = do.call(rbind, res)
  res$trait = factor(res$trait, levels = traits)
  p = ggplot(res, aes(y = variety)) +
    geom_point(aes(x = truth), shape = 21, colour = "#666666", size = 3.2) +
    geom_point(aes(x = estimate, colour = farm), size = 2.6) +
    scale_colour_manual(values = c(irrigated = "#1b9e77", rainfed = "#7570b3"), guide = "none") +
    facet_grid(farm ~ trait) +
    labs(x = "Log-worth from the answers (filled) and the true worth on the same scale (open)", y = NULL) +
    theme_minimal(base_size = 13) +
    theme(panel.grid.minor = element_blank())
  out = file.path(dirname(file), "bean-trial.png")
  ggsave(out, p, width = 12, height = 6, dpi = 150, bg = "white")
  cat("Plot saved to", out, "\n")
  invisible(split)
}

args = commandArgs(trailingOnly = TRUE)
mode = if (length(args) > 0) args[1] else ""
if (mode == "design") {
  n = if (length(args) > 1) as.integer(args[2]) else 30
  lang = if (length(args) > 2) args[3] else "en"
  if (!lang %in% names(LABELS)) stop("Language must be one of ", paste(names(LABELS), collapse = ", "))
  design(n, lang)
} else if (mode == "figures") {
  # the figures of sessions 15 and 24, from the default seed: the harvest card of
  # package 1 in every language, and the analysis of simulated answers
  repo = getwd()
  tmp = file.path(tempdir(), "bean"); dir.create(tmp, showWarnings = FALSE); setwd(tmp)
  design(30, "en"); simulate_answers(); analyse(file.path(out_dir, "answers.csv"))
  pk = read.csv(file.path(out_dir, "packages.csv")); key = read.csv(file.path(out_dir, "answer-key.csv"))
  dir.create(file.path(repo, "assets/img/figures/15"), showWarnings = FALSE)
  dir.create(file.path(repo, "assets/img/figures/24"), showWarnings = FALSE)
  for (lang in names(LABELS)) {
    name = if (lang == "en") "bean-card.svg" else paste0("bean-card.", lang, ".svg")
    set.seed(1)  # the same drawing in every language
    svg(file.path(repo, "assets/img/figures/15", name), width = 11.69, height = 8.27)
    draw_card(pk[1, ], key, LABELS[[lang]], 2)
    invisible(dev.off())
  }
  file.copy(file.path(out_dir, "bean-trial.png"), file.path(repo, "assets/img/figures/24/bean-trial.png"), overwrite = TRUE)
  cat("Figures written to assets/img/figures/15 and assets/img/figures/24\n")
} else if (mode == "simulate") {
  simulate_answers()
} else if (mode == "analyse") {
  if (length(args) < 2) stop("Usage: Rscript script/bean-trial.R analyse bean-trial/answers.csv")
  analyse(args[2])
} else {
  stop("Usage: Rscript script/bean-trial.R design|simulate|analyse|figures ... (see the top of this file)")
}
