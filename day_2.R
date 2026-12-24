# import input
d2_input <- readLines("inputs/day_2_input.txt")

# # test input
# d2_input <- "vbgyor"

# great I need to separate into chars
input_list <- unlist(strsplit(d2_input,""))

# build distances matrix
dist_mat <- matrix(c(6,1,2,3,4,5, 
                     5, 6, 1, 2, 3, 4,
                     4, 5, 6, 1, 2, 3, 
                     3, 4, 5, 6, 1, 2, 
                     2, 3, 4, 5, 6, 1, 
                     1, 2, 3, 4, 5, 6), nrow = 6, ncol = 6, byrow = TRUE,
               dimnames = list(c("r", "o", "y", "g", "b", "v"),
                               c("r", "o", "y", "g", "b", "v")))

# test summoning distances between two chars
dist_mat["r", "o"]

# initialise list of distances
list_of_dists <- list()

# starting poision always r
position <- "r"

# # test input char
# input_char <- "o"

# loop it up SON
for (input_char in unlist(input_list)) {
  
  print(paste0("pos is : ", position, 
               ", input is : ", input_char, 
               ", dist_mat[position, input_char] is : ", dist_mat[position, input_char]))
  my_dist <- dist_mat[position, input_char]
  list_of_dists <- c(list_of_dists, my_dist)
  position <- input_char
  
  
}

sum(unlist(list_of_dists))


# part 2
# ok part 2 works but the solution is very hacky 
# and I am not proud of this mess here...

library(stringi)

# test

# get input
# d2_input <- "vrvbvg"
d2_input <- paste0("r", d2_input)
input_list <- unlist(strsplit(d2_input,""))

# find first char
first_char <- unlist(strsplit(d2_input,""))[1]
# get the chars present
unique_chars <- c(unique(unlist(strsplit(d2_input,""))))
# chop the non present ones from matrix
chopped_mat <- dist_mat[,colnames(dist_mat) %in% unique_chars]

prev_char <- first_char

  for (nth_char in 1:length(unique_chars)){
    
    next_char <- labels(sort(chopped_mat[prev_char,], decreasing = T)[2])
    
    next_char_nums <- as.numeric(sum(stri_count_fixed(input_list, next_char)))
    
    plus_sum <- sort(chopped_mat[prev_char,], decreasing = T)[2]
    
    datalist[[nth_char]]<- data.frame(nc = next_char, 
                                      ncn = next_char_nums, 
                                      ps = plus_sum)
    
    
    print(paste0("NC: ",  next_char, 
                 ", NCN: ", next_char_nums, 
                 ", PS: ", plus_sum))
    prev_char <- next_char
    
    
  }
  

resulting_nums <- do.call(rbind, datalist)


resulting_nums$times_6s <- (as.numeric(resulting_nums$ncn)-1)*6

# absolute hacky mess but i got my star...
sum(resulting_nums$ps) + sum(resulting_nums$times_6s) - 5




