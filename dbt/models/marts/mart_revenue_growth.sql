with monthly as (
    select
        ym,
        sum(revenue) as revenue
    from {{ ref('mart_monthly_revenue') }}
    group by ym
),
previous_month as (
    select
        ym,
        revenue,
        lag(revenue) over (
            order by ym
        ) as previous_revenue
    from monthly
)
select
    ym,
    revenue,
    previous_revenue,
    round(
        100.0 * (revenue - previous_revenue)
        / nullif(previous_revenue, 0),
        2
    ) as growth_pct
from previous_month
order by ym