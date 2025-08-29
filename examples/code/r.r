# comment
library(dplyr)
library(ggplot2)
source("helpers.R")

MAX_COUNT <- 10L
ratio = 3.14e-2
name <- "Ada"
flag <- TRUE
nothing <- NULL
missing <- NA
infinite <- Inf

square <- function(value, power = 2) {
  value ^ power
}

process <- function(items, ...) {
  evens <- items[items %% 2 == 0]
  result <- sapply(evens, function(n) square(n))
  names(result) <- paste0("item_", seq_along(result))
  result
}

numbers <- c(1, 2, 3, 4)
person <- list(name = "Ada", age = 36L, tags = c("a", "b"))
frame <- data.frame(x = 1:5, y = c(2.5, 3.1, 4.7, 5.2, 6.9), z = letters[1:5])
text <- sprintf("Value: %d and %s\n", MAX_COUNT, 'single')
hex <- 0xFF
complex_number <- 2+3i

if (length(numbers) > 3 && !is.null(person$name)) {
  print(person[["name"]])
} else if (is.na(missing) || name == "Bob") {
  message("unknown")
} else {
  stop("bad")
}

for (item in numbers) {
  if (item < 2) next
  if (item > 3) break
}

while (MAX_COUNT > 0) MAX_COUNT <- MAX_COUNT - 5L
repeat { break }

result <- tryCatch({
  warning("careful")
}, warning = function(w) conditionMessage(w),
   error = function(e) NULL,
   finally = cat("done\n"))

frame %>%
  filter(x > 2) %>%
  mutate(w = x * y) %>%
  ggplot(aes(x = x, y = w)) +
  geom_point(color = "#3498db") +
  labs(title = "Plot", x = "X")
