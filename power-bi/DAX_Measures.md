# DAX Measures — RetailSmart

15 measures extracted directly from the submitted semantic model. Formulas are preserved as authored. The source model has not been run or refreshed here.

## Total Gross Sales

Sum of gross sales before discounts.

```dax
Total Gross Sales =
SUM('retail fact_sales'[gross_sales])
```

## Total Net Sales

Sales after recorded discounts; separate customer-return adjustments are not included in this measure.

```dax
Total Net Sales =
SUM('retail fact_sales'[net_sales])
```

## Total Cost

Sum of recorded sales cost.

```dax
Total Cost =
SUM('retail fact_sales'[total_cost])
```

## Total Gross Profit

Gross profit before separate return adjustments.

```dax
Total Gross Profit =
SUM('retail fact_sales'[gross_profit])
```

## Gross Profit Margin %

Gross profit divided by net sales.

```dax
Gross Profit Margin % =
DIVIDE([Total Gross Profit], [Total Net Sales], 0)
```

## Total Transactions

Distinct transaction IDs in the current filter context.

```dax
Total Transactions =
DISTINCTCOUNT('retail fact_sales'[transaction_id])
```

## Average Transaction Value

Net sales per distinct transaction.

```dax
Average Transaction Value =
DIVIDE([Total Net Sales], [Total Transactions], 0)
```

## Total Discount

Sum of recorded discounts.

```dax
Total Discount =
SUM('retail fact_sales'[discount_amount])
```

## Total Units Sold

Sum of sales quantities.

```dax
Total Units Sold =
SUM('retail fact_sales'[quantity])
```

## Discount Rate %

Discounts divided by gross sales.

```dax
Discount Rate % =
DIVIDE([Total Discount], [Total Gross Sales], 0)
```

## Net Sales LY

Prior full calendar year sales for exactly one selected year; removes date-table filters.

```dax
Net Sales LY =
VAR SelectedYear =
    SELECTEDVALUE('retail dim_date'[year_number])
RETURN
    IF(
        NOT ISBLANK(SelectedYear),
        CALCULATE(
            [Total Net Sales],
            REMOVEFILTERS('retail dim_date'),
            'retail dim_date'[year_number] = SelectedYear - 1
        )
    )
```

## Sales Growth YoY %

Current net sales versus comparable prior-year dates, requiring one selected year.

```dax
Sales Growth YoY % =
VAR CurrentSales = [Total Net Sales]
VAR PreviousSales = [Monthly Net Sales LY]
RETURN
    IF(
        HASONEVALUE('retail dim_date'[year_number]),
        DIVIDE(
            CurrentSales - PreviousSales,
            PreviousSales
        )
    )
```

## Sales Growth Color

Color for positive, negative or unavailable/zero growth.

```dax
Sales Growth Color =
SWITCH(
    TRUE(),
    ISBLANK([Sales Growth YoY %]), "#A9BBCD",
    [Sales Growth YoY %] > 0, "#2DD4BF",
    [Sales Growth YoY %] < 0, "#FB7185",
    "#A9BBCD"
)
```

## Sales Growth Display

Text display of percentage with an arrow; N/A when unavailable.

```dax
Sales Growth Display =
VAR Growth = [Sales Growth YoY %]
RETURN
    SWITCH(
        TRUE(),
        ISBLANK(Growth), "N/A",
        Growth > 0, "▲ " & FORMAT(Growth, "0.00%"),
        Growth < 0, "▼ " & FORMAT(ABS(Growth), "0.00%"),
        "— 0.00%"
    )
```

## Monthly Net Sales LY

Shifts the current date context to the previous year, then recalculates net sales.

```dax
Monthly Net Sales LY =
VAR PreviousDates =
    SAMEPERIODLASTYEAR('retail dim_date'[full_date])
RETURN
    CALCULATE(
        [Total Net Sales],
        REMOVEFILTERS('retail dim_date'),
        PreviousDates
    )
```

