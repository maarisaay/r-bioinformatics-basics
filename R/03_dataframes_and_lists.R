df <- data.frame(
  ID = 1:5,
  Age = c(25, 34, 28, 52, 40),
  Gender = c("Female", "Male", "Female", "Male", "Female"),
  Height = c(165, 180, 170, 175, 168),
  Weight = c(60, 80, 65, 75, 58),
  Health_status = c("Good", "Average", "Good", "Poor", "Good")
)

# frame structure
str(df)

# statistical summary
summary(df)

# first 3 records
head(df, 3)

# average age of patients
mean_age <- mean(df$Age)
mean_age

# health status "Good" and gender "Female"
filtered_df <- df[df$Health_status == "Good" & df$Gender == "Female", ]
filtered_df

# sort by age descending
df_sorted_age <- df[order(df$Age, decreasing = TRUE), ]
df_sorted_age

# max and min height
max_height <- max(df$Height)
min_height <- min(df$Height)

max_height
min_height


bio_list <- list(
  DNA_sequences = c("ATGCCTGAC", "GTCAGTCAG", "CTGATCGATGCTA"),
  species = c("Homo sapiens", "Mus musculus", "Drosophila melanogaster"),
  gene_expression = matrix(runif(9, 0, 100), nrow = 3),
  morphological_features = data.frame(
    Species = c("Homo sapiens", "Mus musculus", "Drosophila melanogaster"),
    Height = c(170, 10, 0.1),
    Weight = c(70, 0.02, 0.0002)
  ),
  mutations = list(
    Homo_sapiens = c("BRCA1", "BRCA2"),
    Mus_musculus = "p53"
  )
)

# list information
str(bio_list)

# species names
bio_list$species

# adding a new DNA sequence
bio_list$DNA_sequences <- c(
  bio_list$DNA_sequences,
  "CGATGTAGCTA"
)

bio_list$DNA_sequences

# average gene expression
mean_expression <- mean(bio_list$gene_expression)
mean_expression

# mutations for Homo sapiens
bio_list$mutations$Homo_sapiens

# adding a new mutation for Mus musculus
bio_list$mutations$Mus_musculus <- c(
  bio_list$mutations$Mus_musculus,
  "Lmna"
)

bio_list$mutations$Mus_musculus