set.seed(123)
Ekspresja <- matrix(
  runif(12, 1, 10),
  nrow = 3,
  ncol = 4,
  byrow = TRUE
)
rownames(Ekspresja) <- c("Gen1", "Gen2", "Gen3")
colnames(Ekspresja) <- c("Próbka1", "Próbka2", "Próbka3", "Próbka4")

# average of each row
# MARGIN = 1 - row operations
avg_rows <- apply(Ekspresja, 1, mean)
avg_rows

# average of each column
# MARGIN = 2 - column operations
avg_col <- apply(Ekspresja, 2, mean)
avg_col

# max in each row
max_row <- apply(Ekspresja, 1, max)
max_row

vec_list <- list(
  vec1 = c(1, 2, 3, 4, 5),
  vec2 = c(10, 20, 30),
  vec3 = c(100, 200, 300, 400)
)

# length of each vector
len_lapply <- lapply(vec_list, length)
len_lapply

# average of each vector
avg_sapply <- sapply(vec_list, mean)
avg_sapply
# sapply simplifies the result to a numeric vector if possible


experimental_groups <- factor(c(
  "Control", "Treated", "Control",
  "Treated", "Control", "Treated"
))

expression_values <- c(5.2, 8.9, 4.8, 9.2, 5.5, 8.7)

# average expression in each group
avg_group_tapply <- tapply(
  expression_values,
  experimental_groups,
  mean
)
avg_group_tapply


