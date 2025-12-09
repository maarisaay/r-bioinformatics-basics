# numeric vector - gene expression levels
numeric_vector <- c(10.2, 8.9, 12.5, 9.8, 15.3)
numeric_vector

# mean vector value
mean_value <- mean(numeric_vector)
mean_value

# difference between max and min values
range_difference <- max(numeric_vector) - min(numeric_vector)
range_difference

# number of elements >10 and <=14
count_condition <- sum(numeric_vector > 10 & numeric_vector <= 14)
count_condition

# character vector
text_vector <- c("R", "Bioinformatyka", "DNA")
text_vector

# number of characters in elements
char_counts <- nchar(text_vector)
char_counts

# descending sort
sorted_text_desc <- sort(text_vector, decreasing = TRUE)
sorted_text_desc

# logical vector
logical_vector <- c(TRUE, FALSE, TRUE, FALSE, TRUE)
logical_vector

# TRUE value indexes
true_indices <- which(logical_vector)
true_indices
# which() returns the indexes of elements that meet the condition

# negation of a logical vector
negated_logical <- !logical_vector
negated_logical

# numeric_vector elements > 10
filtered_numeric <- numeric_vector[numeric_vector > 10]
filtered_numeric

# 3 genes × 4 samples -> 12 values
# runif(12, 1, 10) - random numbers in the range 1–10

# macierz ekspresja 
set.seed(123) # for repeatability of results

Ekspresja <- matrix(
  runif(12, 1, 10),   # 12 random values
  nrow = 3,           # genes
  ncol = 4,           # samples
  byrow = TRUE        # filling with lines
)

Ekspresja

# row and column names
rownames(Ekspresja) <- c("Gen1", "Gen2", "Gen3")
colnames(Ekspresja) <- c("Próbka1", "Próbka2", "Próbka3", "Próbka4")

Ekspresja

# row average (genes)
srednia_geny <- rowMeans(Ekspresja)
srednia_geny

# average across columns (samples)
srednia_probki <- colMeans(Ekspresja)
srednia_probki

# matrix tansposition
EkspresjaT <- t(Ekspresja)
EkspresjaT

# data for Próbka1 i Próbka3
Ekspresja[, c("Próbka1", "Próbka3")]

# new matrix with only Próbka1 and Próbka3
Ekspresja_1_3 <- Ekspresja[, c("Próbka1", "Próbka3")]
Ekspresja_1_3
