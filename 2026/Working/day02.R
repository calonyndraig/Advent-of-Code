source("2026/helper_functions.R")
input <- readLines("2026/Input_files/day02.txt")
input <- string_to_char_vector(input)

# part one

path <- "r"

path_list <- c("r", "o", "y", "g", "b", "v")

for (char in input) {
 next_step <- char

  if (next_step == substring(path, nchar(path))) {
    for (i in 1:6) {
      path <- add_step(path,path_list,6)
    } 
  } else {
    while (next_step != substring(path, nchar(path))) {
      path <- add_step(path,path_list,6)
    }
  }
}  

print(nchar(path)-1)

# part two
  
input <- readLines("2026/Input_files/day02.txt")
input <- string_to_char_vector(input)
input <- table(input)

print(input)

for (i in c(1,6,5,4,3,2)){
  next_step <- path_list[[i]]
  if (!(next_step %in% names(input))) {
    next
  }
  cat(next_step, input[[next_step]])  # for debugging
  
  for (j in 1:input[[next_step]]) {
    
    if (next_step == substring(path, nchar(path))) {
      for (k in 1:6) {
        path <- add_step(path,path_list,6)
      } 
    } else {
      while (next_step != substring(path, nchar(path))) {
        path <- add_step(path,path_list,6)
      }
    }
  }  
}

print(nchar(path)-1)
  



