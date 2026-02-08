#goal: explore the relationship between
#      fuel efficiency and characteristics
#      of engines in cars using a public dataset

data(mtcars)
head(mtcars)
mean(mtcars$mpg)
aggregate(mpg ~ cyl, data = mtcars, mean)
barplot(
  aggregate(mpg ~ cyl, data = mtcars, mean)$mpg,
  names.arg = aggregate(mpg ~ cyl, data = mtcars, mean)$cyl,
  xlab = "Number of Cylinders",
  ylab = "Average MPG",
  main = "Average Fuel Efficiency by Cylinder Count"
)

#Conclusion: Cars with fewer cylinders tend to have
#            higher fuel efficiency. As more cylinders
#            get added to the car, the car is less efficient.
#            Lighter cars are generally more efficient.