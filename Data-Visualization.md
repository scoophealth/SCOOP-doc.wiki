# Data fundamentals for constructing visualizations
The following topics will be addressed in the sections that follow:
* [Common relationships in quantitative data](#common)
* [Visual options for encoding quantitative data](#visoptions)
* [Best practices for representing select data relationships](#best)

Following the discussion of visualization strategies and tactics, an overview of open source visualization technologies will be provided, complete with a sampling of representative visualizations. 

<a name ="common" />
## Common relationships in quantitative data
Quantitative data consists of numbers.  When visualized, quantitative data is usually depicted _relative_ to some other category of interest.  These **categorical** descriptions, or scales,  come in three flavors:
* Nominal - Categories of data that aren't really related, but instead just described by name (e.g. Doctor A, Doctor B, Doctor C)
* Ordinal - Categories of data that are related in that they follow an implied order, although they aren't really quantified (e.g. underweight, normal weight, overweight)
* Interval - Categories of data are related, ordered and represent quantitative values themselves (e.g. BMI < 15, BMI >= 15 and <25, BMI >=25)

When selecting a graphical design, it is best to start by identifying the relationship you'd like to communicate with your quantitative data set.  Depending on the selection of the categorical descriptors, you will likely want to communicate one of the seven following data relationships:

### 1. Nominal Comparison
Here, you just want to place categorical data measures side by side to facilitate comparison, with no desire to encourage ranking or identification of larger data patterns.
* Number of patients per doctor
* Number of tests per patient

### 2. Ranking
Here, you want to facilitate more than just a comparison of nominal categories.  You want to draw attention to the relationship that exists between a category and its quantitative value in some __order__ (e.g., from smallest to largest). 
* KEYWORDS: larger than, smaller than, equal to, greater than
* Number of patients per doctor, ordered by doctor with most to least patients
* Number of telephone consultations by clinic, ordered by clinic with most to least consultations

### 3. Time Series 
Here, you want to depict the relationship of quantitative measures as they were captured in time.
* KEYWORDS: change, rise, fluctuate, decline, grow, trend
* Billing revenues per month
* Average number of minutes between check-in and examination per hour of operation
* Lab values at given times of day

### 4. Parts-to-Whole
Here, a set of nominal, ordinal or interval categories are depicted so that it becomes possible to see what proportion of the total quantity is represented by a given category.
* KEYWORDS: rate of total, percentage of total, share of total, accounts for X of total
* Percentage of clinic revenue earned by clinic physicians
* Percentage of clinic patients according to age bracket

### 5. Deviation
Here, you are interested in illustrating how a set of quantitative values belonging to certain categories __differ__ from a set of reference values.
* KEYWORDS: variance, difference, plus or minus, relative to
* Average difference between target weight and actual weight in patients from three different intervention groups
* Degree to which systolic blood pressure measurement changed compared to previous month's value
 
### 6. Distribution
Here, you want to depict how quantitative values were observed across an entire range of ordinal or interval categories.
* KEYWORDS: frequency, distribution, range, concentration, normal curve
* Number of patients with a chronic condition, in ascending age categories
* Number of medications per patient, in ascending intervals of BMI

### 7. Correlation
Here, you want to illustrate how two sets of quantitative data relate to one another, perhaps to look for a possible causal relationship.
* KEYWORDS: increases with, varies with, follows, affected by, caused by
* Correlation between serum hemoglobin and ferritin lab results in 1000 patients

<a name="visoptions" />
## Visual options for encoding data
Before talking about specific graph types, here is a quick list of the visual **objects** commonly used to encode quantitative values:
* Points
* Lines
* Vertical Bars
* Horizontal Bars
* Vertical Boxes
* Horizontal Boxes

And here is a list of visual attributes that are commonly used to encode categorical items:
* 2-D position- each category's value(s) occupy a distinct space in the graph
* Hue - each category's value(s) have a distinct color
* Point shape - each category's value(s) have a distinct shape
* Fill pattern - each category's value(s) have a distinct fill (can be problematic if fill selection is poor)
* Line style  - each category's value(s) have a distinct line style

And, finally, here are the common "pre-attentive" visual attributes that can be manipulated to communicate __quantities__ of things.  Keep in mind that our powers of perception are such that they can be overwhelmed by manipulating more than two visual attributes within a single graphical visualization - especially when variants are too subtle to be easily perceived:
* 2-D position - higher things (or rightmost things) are perceived to represent greater quantities
* Length - longer things are perceived to represent greater quantities
* Width - wider things are perceived to represent greater quantities.  However, length does this better.
* Size- larger things are perceived to represent greater quantities. However, our ability to translate size differences, especially differences between 2-D areas, to quantity differences is limited
* Color Intensity - more saturated things are perceived to represent greater quantities. However, our ability to translate intensity differences to quantity differences is limited.

Now, on to some best practices for using certain graph types to represent common quantitative data relationships...

<a name="best" />
## Best practices in encoding quantitative data relationships
### 1. Nominal Comparisons
* Goal: Emphasize distinctness between quantitative values of each category
* Best bet: Horizontal or vertical bar chart
* Exceptions:  If the quantities across categories are so similar that they mask differences, consider narrowing the quantitative scale (i.e., not starting at zero) and replacing bars with points to create a dot plot, rather than a bar chart.

### 2. Ranking
* Goal: Emphasize both distinctness of categorical values and relative sizes
* Best bet: Bar chart, sorted by bar length.  If you want to highlight the lowest values, order according to ascending lengths from either left to right or top to bottom depending on graph orientation.
* Exceptions: Again, if categorical quantities are excessively similar, narrow the scale and replace bars with dots.

###