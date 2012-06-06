## Who Is Out There?
This initial iteration will put the first pass, proposed technical components together and test many of our first assumptions about how they could work together. If it works, we will be creating an end to end model that can be built upon in future iterations. If it doesn't work, we will have learned and answered some of our riskier questions.

## Questions Being Answered:

The question that will be answered will be one of demographics

    What is the age distribution of the network's patient population, by gender?

The answer will be in the form of two summary tables: first listing # of patients for each age (not year of birth but age) and the second, breaking down ages into 5 year age groups, both tables will be broken down by gender and show an absolute and percentage of the population.

For example, an output table could look like this

<table border="1">
<tr>
	<th></th>
	<th>Male</th>
	<th></th>
	<th>Female</th>
	<th></th>
</tr>
<tr>
	<th>Age</th>
	<th>Absolute</th>
	<th>Percent</th>
	<th>Absolute</th>
	<th>Percent</th>
</tr>
<tr>
    <td>0</td>
    <td>10</td>
    <td>1%</td>
    <td>10</td>
    <td>1%</td>
</tr>
<tr>
    <td>1</td>
    <td>11</td>
    <td>1.1%</td>
    <td>10</td>
    <td>1%</td>
</tr>
<tr>
    <td>2</td>
    <td>12</td>
    <td>1.2%</td>
    <td>10</td>
    <td>1%</td>
</tr>
<tr>
    <td>...</td>
    <td>...</td>
    <td>...</td>
    <td>...</td>
    <td>...</td>
</tr>
<tr>
    <td>Total</td>
    <td>500</td>
    <td>50%</td>
    <td>500</td>
    <td>50%</td>
</tr>
</table>


## Rationale:

While this is not exactly a pressing research question it is an important question to understand the nature of the network patient population as questions are developed and run. We want to show that the population of the network is representative of the general population of BC and comparing demographics is one way to do that.

In this iteration, SCOOP will be able to get answers out of the network to create a similar graph to the [[Stats Canada Age Structure Graph|http://www.statcan.gc.ca/pub/91-003-x/2007001/figures/4129870-eng.htm]] (minus, of course, the predictions). Another example is at [[Census Scope|http://www.censusscope.org/us/chart_age.html]]. BC Stats has some [[population estimates|http://www.bcstats.gov.bc.ca/StatisticsBySubject/Demography/PopulationEstimates.aspx]] as well.

## Goals:
1. Test Mirth
2. Move test data from OSCAR through to HQuery
3. Get to know HQuery
4. Get answers out for further manipulation (e.g. for creating graph)
5. Build experience with components

## See:
- [[Features for Iteration0|Iteration 0 Feature List]]
- [[Iteration 0 Component View|Iteration_0_Component_View]]

