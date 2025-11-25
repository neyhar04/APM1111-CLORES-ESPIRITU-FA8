# PlantGrowth One-Way ANOVA Script

# Load dataset
data(PlantGrowth)

# View first rows
head(PlantGrowth)

# Check structure
str(PlantGrowth)

# Check assumptions -----------------------------------------

# Normality test for each group
by(PlantGrowth$weight, PlantGrowth$group, shapiro.test)

# Check homogeneity of variances (Levene's Test)
library(car)
leveneTest(weight ~ group, data = PlantGrowth)

# ANOVA ------------------------------------------------------

anova_result <- aov(weight ~ group, data = PlantGrowth)
summary(anova_result)

# Post Hoc Test (Tukey HSD) ----------------------------------

TukeyHSD(anova_result)

# End of script
