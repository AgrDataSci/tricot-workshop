# A tricot trial with six jars of chocolates, session 03.
#
# Six jars, numbered 1 to 6, hold different numbers of chocolates, for example
# 30, 45, 60, 75, 90 and 120, not in the order of the jar numbers. Each
# participant gets a card with three jars, coded A, B and C, as a farmer gets
# three varieties. They look only at their three jars and circle the one with
# the most chocolates and the one with the fewest. Nobody sees all six. The
# Plackett-Luce model combines the cards into one ranking of the six jars,
# which you then check by opening the jars.
#
# Run from the repository root.
#
# 1. Print the cards, one per participant, in the language of the session
#    (en, fr, es, pt, sw or nb). Writes jar-tricot-cards.csv and jar-tricot-cards.pdf.
#      Rscript script/jar-tricot.R cards 30 en
#
# 2. Collect the cards and add two columns to jar-tricot-cards.csv, most and
#    fewest, with the letter circled on each card (A, B or C). Leave a card
#    out if it is blank or the same letter is circled twice.
#
# 3. Rank the jars. Without the counts, the script shows the crowd's ranking.
#    With the counts of jars 1 to 6, it also shows how close the crowd came.
#      Rscript script/jar-tricot.R analyse jar-tricot-cards.csv
#      Rscript script/jar-tricot.R analyse jar-tricot-cards.csv 60,120,30,90,45,75
#
# To rehearse, simulate filled cards from the counts and analyse them.
#      Rscript script/jar-tricot.R demo 30 60,120,30,90,45,75
#
# The cards follow a balanced design. Each new card takes a set of three jars
# not yet dealt that holds the jars seen least so far, so every jar is on about
# the same number of cards.
# Real tricot trials assign packages with ClimMobTools::randomise().

library("PlackettLuce")
library("ggplot2")

LABELS = list(
  en = c(card = "Card", jar = "Jar", most = "Most chocolates",
         fewest = "Fewest chocolates", circle = "Circle one letter on each line"),
  fr = c(card = "Carte", jar = "Bocal", most = "Le plus de chocolats",
         fewest = "Le moins de chocolats", circle = "Entourez une lettre par ligne"),
  es = c(card = "Tarjeta", jar = "Frasco", most = "Más chocolates",
         fewest = "Menos chocolates", circle = "Encierre una letra en cada línea"),
  pt = c(card = "Cartão", jar = "Pote", most = "Mais chocolates",
         fewest = "Menos chocolates", circle = "Circule uma letra em cada linha"),
  sw = c(card = "Kadi", jar = "Chupa", most = "Chokoleti nyingi zaidi",
         fewest = "Chokoleti chache zaidi", circle = "Zungushia herufi moja kwa kila mstari"),
  nb = c(card = "Kort", jar = "Krukke", most = "Flest sjokolader",
         fewest = "Færrest sjokolader", circle = "Sett ring rundt én bokstav på hver linje")
)

njars = 6

deal_cards = function(n) {
  triads = t(combn(njars, 3))
  used = integer(nrow(triads))
  seen = integer(njars)
  cards = matrix(0L, nrow = n, ncol = 3)
  for (i in seq_len(n)) {
    score = rowSums(matrix(seen[triads], ncol = 3)) + 100 * used
    best = which(score == min(score))
    k = best[sample.int(length(best), 1)]
    cards[i, ] = sample(triads[k, ])
    used[k] = used[k] + 1L
    seen[triads[k, ]] = seen[triads[k, ]] + 1L
  }
  data.frame(card = seq_len(n), A = cards[, 1], B = cards[, 2], C = cards[, 3])
}

print_cards = function(cards, lab, file) {
  if (capabilities("cairo")) cairo_pdf(file, width = 8.27, height = 11.69, onefile = TRUE)
  else pdf(file, width = 8.27, height = 11.69)
  per_page = 6
  for (start in seq(1, nrow(cards), by = per_page)) {
    plot.new()
    par(mar = c(0, 0, 0, 0))
    plot.window(xlim = c(0, 2), ylim = c(0, 3))
    for (k in 0:(per_page - 1)) {
      i = start + k
      if (i > nrow(cards)) break
      x0 = k %% 2
      y0 = 2 - k %/% 2
      rect(x0 + 0.05, y0 + 0.05, x0 + 0.95, y0 + 0.95, border = "#34512f", lwd = 2)
      text(x0 + 0.1, y0 + 0.85, sprintf("%s %02d", lab[["card"]], cards$card[i]),
           adj = 0, cex = 1.4, font = 2, col = "#34512f")
      for (j in 1:3) {
        letter = LETTERS[j]
        text(x0 + 0.15, y0 + 0.75 - j * 0.1, letter, adj = 0, cex = 1.3, font = 2)
        text(x0 + 0.3, y0 + 0.75 - j * 0.1,
             paste(lab[["jar"]], cards[i, letter]), adj = 0, cex = 1.3)
      }
      text(x0 + 0.1, y0 + 0.3, lab[["most"]], adj = 0, cex = 1.1)
      text(x0 + 0.1, y0 + 0.19, lab[["fewest"]], adj = 0, cex = 1.1)
      for (j in 1:3) {
        text(x0 + 0.62 + j * 0.08, y0 + 0.3, LETTERS[j], cex = 1.2, font = 2)
        text(x0 + 0.62 + j * 0.08, y0 + 0.19, LETTERS[j], cex = 1.2, font = 2)
      }
      text(x0 + 0.1, y0 + 0.09, lab[["circle"]], adj = 0, cex = 0.85, col = "#4b5a4e")
    }
  }
  invisible(dev.off())
}

rank_cards = function(cards) {
  ok = cards$most %in% LETTERS[1:3] & cards$fewest %in% LETTERS[1:3] &
    cards$most != cards$fewest
  if (any(!ok)) cat("Left out", sum(!ok), "card(s) with a missing or repeated letter\n")
  cards = cards[ok, ]
  R = matrix(0, nrow = nrow(cards), ncol = njars, dimnames = list(NULL, paste("Jar", 1:njars)))
  for (i in seq_len(nrow(cards))) {
    jars = unlist(cards[i, LETTERS[1:3]])
    middle = setdiff(LETTERS[1:3], c(cards$most[i], cards$fewest[i]))
    R[i, jars[cards$most[i]]] = 1
    R[i, jars[middle]] = 2
    R[i, jars[cards$fewest[i]]] = 3
  }
  as.rankings(R)
}

analyse = function(cards, counts = NULL, out_dir = ".") {
  mod = PlackettLuce(rank_cards(cards))
  worth = coef(mod, log = FALSE)
  res = data.frame(jar = names(worth), worth = as.numeric(worth))
  res = res[order(-res$worth), ]
  res$crowd_rank = seq_len(nrow(res))
  res$worth = round(res$worth, 3)
  cat("\nThe crowd's ranking, most chocolates first\n")
  if (!is.null(counts)) {
    res$chocolates = counts[as.integer(sub("Jar ", "", res$jar))]
    res$true_rank = rank(-res$chocolates, ties.method = "min")
    print(res, row.names = FALSE)
    tau = cor(res$worth, res$chocolates, method = "kendall")
    cat("\nKendall tau between the crowd's ranking and the true counts:", round(tau, 2), "\n")
    cat("Jars in the right place:", sum(res$crowd_rank == res$true_rank), "of", njars, "\n")
  } else {
    print(res, row.names = FALSE)
  }
  res$jar = factor(res$jar, levels = rev(res$jar))
  p = ggplot(res, aes(x = worth, y = jar)) +
    geom_col(fill = "#1b9e77", width = 0.7) +
    labs(x = "Chance of having the most chocolates", y = NULL) +
    theme_minimal(base_size = 16) +
    theme(panel.grid.minor = element_blank(), panel.grid.major.y = element_blank())
  if (!is.null(counts)) {
    p = p + geom_text(aes(label = paste(chocolates, "chocolates")), hjust = -0.1,
                      colour = "#d95f02", size = 5) +
      scale_x_continuous(expand = expansion(mult = c(0, 0.35)))
  }
  out = file.path(out_dir, "jar-tricot.png")
  ggsave(out, p, width = 10, height = 5.6, dpi = 150, bg = "white")
  cat("Plot saved to", out, "\n")
  invisible(res)
}

simulate = function(cards, counts, noise = 0.25) {
  pick = function(i) {
    jars = unlist(cards[i, LETTERS[1:3]])
    seen = counts[jars] * exp(rnorm(3, 0, noise))
    c(LETTERS[which.max(seen)], LETTERS[which.min(seen)])
  }
  picks = t(sapply(seq_len(nrow(cards)), pick))
  cards$most = picks[, 1]
  cards$fewest = picks[, 2]
  cards
}

parse_counts = function(x) {
  counts = as.numeric(strsplit(x, ",")[[1]])
  if (length(counts) != njars) stop("Give the counts of all ", njars, " jars, for example 30,45,60,75,90,120")
  counts
}

args = commandArgs(trailingOnly = TRUE)
mode = if (length(args) > 0) args[1] else ""

if (mode == "cards") {
  n = if (length(args) > 1) as.integer(args[2]) else 30
  lang = if (length(args) > 2) args[3] else "en"
  if (!lang %in% names(LABELS)) stop("Language must be one of ", paste(names(LABELS), collapse = ", "))
  cards = deal_cards(n)
  write.csv(cards, "jar-tricot-cards.csv", row.names = FALSE)
  print_cards(cards, LABELS[[lang]], "jar-tricot-cards.pdf")
  cat("Wrote", n, "cards to jar-tricot-cards.csv and jar-tricot-cards.pdf\n")
  cat("Cards per jar:", table(unlist(cards[, LETTERS[1:3]])), "\n")
} else if (mode == "analyse") {
  if (length(args) < 2) stop("Usage: Rscript script/jar-tricot.R analyse jar-tricot-cards.csv [counts]")
  cards = read.csv(args[2], colClasses = c(most = "character", fewest = "character"))
  cards$most = toupper(trimws(cards$most))
  cards$fewest = toupper(trimws(cards$fewest))
  counts = if (length(args) > 2) parse_counts(args[3]) else NULL
  analyse(cards, counts, dirname(args[2]))
} else if (mode == "demo") {
  n = if (length(args) > 1) as.integer(args[2]) else 30
  counts = parse_counts(if (length(args) > 2) args[3] else "60,120,30,90,45,75")
  cards = simulate(deal_cards(n), counts)
  write.csv(cards, "jar-tricot-demo.csv", row.names = FALSE)
  cat("Simulated", n, "filled cards in jar-tricot-demo.csv\n")
  analyse(cards, counts)
} else {
  stop("Usage: Rscript script/jar-tricot.R cards|analyse|demo ... (see the top of this file)")
}
