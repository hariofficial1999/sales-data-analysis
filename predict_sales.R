# Load Libraries
if (!require("ggplot2")) install.packages("ggplot2")
if (!require("readxl")) install.packages("readxl")
if (!require("corrplot")) install.packages("corrplot")
if (!require("caTools")) install.packages("caTools")

library(ggplot2)
library(readxl)
library(corrplot)
library(caTools)

# Load Data
input_file <- "Cleaned_Real_Estate_Data.xlsx"
df <- read_excel(input_file)

# --- 1. PRE-PLOTTING (EDA) ---
print("Generating Pre-Plots...")

# A. Correlation Heatmap
png("correlation_heatmap.png")
numeric_vars <- df[sapply(df, is.numeric)]
cor_matrix <- cor(numeric_vars, use = "complete.obs")
corrplot(cor_matrix, method = "color", addCoef.col = "black", tl.col="black", title="Correlation Matrix")
dev.off()

# B. Pair Plot (Price vs Area vs Amenity)
png("pair_plot.png")
pairs(df[, c("Ticket_Price_Cr", "Area_Sqft", "Amenity_Score")], main = "Pair Plot: Price vs Area vs Amenity", pch = 19, col = "blue")
dev.off()

print("✅ Pre-Plots Saved: correlation_heatmap.png, pair_plot.png")


# --- 2. PREDICTION MODEL (Linear Regression) ---
print("Training Prediction Model...")

# Split Data (70% Train, 30% Test)
set.seed(123)
split <- sample.split(df$Ticket_Price_Cr, SplitRatio = 0.7)
train_data <- subset(df, split == TRUE)
test_data <- subset(df, split == FALSE)

# Train Model (Target: Ticket_Price_Cr)
# Predictors: Area_Sqft, Amenity_Score
model <- lm(Ticket_Price_Cr ~ Area_Sqft + Amenity_Score, data = train_data)

# Show Model Summary
print("--- Model Summary ---")
print(summary(model))

# --- 3. MAKE PREDICTIONS ---
predictions <- predict(model, newdata = test_data)

# Create Comparison Dataframe
results <- data.frame(
  Actual = test_data$Ticket_Price_Cr,
  Predicted = predictions
)

# --- 4. VISUALIZE PREDICTIONS ---
png("actual_vs_predicted.png")
ggplot(results, aes(x = Actual, y = Predicted)) +
  geom_point(color = "blue", alpha = 0.6) +
  geom_abline(intercept = 0, slope = 1, color = "red", linetype = "dashed") +
  labs(title = "Actual vs Predicted Prices", x = "Actual Price (Cr)", y = "Predicted Price (Cr)")
dev.off()

print("✅ Prediction Complete! Plot Saved: actual_vs_predicted.png")
