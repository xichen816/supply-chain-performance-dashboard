## Headline numbers
- 180,519 order lines, $36.78M sales, $3.97M profit, 10.8% margin (SQL query 1)
- Late delivery rate 57.3%: 98,977 of 172,765 delivered lines
  (7,754 canceled lines excluded, see decisions.md)
- Avg actual shipping 3.50 days vs 2.93 scheduled, about 0.57 days over

## Q1. Which regions/markets have the highest late-delivery rate?
**Answer:** No region in particular stands out. Region doesn't explain lateness, shipping mode does.
**Evidence:**
- Most of 23 regions sit between about 56% and 58.5% (SQL query 3)
- The extremes are small samples: Canada 51.6% (n=907), Central Africa 60.1% (n=1,616)
- By shipping mode (SQL query 4): First Class 100.0% (n=26,513), Second Class 79.8%(n=33,806), Same Day 47.9% (n=9,293), Standard Class 39.8% (n=103,153)
**Caveat:** a perfect 100% for First Class looks structural, not behavioral.
**Hypothesis:** promised windows for premium modes are shorter than actual
delivery times. Confirm with the promised-vs-actual days query before stating this.

## Q2. How does profit margin vary by category and shipping mode?
**Answer:** Shipping mode barely affects margin (10.5-11.3%, SQL query 7). Category spread is mostly small-sample noise.
**Evidence:**
- Category margin range: Strength Training(0.6%) with 111 orders to Golf Bags & Carts(17.5%) with 61 orders (SQL query 6)
- Matrix: No apparent pattern 

## Q3. What's the trend in order-to-delivery cycle time over the data's date range?
**Answer:** No trend. Average actual shipping time is flat at about 3.5 days from Jan 2015 to Jan 2018.
**Evidence:** Monthly range 3.44 to 3.59 days (SQL query 8, PBI Page 2). Jan 2015: 3.55, Jan 2018: 3.50.
Gap to promised days stays about 0.5 to 0.65. Monthly late rate 55.2% to 59.3%, no direction.
**Caveat:** Order volume more than halves from Oct 2017 (about 5,000 to 2,000 delivered
lines per month); cause unknown from this data. Delivery metrics did not change when it
happened. Last four months rest on fewer lines.

## Q4. Which categories/segments drive the most profit relative to order volume?
**Answer:** Fishing is the standout with 9.6% of order lines, 19.1% of profit (SQL query 9). Camping & Hiking and Cardio Equipment earn about 1.4x their volume share. Men's Footwear (12.3% of lines, 7.9% of profit) and Shop By Sport (6.1%, 3.3%) earn well under theirs.
**Evidence:** PBI Page 3 scatter, SQL query 9. Top 9 categories = about 87% of lines, 88% of profit.
**Interpretation (unverified):** Fishing margin is 10.9%, near the 10.8% average, so its
edge likely comes from higher order value per line, not better margin. Check with Sales per line.
**Caveat:** Percentages are from rounded query output.

## Data limitations
- Public synthetic dataset (2015-2018), not a real company's operations
- Lateness = actual days > scheduled days; canceled shipments excluded
- Small regional samples (Canada n=907, Central Africa n=1,616)