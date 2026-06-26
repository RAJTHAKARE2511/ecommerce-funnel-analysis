USE toy_store_analysis;

SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM order_item_refunds;
SELECT * FROM products;
SELECT * FROM website_sessions;
SELECT * FROM website_pageviews;



SELECT 
(CASE WHEN pageview_url IN ('/home','/lander-1','/lander-2','/lander-3','/lander-4','/lander-5') then "landing_page"
WHEN pageview_url = "/products" then "products"
when pageview_url IN('/the-original-mr-fuzzy','/the-forever-love-bear','/the-birthday-sugar-panda','/the-hudson-river-mini-bear') 
THEN 'product_detail'
when pageview_url = "/cart" then "cart"
WHEN pageview_url IN('/shipping','/billing','/billing-2')THEN 'checkout'
when pageview_url = "/thank-you-for-your-order" then "purchase"
end) as funnel_stage,
COUNT(DISTINCT website_session_id) as sessions

FROM website_pageviews 
group by funnel_stage
order by sessions desc;








-- SESSION LEVEL FUNNEL --
-- Stage-to-Stage Conversion Rate --   


WITH funnel as (
SELECT 
(CASE WHEN pageview_url IN ('/home','/lander-1','/lander-2','/lander-3','/lander-4','/lander-5') then "landing_page"
WHEN pageview_url = "/products" then "products"
when pageview_url IN('/the-original-mr-fuzzy','/the-forever-love-bear','/the-birthday-sugar-panda','/the-hudson-river-mini-bear') 
THEN 'product_detail'
when pageview_url = "/cart" then "cart"
WHEN pageview_url IN('/shipping','/billing','/billing-2')THEN 'checkout'
when pageview_url = "/thank-you-for-your-order" then "purchase"
end) as funnel_stage,
COUNT(DISTINCT website_session_id) as sessions

FROM website_pageviews
group by funnel_stage
), 

dropoff as (
select 
case when funnel_stage = "landing_page" then 1 
when funnel_stage = "products" then 2
when funnel_stage = 'product_detail' then 3
when funnel_stage = "cart" then 4
when funnel_stage = 'checkout' then 5
when funnel_stage = "purchase" then 6
end  as stage_order,
funnel_stage,
sessions
from funnel

)

select funnel_stage,
sessions,
LAG(sessions) over(order by stage_order ) as prev_stage_session,
-- stage to stage -- 
sessions / LAG(sessions) over(order by stage_order ) as stage_conversion_rate,
LAG(sessions) over(order by stage_order ) - sessions as sessions_lost,
(sessions*100.00) / FIRST_VALUE(sessions) OVER( order by stage_order) as funnel_conversion_rate,
CASE WHEN funnel_stage = 'purchase' THEN 
	ROUND((LAG(sessions) OVER(ORDER BY stage_order) - sessions)*(SELECT AVG(price_usd) FROM orders),2)
		ELSE NULL
		END AS estimated_revenue_opportunity
from dropoff
order by stage_order asc;






-- USER LEVEL FUNNEL --   
WITH funnel as (
SELECT 
(CASE WHEN pageview_url IN ('/home','/lander-1','/lander-2','/lander-3','/lander-4','/lander-5') then "landing_page"
WHEN pageview_url = "/products" then "products"
when pageview_url IN('/the-original-mr-fuzzy','/the-forever-love-bear','/the-birthday-sugar-panda','/the-hudson-river-mini-bear') 
THEN 'product_detail'
when pageview_url = "/cart" then "cart"
WHEN pageview_url IN('/shipping','/billing','/billing-2')THEN 'checkout'
when pageview_url = "/thank-you-for-your-order" then "purchase"
end) as funnel_stage,
COUNT(DISTINCT ws.user_id) as sessions
FROM website_pageviews wp 
join website_sessions ws on wp.website_session_id = ws.website_session_id
group by funnel_stage
), 

dropoff as (
select 
case when funnel_stage = "landing_page" then 1 
when funnel_stage = "products" then 2
when funnel_stage = 'product_detail' then 3
when funnel_stage = "cart" then 4
when funnel_stage = 'checkout' then 5
when funnel_stage = "purchase" then 6
end  as stage_order,
funnel_stage,
sessions
from funnel

)

select funnel_stage,
sessions,
LAG(sessions) over(order by stage_order ) as prev_stage_session,
-- stage to stage -- 
sessions / LAG(sessions) over(order by stage_order ) as stage_conversion_rate,
LAG(sessions) over(order by stage_order ) - sessions as sessions_lost,
(sessions*100.00) / FIRST_VALUE(sessions) OVER( order by stage_order) as funnel_conversion_rate,
CASE WHEN funnel_stage = 'purchase' THEN 
	ROUND((LAG(sessions) OVER(ORDER BY stage_order) - sessions)*(SELECT AVG(price_usd) FROM orders),2)
		ELSE NULL
		END AS estimated_revenue_opportunity
from dropoff
order by stage_order asc;



-- ---------------------------- VIEWS --------------------------- 
CREATE VIEW vw_funnel_stages AS
WITH funnel as (
SELECT 
(CASE WHEN pageview_url IN ('/home','/lander-1','/lander-2','/lander-3','/lander-4','/lander-5') then "landing_page"
WHEN pageview_url = "/products" then "products"
when pageview_url IN('/the-original-mr-fuzzy','/the-forever-love-bear','/the-birthday-sugar-panda','/the-hudson-river-mini-bear') 
THEN 'product_detail'
when pageview_url = "/cart" then "cart"
WHEN pageview_url IN('/shipping','/billing','/billing-2')THEN 'checkout'
when pageview_url = "/thank-you-for-your-order" then "purchase"
end) as funnel_stage,
COUNT(DISTINCT website_session_id) as sessions

FROM website_pageviews
group by funnel_stage
), 

dropoff as (
select 
case when funnel_stage = "landing_page" then 1 
when funnel_stage = "products" then 2
when funnel_stage = 'product_detail' then 3
when funnel_stage = "cart" then 4
when funnel_stage = 'checkout' then 5
when funnel_stage = "purchase" then 6
end  as stage_order,
funnel_stage,
sessions
from funnel

)

select funnel_stage,
sessions,
LAG(sessions) over(order by stage_order ) as prev_stage_session,
-- stage to stage -- 
sessions / LAG(sessions) over(order by stage_order ) as stage_conversion_rate,
LAG(sessions) over(order by stage_order ) - sessions as sessions_lost,
(sessions*100.00) / FIRST_VALUE(sessions) OVER( order by stage_order) as funnel_conversion_rate,
CASE WHEN funnel_stage = 'purchase' THEN 
	ROUND((LAG(sessions) OVER(ORDER BY stage_order) - sessions)*(SELECT AVG(price_usd) FROM orders),2)
		ELSE NULL
		END AS estimated_revenue_opportunity
from dropoff
order by stage_order asc;


CREATE VIEW  vw_funnel_trend as 
WITH monthly AS (
    SELECT
        DATE_FORMAT(wp.created_at,'%Y-%m') AS year_month_,
        wp.website_session_id,
        wp.pageview_url
    FROM website_pageviews wp
),

funnel AS (
    SELECT
        year_month_,

        COUNT(DISTINCT CASE 
            WHEN pageview_url IN ('/home','/lander-1','/lander-2','/lander-3','/lander-4','/lander-5')
            THEN website_session_id 
        END) AS landing_sessions,

        COUNT(DISTINCT CASE 
            WHEN pageview_url = '/thank-you-for-your-order'
            THEN website_session_id 
        END) AS purchase_sessions

    FROM monthly
    GROUP BY year_month_
)

SELECT
    year_month_,
    landing_sessions,
    purchase_sessions,

    ROUND(
        purchase_sessions * 100.0 / landing_sessions,
        2
    ) AS funnel_conversion_rate_pct

FROM funnel
ORDER BY year_month_;


SELECT * FROM vw_funnel_stages;
SELECT * FROM vw_funnel_trend;



