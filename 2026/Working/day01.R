# importing input

input <- readLines("2026/Input_files/day01.txt")

#part 1

id_table <- table(input)

sorted_table <- sort(id_table, decreasing = TRUE)

first_id <- as.numeric(names(sorted_table)[1])
second_id <- as.numeric(names(sorted_table)[2])
third_id <- as.numeric(names(sorted_table)[3])      

print(first_id * second_id * third_id)

#part 2

reversed_table <- sort(id_table)

rev_first_id <- as.numeric(names(reversed_table)[1])
rev_second_id <- as.numeric(names(reversed_table)[2])
rev_third_id <- as.numeric(names(reversed_table)[3])      

print(rev_first_id * rev_second_id * rev_third_id)
