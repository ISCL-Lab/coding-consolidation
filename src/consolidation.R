library(dplyr)
library(tibble)

args <- commandArgs(trailingOnly = TRUE)
output_source <- args[6]

# import all files
# name <- "FUSL000001 (2007-03-05)(Cleaned.csv"
# code_1 <- read.csv("src/Input/csv/Fake_Robocode/FUSL000001 (2007-03-05)(Cleaned.csv")
# code_2 <- read.csv("src/Input/csv/Jaewon Cha Alignment Coding Aug 2026 (1)/FUSL000001 (2007-03-05)(Cleaned.csv")
# code_3 <- read.csv("src/Input/csv/Jasmine Alignment Coding Aug 2026 Sheets Ver/FUSL000001 (2007-03-05)(Cleaned.csv")
# code_4 <- read.csv("src/Input/csv/Maximilian_coding_sheet/FUSL000001 (2007-03-05)(Cleaned.csv")
# robot_code <- read.csv("src/Input/csv/Samarah Coding/FUSL000001 (2007-03-05)(Cleaned.csv")
name <- args[1]
code_1 <- read.csv("src/Input/csv/Fake_Robocode/FUSL000001 (2007-03-05)(Cleaned.csv")
code_2 <- read.csv("src/Input/csv/Jaewon Cha Alignment Coding Aug 2026 (1)/FUSL000001 (2007-03-05)(Cleaned.csv")
code_3 <- read.csv("src/Input/csv/Jasmine Alignment Coding Aug 2026 Sheets Ver/FUSL000001 (2007-03-05)(Cleaned.csv")
code_4 <- read.csv("src/Input/csv/Maximilian_coding_sheet/FUSL000001 (2007-03-05)(Cleaned.csv")
robot_code <- read.csv("src/Input/csv/Samarah Coding/FUSL000001 (2007-03-05)(Cleaned.csv")


# create new data frame with differences
transcript_text <- code_1[ , 1]
differences <- !(code_1 == code_2 
                  & code_2 == code_3
                  & code_3 == code_4)

# add back transcript text
differences[ , 1] <- transcript_text

# transform to tibble, add row number column
differences <- as_tibble(differences)
differences <- add_column(differences, line_number = c(2:(nrow(differences) + 1)), .before = 1)

# remove rows with no differences
i <- 1
while(i <= nrow(differences) - 1){
  if(sum(as.logical(as.vector(as.matrix(differences[i, 3:16])))) == 0 && sum(as.logical(as.vector(as.matrix(differences[i + 1, 3:16])))) == 0){
    differences <- differences[c(-i), ]
    next
  }
  i <- i + 1
}

# make it easier to see which entries are "TRUE"
for(j in 1:nrow(differences)){
  for(k in 3:ncol(differences)){
    if(as.vector(as.matrix(differences[j, k])) == "FALSE"){
      differences[j, k] <- " "
    } else {
      line_number <- as.integer(differences[j, 1])
      row <- line_number - 1
      differences[j, k] <- paste(code_1[row, k - 1], ", ", code_2[row, k - 1], ", ",  
        code_3[row, k - 1], ", ", code_4[row, k - 1], ", ", robot_code[row, k - 1])
    }
  }
}

# export file
write.csv(differences, file = paste0(paste0("src/Output", "/"), name))