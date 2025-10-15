# Ứng dụng Web Tìm kiếm Sản phẩm (Search Product Web) tích hợp Trí tuệ Nhân tạo
# 1. Giới thiệu
# Dự án "Xây dựng Ứng dụng Web Tìm kiếm Sản phẩm (Search Product Web) tích hợp Trí tuệ Nhân tạo" tập trung vào việc xây dựng một hệ thống tìm kiếm đa phương thức (multimodal) tiên tiến. Hệ thống này cho phép người dùng tìm kiếm sản phẩm không chỉ bằng từ khóa mà còn bằng cách tải lên hình ảnh, mang lại trải nghiệm tìm kiếm thông minh, hiện đại và giải quyết những hạn chế của phương pháp tìm kiếm truyền thống.

# 2. Tính năng chính
# Chức năng dành cho Người dùng (User) Tìm kiếm bằng từ khóa: Người dùng có thể nhập từ khóa để tìm kiếm sản phẩm. Hệ thống sử dụng Elasticsearch để cho ra kết quả nhanh và có độ liên quan cao, đồng thời hỗ trợ gợi ý tự động (autocomplete).

# Tìm kiếm bằng hình ảnh: Người dùng có thể tải lên một hình ảnh để tìm kiếm các sản phẩm tương tự về mặt thị giác. Chức năng này được xây dựng dựa trên mô hình AI CLIP và thư viện FAISS để đảm bảo độ chính xác.

# Quản lý lịch sử tìm kiếm: Hệ thống tự động lưu lại các truy vấn tìm kiếm của người dùng, cho phép họ xem lại và xóa lịch sử khi cần.

# Gợi ý sản phẩm: Dựa trên lịch sử tìm kiếm và các sản phẩm đã xem, hệ thống sẽ gợi ý các sản phẩm tương tự hoặc phổ biến.

# Chức năng dành cho Quản trị viên (Admin)

# Đăng nhập: Admin có tài khoản riêng để truy cập vào trang quản trị.

# Quản lý sản phẩm: Admin có đầy đủ quyền thêm, sửa, xóa sản phẩm. Khi một sản phẩm được thêm mới hoặc cập nhật, hệ thống sẽ tự động đồng bộ dữ liệu vào MySQL, FAISS (cho hình ảnh) và Elasticsearch (cho văn bản).

# Quản lý lịch sử tìm kiếm: Xem và lọc lịch sử tìm kiếm của người dùng theo nhiều tiêu chí khác nhau.

# Thống kê & Báo cáo: Hệ thống cung cấp các biểu đồ thống kê về sản phẩm được tìm nhiều nhất, khung giờ tìm kiếm cao điểm và người dùng hoạt động tích cực nhất.

# 3 Công nghệ sử dụng
# Backend (Spring Boot (Java)) : Xây dựng RESTful API để xử lý logic nghiệp vụ, quản lý sản phẩm và giao tiếp với CSDL cũng như AI Service.

# Frontend (React (JavaScript)): Xây dựng giao diện người dùng theo mô hình Single Page Application (SPA), xử lý việc tải ảnh và hiển thị kết quả tìm kiếm.

# Cơ sở dữ liệu (MySQL): Lưu trữ thông tin chi tiết về sản phẩm, danh mục và lịch sử tìm kiếm của người dùng.

# AI Service (Python (CLIP, FAISS)): Chứa mô hình AI để tạo vector đặc trưng từ hình ảnh/văn bản và sử dụng thư viện FAISS để tìm kiếm tương đồng tốc độ cao.

# 4. Kiến trúc hệ thống
# Hệ thống được thiết kế theo kiến trúc Microservices, bao gồm 3 thành phần chính hoạt động độc lập:
# Frontend (React): Giao diện người dùng.
# Backend (Spring Boot): Máy chủ xử lý logic.
# AI Service (Python): Dịch vụ xử lý các tác vụ trí tuệ nhân tạo.
# Kiến trúc này giúp hệ thống dễ dàng bảo trì, nâng cấp và mở rộng từng thành phần mà không gây ảnh hưởng đến các thành phần khác

# 5. Hướng dẫn cài đặt và triển khai
# Để chạy dự án trên máy cục bộ, bạn cần cài đặt các công cụ sau:
# 1. Yêu cầu chung
# - Git: Để clone mã nguồn. 
# - Node.js và npm/yarn: Môi trường chạy Frontend.
# - JDK 11+ và Maven: Môi trường chạy Backend
# - Python 3.8+ và pip: Môi trường chạy AI Service.
# - Docker và Docker Compose: Dùng để chạy Elasticsearch, Redis và MySQL một cách nhanh chóng.
# 2. Cài đặt và Khởi chạy
# Bash chạy: git clone https://github.com/CNTTATTT-Admin/miniproject_Quyen.git cd miniproject_Quyen
# Bước 2: Chạy các services nền bằng câu lệnh Docker (CMD)
#  Mở Command Prompt (CMD) hoặc PowerShell và chạy lần lượt các lệnh sau để cài đặt và khởi chạy Elasticsearch và Redis.
# Chạy Elasticsearch: docker run -d --name elasticsearch -p 9200:9200 -p 9300:9300 -e "discovery.type=single-node" -e "ES_JAVA_OPTS=-Xms512m -Xmx512m" docker.elastic.co/elasticsearch/elasticsearch:7.17.5
# Chạy Redis: docker run -d --name redis -p 6379:6379 redis:6.2-alpine

