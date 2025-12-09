if (!dir.exists("plots")) {
  dir.create("plots")
}

expression_control <- c(5.2, 4.8, 5.5, 4.9, 5.3, 5.1, 4.7, 5.4, 5.0, 4.6)
treated_expression <- c(7.8, 8.2, 7.5, 8.0, 7.9, 8.3, 7.7, 8.1, 7.6, 8.4)

# mean, median, SD for both groups

# control
mean_control   <- mean(expression_control)
median_control <- median(expression_control)
sd_control     <- sd(expression_control)

mean_control
median_control
sd_control

# treated
mean_treated   <- mean(treated_expression)
median_treated <- median(treated_expression)
sd_treated <- sd(treated_expression)

mean_treated
median_treated
sd_treated

# range of values (max - min) for both vectors
range_control  <- max(expression_control) - min(expression_control)
range_treated <- max(treated_expression) - min(treated_expression)

range_control
range_treated

# t-test for independent samples (control vs treated)
test_t <- t.test(expression_control, treated_expression)
test_t

test_t$p.value

# data for ANOVA
group_A <- c(5.1, 5.3, 4.9, 5.2, 5.0)
group_B <- c(6.8, 7.2, 6.9, 7.0, 7.1)
group_C <- c(8.5, 8.8, 8.3, 8.6, 8.7)

anova_data <- data.frame(
  value = c(group_A, group_B, group_C),
  group   = factor(rep(c("A", "B", "C"), each = 5))
)

anova_data

# one-way ANOVA - differences between groups
result_anova <- aov(value ~ group, data = anova_data)
summary(result_anova)
# in ANOVA table we mainly look at Pr(>F) for "group" - this is the p-value

df <- data.frame(
  ID = 1:5,
  Age = c(25, 34, 28, 52, 40),
  Gender = c("Female", "Male", "Female", "Male", "Female"),
  Height = c(165, 180, 170, 175, 168),
  Weight = c(60, 80, 65, 75, 58),
  Health_status = c("Good", "Average", "Good", "Poor", "Good")
)

# scatter plot
png("plots/scatter_height_weight.png", width = 800, height = 600)

plot(
  x = df$Height,
  y = df$Weight,
  main = "Relationship between height and weight",
  xlab = "Height (cm)",
  ylab = "Weight (kg)",
  pch = 19,
  col = "blue"
)

dev.off()

# expression histogram (treated)
png("plots/histogram_expression_treated.png", width = 800, height = 600)

hist(
  treated_expression,
  main = "Expression histogram (treatment group)",
  xlab = "Expression level",
  col = "lightblue",
  border = "white"
)

dev.off()

# boxplot: control vs treated
all_values <- c(expression_control, treated_expression)
groups <- factor(rep(c("Control", "Treated"), each = 10))

png("plots/boxplot_control_vs_treated.png", width = 800, height = 600)

boxplot(
  all_values ~ groups,
  main = "Gene Expression Comparison Control vs Treated",
  xlab = "Group",
  ylab = "Expression level"
)

dev.off()

# barplot: średnie ekspresje A, B, C

avg_ABC <- c(
  mean(group_A),
  mean(group_B),
  mean(group_C)
)

group_names <- c("Group A", "Group B", "Group C")

png("plots/barplot_average_expression_ABC.png", width = 800, height = 600)

barplot(
  avg_ABC,
  names.arg = group_names,
  main = "Average expression in groups A, B, C",
  xlab = "Group",
  ylab = "Medium expression level",
  col = c("lightgreen", "lightblue", "lightpink")
)

dev.off()

