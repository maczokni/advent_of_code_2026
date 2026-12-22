library(dplyr)

# part 1 
d1_input <- readLines("inputs/day_1_input")
d1_input_df <- as.data.frame(table(d1_input))
ids <- d1_input_df %>% arrange(-Freq) %>% head(n = 3) %>% pull(d1_input)
ids <- as.numeric(as.character(ids))
ans <- ids[1]*ids[2]*ids[3]
ans

# test set

# test_ids <- c(57,
# 57,
# 55,
# 57,
# 76,
# 78,
# 57,
# 45,
# 43,
# 78,
# 43,
# 76,
# 43,
# 78,
# 57,
# 45,
# 57,
# 76,
# 43,
# 43,
# 76)
# 
# d1_input_df <- as.data.frame(table(test_ids))
# ids <- d1_input_df %>% arrange(-Freq) %>% head(n = 3) %>% pull(test_ids)
# ids <- as.numeric(as.character(ids))
# ans <- ids[[1]]*ids[[2]]*ids[[3]]
# 



# part 2

ids <- d1_input_df %>% arrange(Freq) %>% head(n = 3) %>% pull(d1_input)
ids <- as.numeric(as.character(ids))
ans <- ids[1]*ids[2]*ids[3]
ans



