# Mobile-Game-UA-Analytics
Mobile Game User Acquisition &amp; Advertising Performance Analysis using SQL and Power BI.  

1. Business Context
NovaPlay Studio
NovaPlay Studio là doanh nghiệp giả định hoạt động trong lĩnh vực phát triển và phát hành game trên nền tảng di động, tập trung vào dòng Casual Puzzle Game – trò chơi giải đố có luật chơi đơn giản, dễ tiếp cận và phù hợp với những phiên chơi ngắn.
Doanh nghiệp phát triển sản phẩm theo mô hình Free-to-Play (F2P), cho phép người dùng tải và chơi game miễn phí, đồng thời tạo doanh thu thông qua hai nguồn chính:
- In-app Advertising: Doanh thu từ quảng cáo hiển thị trong game.
- In-app Purchase (IAP): Doanh thu từ người chơi mua vật phẩm, gói nâng cấp hoặc tính năng trong ứng dụng.
Để mở rộng lượng người chơi, NovaPlay triển khai quảng cáo trả phí trên nhiều nền tảng. Mỗi kênh bao gồm nhiều chiến dịch, sử dụng các mẫu quảng cáo (Creative) với nội dung và định dạng khác nhau.
Target Audience
Dựa trên đặc điểm sản phẩm, dự án giả định ba nhóm người chơi chính:

- Người chơi giải trí thường xuyên: Thích game đơn giản, dễ tiếp cận, có thể chơi nhiều phiên ngắn trong ngày.
- Người chơi tranh thủ thời gian: Chơi khi nghỉ ngơi, chờ đợi hoặc di chuyển; ưu tiên trải nghiệm nhanh và thao tác đơn giản.
- Người chơi thích thử thách: Quan tâm đến việc vượt màn, đạt điểm cao và mở khóa nội dung mới; có tiềm năng gắn bó lâu dài.

Business Problem: Trong thị trường game mobile có mức độ cạnh tranh cao, doanh nghiệp phải liên tục đầu tư Marketing để thu hút người chơi mới và duy trì tăng trưởng. Tuy nhiên, nguồn lực Marketing có hạn, trong khi chi phí thu hút người dùng tạo áp lực lên hiệu quả kinh doanh.

NovaPlay cần xác định:
- Ngân sách Marketing đang được sử dụng hiệu quả ở đâu?
- Kênh và chiến dịch nào mang lại nhiều lượt cài đặt với chi phí hợp lý?
- Người chơi đến từ các nguồn quảng cáo có tiếp tục trải nghiệm và tạo ra doanh thu không?
- Những nội dung và định dạng Creative nào có tiềm năng cải thiện hiệu quả quảng cáo?

Key Business Question: Làm thế nào để NovaPlay thu hút người chơi mới và mở rộng quy mô người dùng, đồng thời đảm bảo hiệu quả đầu tư Marketing và khả năng tạo doanh thu?

Project Objectives: Phân tích dữ liệu quảng cáo, hành vi người chơi và doanh thu nhằm:
- Đánh giá hiệu quả đầu tư và hoạt động User Acquisition giữa các kênh.
- Xác định Campaign và Creative có hiệu suất nổi bật.
- Đánh giá chất lượng người chơi thông qua Funnel, Retention và Revenue.
- Nhận diện cơ hội tối ưu ngân sách và phát triển Creative.
- Đề xuất định hướng cải thiện hiệu quả đầu tư Marketing.

2. Data
Dataset Overview
Bộ dữ liệu mô phỏng hoạt động quảng cáo và thu hút người chơi của một game giải đố trên thiết bị di động trong 90 ngày (01/01/2026 – 31/03/2026), được tạo bằng Python.
- daily_performance.csv: 4,050 bản ghi hiệu suất quảng cáo và người dùng theo ngày, Channel, Campaign, Creative, Country và Platform.
- creative_metadata.csv: Thông tin 45 Creative, bao gồm Campaign, Angle, Hook, Format, Video Length và Creative Concept.
- creative_summary.csv: Bảng tổng hợp hiệu suất Creative với các chỉ số CTR, CVR, CPI, IPM, Retention và ROAS.

Data Scope
05 paid acquisition channels: Meta Ads, TikTok Ads, Google App Campaigns, Unity Ads và ironSource.
15 advertising campaigns.
45 advertising creatives.
90 days: January 1 – March 31, 2026.
02 platforms: Android và iOS.
05 countries: US, UK, CA, AU và DE.

Các nhóm chỉ số được sử dụng:
Advertising: Impressions, Clicks, Installs, Spend.
Conversion: Registrations, Tutorial Completions.
Retention: D1 Retention, D7 Retention.
Monetization: Advertising Revenue, IAP Revenue, Total Revenue D7 và D30.

Data Limitations
- Toàn bộ dữ liệu được tạo bằng phương pháp mô phỏng, không đại diện cho kết quả kinh doanh thực tế.
- Dữ liệu được tổng hợp theo ngày và nhóm đối tượng, không phải dữ liệu chi tiết từng người chơi.
- Doanh thu D30 là dữ liệu mô phỏng, không phải doanh thu thực tế đã quan sát.
- Attribution được giả định đã thực hiện; không có dữ liệu thô về hành trình riêng của từng người dùng.
- Creative Analysis chỉ nhận diện xu hướng và mối liên hệ, chưa đủ cơ sở khẳng định quan hệ nhân quả nếu không có A/B Testing có kiểm soát.

3. Analysis Approach
Dự án sử dụng SQL để tổng hợp, phân tích và đánh giá hiệu quả hoạt động User Acquisition.
- Business Overview: Tổng quan quy mô đầu tư và kết quả UA.
- Channel Performance: So sánh hiệu quả giữa các kênh quảng cáo.
- Campaign Performance: Xác định Campaign có hiệu quả nổi bật và kém hiệu quả.
- Funnel Analysis: Phân tích hành trình từ Impression đến Tutorial Completion.
- Retention & Monetization: Đánh giá chất lượng người chơi và doanh thu sau cài đặt.
- Creative Analysis: Phân tích hiệu quả từng Creative, Hook, Angle và Format.
- Trend Analysis: Theo dõi biến động hiệu quả Marketing theo thời gian.
- Budget Allocation: Xác định cơ hội phân bổ lại ngân sách.

4. Key Findings

4.1. Overall Marketing Performance
- Tổng chi phí quảng cáo đạt $40,206.58, thu hút 22,907 lượt cài đặt.
- CPI trung bình đạt $1.76.
- ROAS D7 đạt 5.82%, trong khi ROAS D30 đạt 8.72%.
- Hiệu quả doanh thu chưa tương xứng với chi phí đầu tư quảng cáo.
4.2. Channel Performance
- Unity Ads dẫn đầu về số lượt cài đặt, có CPI thấp nhất và ROAS D30 cao nhất.
- Google App Campaigns có D7 Retention và Revenue per Install cao nhất.
- ironSource có hiệu quả tương đối cân bằng giữa chi phí acquisition và khả năng duy trì người chơi.
- TikTok Ads có D7 Retention và ROAS D30 thấp nhất.
4.3. Campaign Performance
- Hiệu quả giữa các Campaign trong cùng một Channel có sự khác biệt đáng kể.
- UN_C02 và UN_C03 nổi bật về hiệu quả acquisition và ROAS D30.
- GO_C01 có tổng doanh thu D30 cao nhất trong các Campaign.
- TI_C03 có ROAS D30 thấp nhất.
4.4. Funnel Analysis
- Tỷ lệ Install → Registration đạt 79.88%.
- Tỷ lệ Registration → Tutorial Completion đạt 61.76%.
- Có 6,997 lượt đăng ký chưa hoàn thành Tutorial.
4.5. Retention & Monetization
- D7 Retention toàn bộ người chơi đạt 9.48%.
- Google App Campaigns có D7 Retention cao nhất, trong khi TikTok Ads thấp nhất.
- Revenue per Install D30 có sự khác biệt giữa các nguồn acquisition, cho thấy khả năng tạo doanh thu của người chơi không đồng đều.
4.6. Creative Performance
- Hiệu quả Creative khác nhau ngay cả trong cùng một Campaign.
- GO_C01_CR03 có ROAS D30 cao nhất trong nhóm Creative được phân tích, đạt 17.12%.
- Social Proof – "Your next favorite puzzle" có ROAS D30 cao nhất trong các tổ hợp Hook – Angle.
- Progression – "Unlock the legendary hero" có Revenue per Install D30 cao nhất trong các tổ hợp được so sánh.
4.7. Format & Video Length
- Static có CPI thấp nhất, D7 Retention và ROAS D30 cao nhất trong các định dạng được phân tích.
- Video 30 giây mang lại tổng lượt cài đặt lớn nhất.
- Video 15 giây có hiệu quả tương đối thấp hơn các Format còn lại.
4.8. Performance Trends
- CPI tăng từ $1.57 lên $2.29 trong giai đoạn đầu và cuối kỳ được so sánh.
- CTR giảm từ khoảng 1.95% xuống 1.42%.
- D7 Retention và ROAS D30 cũng có xu hướng suy giảm.
- Hiệu quả acquisition và chất lượng người chơi có dấu hiệu yếu đi theo thời gian.
4.9. Budget Allocation
- Unity Ads và ironSource có hiệu quả tương đối tốt về CPI và ROAS.
- Google App Campaigns có lợi thế về Retention và Revenue per Install.
- TikTok Ads có hiệu quả doanh thu thấp nhất.
- Không có kênh nào đạt ROAS D30 trên 100%.

6. Recommendations
6.1. Optimize Acquisition Channel Mix
- Ưu tiên thử nghiệm mở rộng Unity Ads và ironSource.
- Duy trì Google App Campaigns để khai thác nhóm người chơi có Retention và Revenue per Install cao.
- Rà soát chất lượng Creative và traffic của TikTok Ads.
- Thử nghiệm cơ cấu ngân sách mới: Unity 25%, ironSource 25%, Google 25%, Meta 15%, TikTok 10%.
6.2. Optimize Campaign & Creative Performance
- Ưu tiên thử nghiệm mở rộng các Campaign UN_C02, UN_C03 và GO_C01.
- Rà soát những Campaign có ROAS thấp, đặc biệt TI_C03.
- Phát triển thêm Creative theo hai hướng Social Proof và Progression.
- Tiếp tục thử nghiệm Static và Video 30 giây.
- Sử dụng A/B Testing để kiểm chứng hiệu quả của Hook, Angle và Format trước khi nhân rộng.
6.3. Improve Onboarding & Player Retention
- Rà soát và đơn giản hóa các bước Tutorial.
- Cải thiện trải nghiệm ở những màn chơi đầu tiên.
- Thử nghiệm Daily Rewards, nhiệm vụ hằng ngày và phần thưởng đăng nhập.
- Theo dõi Tutorial Completion, D1 Retention và D7 Retention để đánh giá hiệu quả cải thiện.
6.4. Improve Monetization Performance
- Theo dõi đồng thời Retention, Revenue per Install và ROAS.
- Phân tích riêng doanh thu từ In-app Advertising và In-app Purchase.
- Thử nghiệm tối ưu vị trí và tần suất quảng cáo trong game.
- Đánh giá các gói mua hàng và cơ chế khuyến khích IAP.
- Tập trung cải thiện giá trị người chơi thay vì chỉ mở rộng số lượng lượt cài đặt.
6.5. Establish Performance Monitoring & Budget Control
- Theo dõi CPI, CTR, Retention, Revenue per Install và ROAS theo tuần.
- Thiết lập ngưỡng đánh giá cho từng Channel và Campaign.
- Phát hiện sớm những chiến dịch có chi phí tăng nhưng chất lượng người chơi suy giảm.
- Chỉ mở rộng ngân sách khi các thử nghiệm cho thấy hiệu quả doanh thu được cải thiện ổn định.

7. Tools & Technologies
- Python: Synthetic dataset generation.
- SQL Server: Data querying, aggregation and performance analysis.
- Power BI: Data visualization and dashboard development.

8. Project Structure
User-Acquisition-Performance-Analysis/
│
├── data/
│   ├── daily_performance.csv
│   ├── creative_metadata.csv
│   ├── creative_summary.csv
│   └── data_dictionary.csv
│
├── sql/
│   ├── 01_business_overview.sql
│   ├── 02_channel_performance.sql
│   ├── 03_campaign_performance.sql
│   ├── 04_funnel_analysis.sql
│   ├── 05_retention_monetization.sql
│   ├── 06_creative_analysis.sql
│   ├── 07_hook_angle_analysis.sql
│   ├── 08_format_analysis.sql
│   ├── 09_trend_analysis.sql
│   └── 10_budget_allocation.sql
│
└── dashboard/
Project structure is illustrative and should be updated to match the final repository.

## Live Power BI Dashboard
[View Interactive Dashboard]((https://app.powerbi.com/links/Mk7JSQF9tJ?ctid=e7572e92-7aee-4713-a3c4-ba64888ad45f&pbi_source=linkShare&bookmarkGuid=4d07740e-1ee9-4f3c-b9e0-f6756b7dd55a))

10. Conclusion
Dự án sử dụng SQL để phân tích hiệu quả User Acquisition từ cấp Channel, Campaign đến Creative, đồng thời đánh giá chất lượng người chơi thông qua Funnel, Retention và Monetization.
Kết quả cho thấy cơ hội cải thiện hiệu quả Marketing không chỉ nằm ở việc lựa chọn kênh quảng cáo mà còn ở việc tối ưu chiến dịch, phát triển Creative, cải thiện trải nghiệm người chơi và kiểm soát ngân sách dựa trên giá trị doanh thu.
Project Note: NovaPlay Studio and all datasets used in this project are fictional. The analysis is an independent portfolio project for learning and demonstrating Marketing Analytics skills.


