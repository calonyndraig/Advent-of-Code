# for reproduceable functions as useful

string_to_char_vector <- function(value) {
  new_string <- strsplit(value,"")
  new_string <- new_string[[1]]
  
  return(new_string)
}

add_step <- function(current_path, steps = path_list,list_size = 6) {
  current_length <- nchar(current_path)
  # cat("Current Length: ", current_length, "\n")     # for debugging
  step_num <- current_length %% list_size + 1
  current_path <- paste0(current_path,steps[[step_num]]) 
    
  return(current_path)
}
