########## assignment 3 #########

# defining columns
set.seed(1)
company_id <- 1: 110 # da 110 Zeilen vorgegeben
product_id <- sample(1000: 9999,110)
customer_demand <- round(abs(rnorm(110,mean=600, sd=100))) # random pos. numbers
sale <- round(abs(rnorm(110, mean = 280, sd= 60)))

df <- data.frame(company_id, product_id, customer_demand, sale)

head(df)

# step 3 lapply function:
avg <- lapply(df[,c("customer_demand","sale")],mean)
avg
avg_demand <- avg$customer_demand
avg_sale   <- avg$sale

# step 4 df high demand companies

df_hd_companies <- df[df$customer_demand > avg_demand,]
df_hd_companies

# step 5 df high sales level companies
df_sl_companies <- df[df$sale > avg_sale,]
df_sl_companies

