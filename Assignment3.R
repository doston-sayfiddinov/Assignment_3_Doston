###task1
m <- matrix(1:440, nrow = 110, ncol = 4)
x <- data.frame(m)
dimnames(x) <- list(
  1:110,  # row names (Company IDs)
  c(
    "Company ID Number",
    "Product ID Number",
    "Customer Demand",
    "Sale (Won)"
  )
)
x

####task2
set.seed(1) 
x[,1] <- 1:110
x[,2] <- sample(1001:1020, 110, replace = TRUE)
# Column 3: Customer Demand 
x[,3] <- rpois(110, lambda = 300)
# Column 4: Sale
x[,4] <- rpois(110, lambda = 50)
x
####task3
new_x<-lapply(x[,3:4], mean)
new_x
####task4
mean_demand <- lapply(x[,3:4], mean)[[1]]
selected_companies <- x[x[,3] > mean_demand, ]
selected_companies
###task5
mean_sales <- lapply(x[,3:4], mean)[[2]]
sel_companies<- x[x[,4] > mean_sales, ]
sel_companies



