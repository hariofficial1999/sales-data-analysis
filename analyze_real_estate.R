# Load Libraries
if (!require("ggplot2")) install.packages("ggplot2")
library(ggplot2)

# File Path (Using CSV now)
input_file <- "Data/Cleaned_Real_Estate_Data.csv"

# Check if file exists
if (!file.exists(input_file)) {
  stop("Error: Cleaned_Real_Estate_Data.csv not found. Run the python cleaning script first!")
}

# Load Data
df <- read.csv(input_file)

# 1. Summary Statistics
print("Summary Statistics:")
summary(df)

# 2. Visualization 1: Price Distribution (Histogram)
png("price_distribution.png", width=800, height=600)
p1 <- ggplot(df, aes(x = Ticket_Price_Cr)) +
  geom_histogram(binwidth = 0.5, fill = "blue", color = "black") +
  labs(title = "Distribution of Ticket Prices (Cr)", x = "Price (Cr)", y = "Count")
print(p1)
dev.off()

# 3. Visualization 2: Count of Booking Status
png("booking_status_count.png", width=800, height=600)
p2 <- ggplot(df, aes(x = Booking_Status)) +
  geom_bar(fill = "orange") +
  labs(title = "Booking Status Counts", x = "Status", y = "Count")
print(p2)
dev.off()

# 4. Visualization 3: Price vs Area (Scatter Plot)
png("price_vs_area.png", width=800, height=600)
p3 <- ggplot(df, aes(x = Area_Sqft, y = Ticket_Price_Cr)) +
  geom_point(color = "red", alpha = 0.6) +
  labs(title = "Price vs Area", x = "Area (Sqft)", y = "Price (Cr)")
print(p3)
dev.off()

print("✅ Analysis Complete! Plots saved: price_distribution.png, booking_status_count.png, price_vs_area.png")
