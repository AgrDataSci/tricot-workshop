# Wisdom of crowds with a jar of chocolates, session 02.
#
# Before the session, fill a clear jar with chocolates and count them. Make a
# Google Form with one short-answer question, how many chocolates are in the
# jar, with response validation set to a number and the results summary off.
# Right after the wisdom of crowds slide, each participant looks at the jar
# and sends one guess, alone and without talking. Before the end of the
# session, download the responses as CSV from the Responses tab, run this
# script and open the jar.
#
# Run from the repository root:
#   Rscript script/jar-wisdom-of-crowds.R responses.csv 87
#
# The first argument is the CSV file, the second the number of chocolates in
# the jar. The script reads the Google Forms download as it is, taking the
# guesses from its last column. Without a connection, collect guesses on slips
# and type them into a CSV file with one column named guess.
#
# The script prints the average and median guess, and how many people the
# average beat. If the average beats most guesses, the room shares the jar.
# It saves the plot as jar-wisdom-of-crowds.png next to the CSV file.

library("ggplot2")

args = commandArgs(trailingOnly = TRUE)
if (length(args) < 2) {
  stop("Usage: Rscript script/jar-wisdom-of-crowds.R guesses.csv NUMBER_IN_JAR")
}

responses = read.csv(args[1], check.names = FALSE)
column = if ("guess" %in% names(responses)) "guess" else names(responses)[ncol(responses)]
answers = trimws(as.character(responses[[column]]))
answers = answers[!is.na(answers) & answers != "" & answers != "NA"]
guesses = suppressWarnings(as.numeric(answers))
if (any(is.na(guesses))) cat("Left out", sum(is.na(guesses)), "answer(s) that are not a number\n")
guesses = guesses[!is.na(guesses)]
truth = as.numeric(args[2])

avg = mean(guesses)
med = median(guesses)
beaten = sum(abs(guesses - truth) > abs(avg - truth))

cat("Guesses:", length(guesses), "\n")
cat("Range of guesses:", min(guesses), "to", max(guesses), "\n")
cat("Average guess:", round(avg), "\n")
cat("Median guess:", round(med), "\n")
cat("Chocolates in the jar:", truth, "\n")
cat("The average beat", beaten, "of", length(guesses), "people\n")
if (beaten > length(guesses) / 2) {
  cat("The crowd wins. Share the jar.\n")
} else {
  cat("The crowd lost this time. Ask why: did people talk, or did one guess pull the average?\n")
}

# Data colours from ColorBrewer Dark2: guesses teal, the jar orange
teal = "#1b9e77"
orange = "#d95f02"
grey = "#666666"

width = max(1, round(diff(range(c(guesses, truth))) / 15))

p = ggplot(data.frame(guess = guesses), aes(x = guess)) +
  geom_histogram(binwidth = width, fill = "#cfe9e0", colour = "white") +
  geom_vline(xintercept = avg, colour = teal, linewidth = 1.2, linetype = "dashed") +
  geom_vline(xintercept = truth, colour = orange, linewidth = 1.2) +
  annotate("label", x = avg, y = Inf, vjust = 1.3, colour = teal,
           label = paste("Average guess", round(avg))) +
  annotate("label", x = truth, y = Inf, vjust = 2.8, colour = orange,
           label = paste("In the jar", truth)) +
  labs(x = "Guessed number of chocolates", y = "People") +
  theme_minimal(base_size = 16) +
  theme(panel.grid.minor = element_blank(),
        axis.title = element_text(colour = grey))

out = file.path(dirname(args[1]), "jar-wisdom-of-crowds.png")
ggsave(out, p, width = 10, height = 5.6, dpi = 150, bg = "white")
cat("Plot saved to", out, "\n")
