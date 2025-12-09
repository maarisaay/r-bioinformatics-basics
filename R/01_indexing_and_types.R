# Display the first item in the list/vetor
vec <- c(10, 20, 30)
first_element <- vec[1]
first_element

# Display the last item in the list/vetor
last_element <- vec[length(vec)]
last_element

# Display a range of list/vector elements from 2 to 5 inclusive
vec2 <- 1:10
subset <- vec2[2:5]
subset

# Obtaining the element in the second row and third column of a matrix
m <- matrix(1:9, nrow = 3, ncol = 3, byrow = TRUE)
m
elem_matrix <- m[2, 3]
elem_matrix

# Get all elements of the second row of the matrix
second_row <- m[2, ]
second_row

# integer
int_var <- 10L
int_var
class(int_var)

# conversion to numeric
num_var <- as.numeric(int_var)
num_var
class(num_var)

# back to integer
int_again <- as.integer(num_var)
int_again
class(int_again)

# check data type
text_var <- "ATCGGCTA"
text_var

class(text_var) # general type (character)
typeof(text_var) # internal type

# combining words
text1 <- "Hello"
text2 <- "World"
combined <- paste(text1, text2, sep = " ")
combined

# logical operations
flag1 <- TRUE
flag2 <- FALSE

or_result  <- flag1 | flag2   # OR 
and_result <- flag1 & flag2   # AND 

or_result
and_result

# factor representing experimental groups
groups <- c("Kontrola", "Traktowana1", "Traktowana2",
            "Kontrola", "Traktowana1")

group_factor <- factor(groups)
group_factor

# displaying factor levels
levels(group_factor)

