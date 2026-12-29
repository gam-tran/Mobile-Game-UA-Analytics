

--- 1. Business Overview – Tổng quan hiệu quả Marketing.
SELECT
    COUNT(*) AS total_records,

    SUM(spend_usd) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(installs) AS total_installs,
    SUM(registrations) AS total_registrations,
    SUM(tutorial_completions) AS total_tutorial_completions,
    SUM(retained_d1) AS total_retained_d1,
    SUM(retained_d7) AS total_retained_d7,
    SUM(CAST(payers_d7 AS INT)) AS total_payers_d7,

    SUM(ad_revenue_d7_usd) AS ad_revenue_d7,
    SUM(iap_revenue_d7_usd) AS iap_revenue_d7,
    SUM(total_revenue_d7_usd) AS total_revenue_d7,
    SUM(total_revenue_d30_usd) AS total_revenue_d30,

    ROUND(
        SUM(CAST(clicks AS FLOAT)) /
        NULLIF(SUM(impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(spend_usd) /
        NULLIF(SUM(installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(registrations AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS registration_rate_pct,

    ROUND(
        SUM(CAST(tutorial_completions AS FLOAT)) /
        NULLIF(SUM(registrations), 0) * 100, 2
    ) AS tutorial_completion_rate_pct,

    ROUND(
        SUM(CAST(retained_d1 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS d1_retention_pct,

    ROUND(
        SUM(CAST(retained_d7 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(CAST(payers_d7 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS payer_conversion_pct,

    ROUND(
        SUM(total_revenue_d7_usd) /
        NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d7_pct,

    ROUND(
        SUM(total_revenue_d30_usd) /
        NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d30_pct

FROM dbo.daily_campaign_creative;

--NovaPlay thu hút được gần 23.000 lượt cài đặt với CPI $1.76, nhưng khả năng giữ chân và tạo doanh thu của người chơi còn thấp. Đặc biệt, D7 Retention chỉ đạt 9.48%, trong khi ROAS D30 mới đạt 8.72%. Vấn đề không chỉ nằm ở việc thu hút người chơi mà còn ở khả năng duy trì tương tác và chuyển đổi họ thành nguồn doanh thu.

--- 2. Channel Performance – So sánh hiệu quả các kênh quảng cáo.
SELECT
    channel,

    SUM(spend_usd) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(installs) AS total_installs,

    SUM(total_revenue_d7_usd) AS revenue_d7,
    SUM(total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(CAST(clicks AS FLOAT)) /
        NULLIF(SUM(impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(spend_usd) /
        NULLIF(SUM(installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(retained_d7 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(total_revenue_d7_usd) /
        NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d7_pct,

    ROUND(
        SUM(total_revenue_d30_usd) /
        NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d30_pct

FROM dbo.daily_campaign_creative
GROUP BY channel
ORDER BY total_spend DESC;

--- Unity Ads: Thu hút nhiều người chơi nhất, CPI thấp nhất và ROAS D30 cao nhất. Đây là kênh nổi bật về hiệu quả acquisition và doanh thu tương đối.
--- ironSource: Có D7 Retention 11.46% và ROAS D30 10.27%, thể hiện sự cân bằng tương đối tốt giữa chi phí, chất lượng người chơi và doanh thu.
--- Google App Campaigns: D7 Retention cao nhất (12.82%), nhưng CPI cũng cao nhất ($2.25). Có lợi thế về chất lượng người chơi nhưng chi phí acquisition cần được theo dõi.
--- Meta Ads: Hiệu quả ở mức trung bình, chưa nổi bật về retention hay ROAS.
--- TikTok Ads: D7 Retention thấp nhất (4.55%) và ROAS D30 thấp nhất (5.90%), cần xem xét chất lượng người chơi và hiệu quả creative.
--> Hiệu quả giữa các kênh có sự khác biệt rõ rệt. Unity Ads nổi bật về khả năng thu hút người chơi với chi phí thấp, Google App Campaigns nổi bật về chất lượng người chơi, còn ironSource cân bằng giữa hai yếu tố. Do đó, NovaPlay không nên đánh giá kênh chỉ dựa trên CPI mà
--- cần kết hợp cả chi phí acquisition và giá trị người chơi sau cài đặt.

--- 3. Campaign Performance – Đánh giá hiệu quả từng chiến dịch.
SELECT
    channel,
    campaign_id,

    SUM(spend_usd) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(installs) AS total_installs,

    SUM(total_revenue_d7_usd) AS revenue_d7,
    SUM(total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(CAST(clicks AS FLOAT)) /
        NULLIF(SUM(impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(CAST(installs AS FLOAT)) /
        NULLIF(SUM(clicks), 0) * 100, 2
    ) AS click_to_install_cvr_pct,

    ROUND(
        SUM(spend_usd) /
        NULLIF(SUM(installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(total_revenue_d7_usd) /
        NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d7_pct,

    ROUND(
        SUM(total_revenue_d30_usd) /
        NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d30_pct

FROM dbo.daily_campaign_creative
GROUP BY
    channel,
    campaign_id
ORDER BY total_spend DESC;
--- Chiến dịch UN_C02 đạt ROAS D30 cao nhất trong các campaign, ở mức 12,20%, với CPI $1,38.
--- UN_C03 thu hút nhiều lượt cài đặt nhất (1.808) và đạt ROAS D30 11,65%.
--- GO_C01 đạt doanh thu D30 cao nhất ($369,48), ROAS D30 11,17%.
--- TI_C03 có ROAS D30 thấp nhất, chỉ 4,41%.

--- 4. Funnel Analysis – Phân tích phễu từ Impression đến Tutorial Completion. 
SELECT
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(installs) AS total_installs,
    SUM(registrations) AS total_registrations,
    SUM(tutorial_completions) AS total_tutorial_completions,

    -- Impression → Click
    ROUND(
        SUM(CAST(clicks AS FLOAT)) /
        NULLIF(SUM(impressions), 0) * 100, 2
    ) AS impression_to_click_pct,

    -- Click → Install
    ROUND(
        SUM(CAST(installs AS FLOAT)) /
        NULLIF(SUM(clicks), 0) * 100, 2
    ) AS click_to_install_pct,

    -- Install → Registration
    ROUND(
        SUM(CAST(registrations AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS install_to_registration_pct,

    -- Registration → Tutorial Completion
    ROUND(
        SUM(CAST(tutorial_completions AS FLOAT)) /
        NULLIF(SUM(registrations), 0) * 100, 2
    ) AS registration_to_tutorial_pct,

    -- Impression → Tutorial Completion
    ROUND(
        SUM(CAST(tutorial_completions AS FLOAT)) /
        NULLIF(SUM(impressions), 0) * 100, 4
    ) AS overall_conversion_pct

FROM dbo.daily_campaign_creative;
--- CTR đạt 1,78%, cho thấy tỷ lệ người dùng nhấp vào quảng cáo còn hạn chế.
--- Click-to-Install CVR đạt 21,20%.
--- Install-to-Registration đạt 79,88%, cho thấy phần lớn người cài đặt đã hoàn thành đăng ký.
--- Registration-to-Tutorial Completion chỉ đạt 61,76%, tương ứng 6.997 lượt đăng ký không hoàn thành hướng dẫn ban đầu.
----1. Giai đoạn thu hút: Tỷ lệ Impression → Click thấp, cần thử nghiệm thêm Hook, Angle và Format quảng cáo.
--2. Giai đoạn onboarding: 38.24% người đăng ký không hoàn thành Tutorial, cần đánh giá lại trải nghiệm hướng dẫn ban đầu.

--- 5. Retention & Monetization – Đánh giá chất lượng người chơi và khả năng tạo doanh thu.

SELECT
    channel,

    SUM(installs) AS total_installs,
    SUM(retained_d1) AS retained_d1,
    SUM(retained_d7) AS retained_d7,
    SUM(CAST(payers_d7 AS INT)) AS payers_d7,

    SUM(ad_revenue_d7_usd) AS ad_revenue_d7,
    SUM(iap_revenue_d7_usd) AS iap_revenue_d7,
    SUM(total_revenue_d7_usd) AS total_revenue_d7,
    SUM(total_revenue_d30_usd) AS total_revenue_d30,

    ROUND(
        SUM(CAST(retained_d1 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS d1_retention_pct,

    ROUND(
        SUM(CAST(retained_d7 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(CAST(payers_d7 AS FLOAT)) /
        NULLIF(SUM(installs), 0) * 100, 2
    ) AS payer_conversion_pct,

    ROUND(
        SUM(iap_revenue_d7_usd) /
        NULLIF(SUM(CAST(payers_d7 AS FLOAT)), 0), 2
    ) AS arppu_d7,

    ROUND(
        SUM(total_revenue_d7_usd) /
        NULLIF(SUM(installs), 0), 4
    ) AS revenue_per_install_d7,

    ROUND(
        SUM(total_revenue_d30_usd) /
        NULLIF(SUM(installs), 0), 4
    ) AS revenue_per_install_d30

FROM dbo.daily_campaign_creative
GROUP BY channel
ORDER BY revenue_per_install_d30 DESC;

--- Google App Campaigns dẫn đầu về D7 Retention (12,82%) và Revenue per Install D30 ($0,2039).
--- ironSource đứng thứ hai về D7 Retention (11,46%) và Revenue per Install D30 ($0,1758).
--- Unity Ads có quy mô installs lớn nhất nhưng Revenue per Install D30 chỉ đạt $0,1484.
--- TikTok Ads có Revenue per Install D30 thấp nhất, chỉ $0,0937.
--Google và ironSource mang lại nhóm người chơi có chất lượng tốt hơn xét theo khả năng duy trì tương tác và doanh thu trên mỗi lượt cài đặt. NovaPlay cần đánh giá hiệu quả acquisition dựa trên giá trị sau cài đặt, thay vì chỉ tập trung vào số lượng installs.


--- 6. Creative Analysis – Phân tích hiệu quả Hook, Angle và Format quảng cáo.

SELECT
    d.channel,
    d.creative_id,
    m.angle,
    m.hook,
    m.format,
    m.video_length_sec,

    SUM(d.spend_usd) AS total_spend,
    SUM(d.impressions) AS total_impressions,
    SUM(d.clicks) AS total_clicks,
    SUM(d.installs) AS total_installs,
    SUM(d.retained_d7) AS retained_d7,
    SUM(CAST(d.payers_d7 AS INT)) AS payers_d7,
    SUM(d.total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(CAST(d.clicks AS FLOAT)) /
        NULLIF(SUM(d.impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(CAST(d.installs AS FLOAT)) /
        NULLIF(SUM(d.clicks), 0) * 100, 2
    ) AS click_to_install_cvr_pct,

    ROUND(
        SUM(d.spend_usd) /
        NULLIF(SUM(d.installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(d.retained_d7 AS FLOAT)) /
        NULLIF(SUM(d.installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(d.total_revenue_d30_usd) /
        NULLIF(SUM(d.spend_usd), 0) * 100, 2
    ) AS roas_d30_pct

FROM dbo.daily_campaign_creative d
LEFT JOIN dbo.creative_metadata m
    ON d.creative_id = m.creative_id

GROUP BY
    d.channel,
    d.creative_id,
    m.angle,
    m.hook,
    m.format,
    m.video_length_sec

ORDER BY roas_d30_pct DESC;


--- 7. Trend Analysis – Theo dõi xu hướng hiệu quả Marketing theo thời gian.
SELECT
    m.angle,
    m.hook,

    COUNT(DISTINCT d.creative_id) AS total_creatives,

    SUM(d.spend_usd) AS total_spend,
    SUM(d.impressions) AS total_impressions,
    SUM(d.clicks) AS total_clicks,
    SUM(d.installs) AS total_installs,
    SUM(d.retained_d7) AS retained_d7,
    SUM(CAST(d.payers_d7 AS INT)) AS payers_d7,
    SUM(d.total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(CAST(d.clicks AS FLOAT)) /
        NULLIF(SUM(d.impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(CAST(d.installs AS FLOAT)) /
        NULLIF(SUM(d.clicks), 0) * 100, 2
    ) AS click_to_install_cvr_pct,

    ROUND(
        SUM(d.spend_usd) /
        NULLIF(SUM(d.installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(d.retained_d7 AS FLOAT)) /
        NULLIF(SUM(d.installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(CAST(d.payers_d7 AS FLOAT)) /
        NULLIF(SUM(d.installs), 0) * 100, 2
    ) AS payer_conversion_pct,

    ROUND(
        SUM(d.total_revenue_d30_usd) /
        NULLIF(SUM(d.spend_usd), 0) * 100, 2
    ) AS roas_d30_pct,

    ROUND(
        SUM(d.total_revenue_d30_usd) /
        NULLIF(SUM(d.installs), 0), 4
    ) AS revenue_per_install_d30

FROM dbo.daily_campaign_creative d
LEFT JOIN dbo.creative_metadata m
    ON d.creative_id = m.creative_id

GROUP BY
    m.angle,
    m.hook

ORDER BY roas_d30_pct DESC;

--- CPI tăng từ $1,57 lên $2,29 giữa tuần đầu và tuần cuối kỳ, tương đương tăng khoảng 45,9%.
--- CTR giảm từ 1,95% xuống 1,42%.
--- D7 Retention giảm từ 11,26% ở tuần 05/01 xuống 6,73% ở tuần 23/03.
--- ROAS D30 giảm từ mức cao nhất 12,43% xuống 4,80% ở tuần 23/03.
--Hiệu quả Marketing suy giảm theo thời gian trên cả ba khía cạnh: khả năng thu hút, chi phí acquisition và chất lượng người chơi. Đây có thể là dấu hiệu cho thấy Creative đang mất dần sức hút, đồng thời chất lượng traffic và trải nghiệm sau cài đặt cần được đánh giá lại.


-- Format & Video Length Analysis
SELECT
    m.format,
    m.video_length_sec,
    COUNT(DISTINCT d.creative_id) AS total_creatives,
    SUM(d.spend_usd) AS total_spend,
    SUM(d.impressions) AS total_impressions,
    SUM(d.clicks) AS total_clicks,
    SUM(d.installs) AS total_installs,
    SUM(d.retained_d7) AS retained_d7,
    SUM(d.total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(CAST(d.clicks AS FLOAT))
        / NULLIF(SUM(d.impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(CAST(d.installs AS FLOAT))
        / NULLIF(SUM(d.clicks), 0) * 100, 2
    ) AS click_to_install_cvr_pct,

    ROUND(
        SUM(d.spend_usd)
        / NULLIF(SUM(d.installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(d.retained_d7 AS FLOAT))
        / NULLIF(SUM(d.installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(d.total_revenue_d30_usd)
        / NULLIF(SUM(d.spend_usd), 0) * 100, 2
    ) AS roas_d30_pct,

    ROUND(
        SUM(d.total_revenue_d30_usd)
        / NULLIF(SUM(d.installs), 0), 4
    ) AS revenue_per_install_d30

FROM dbo.daily_campaign_creative d
LEFT JOIN dbo.creative_metadata m
    ON d.creative_id = m.creative_id

GROUP BY
    m.format,
    m.video_length_sec

ORDER BY
    roas_d30_pct DESC;

    --- Static đạt ROAS D30 cao nhất (9,87%), CPI thấp nhất ($1,60) và D7 Retention cao nhất (10,36%).
--- Video 30 giây mang lại số installs lớn nhất (7.476) nhưng hiệu quả chi phí thấp hơn Static.
--- Video 15 giây có CPI cao nhất ($1,90) và ROAS D30 thấp nhất (8,06%).

    SELECT
    DATEADD(
        WEEK,
        DATEDIFF(WEEK, 0, install_date),
        0
    ) AS week_start,

    SUM(spend_usd) AS total_spend,
    SUM(impressions) AS total_impressions,
    SUM(clicks) AS total_clicks,
    SUM(installs) AS total_installs,
    SUM(retained_d7) AS retained_d7,
    SUM(total_revenue_d7_usd) AS revenue_d7,
    SUM(total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(spend_usd) / NULLIF(SUM(installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(clicks AS FLOAT))
        / NULLIF(SUM(impressions), 0) * 100, 2
    ) AS ctr_pct,

    ROUND(
        SUM(CAST(retained_d7 AS FLOAT))
        / NULLIF(SUM(installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(total_revenue_d30_usd)
        / NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d30_pct

FROM dbo.daily_campaign_creative

GROUP BY
    DATEADD(
        WEEK,
        DATEDIFF(WEEK, 0, install_date),
        0
    )

ORDER BY
    week_start;

--- 8. Budget Allocation – Đề xuất phân bổ ngân sách quảng cáo.

SELECT
    channel,
    SUM(spend_usd) AS total_spend,
    SUM(installs) AS total_installs,
    SUM(retained_d7) AS retained_d7,
    SUM(total_revenue_d30_usd) AS revenue_d30,

    ROUND(
        SUM(spend_usd) / NULLIF(SUM(installs), 0), 2
    ) AS cpi,

    ROUND(
        SUM(CAST(retained_d7 AS FLOAT))
        / NULLIF(SUM(installs), 0) * 100, 2
    ) AS d7_retention_pct,

    ROUND(
        SUM(total_revenue_d30_usd)
        / NULLIF(SUM(installs), 0), 4
    ) AS revenue_per_install_d30,

    ROUND(
        SUM(total_revenue_d30_usd)
        / NULLIF(SUM(spend_usd), 0) * 100, 2
    ) AS roas_d30_pct,

    ROUND(
        SUM(spend_usd) /
        NULLIF(
            (SELECT SUM(spend_usd)
             FROM dbo.daily_campaign_creative), 0
        ) * 100, 2
    ) AS budget_share_pct

FROM dbo.daily_campaign_creative
GROUP BY channel
ORDER BY roas_d30_pct DESC;