-- Thiết lập Database (Tùy chọn)
CREATE DATABASE IF NOT EXISTS personal_blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE personal_blog;

-- ==========================================
-- 1. BẢNG USERS (Quản lý Người dùng/Tác giả)
-- ==========================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    avatar_url VARCHAR(255),
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 2. BẢNG TAGS (Quản lý Nhãn/Phân loại)
-- ==========================================
CREATE TABLE tags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE, -- VD: "Research", "Design"
    slug VARCHAR(50) NOT NULL UNIQUE, -- VD: "research", "design"
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 3. BẢNG POSTS (Quản lý Bài viết)
-- ==========================================
CREATE TABLE posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    author_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    excerpt VARCHAR(500),             -- MỚI: Đoạn tóm tắt nội dung hiển thị ở danh sách
    content LONGTEXT NOT NULL,
    thumbnail_url VARCHAR(255),
    published_at DATETIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ==========================================
-- 4. BẢNG POST_TAGS (Bảng trung gian N-N)
-- ==========================================
CREATE TABLE post_tags (
    post_id INT NOT NULL,
    tag_id INT NOT NULL,
    PRIMARY KEY (post_id, tag_id),    -- Khóa chính kép đảm bảo không bị trùng lặp
    FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);


-- ==========================================
-- 5. BẢNG SUBSCRIBERS (Đăng ký Newsletter)
-- ==========================================
CREATE TABLE subscribers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    subscribed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 6. BẢNG ABOUT_INFO (Thông tin Giới thiệu)
-- ==========================================
CREATE TABLE about_info (
    id INT PRIMARY KEY DEFAULT 1,     -- Chỉ lưu 1 record duy nhất cho trang About
    title VARCHAR(255),
    content TEXT
);

-- Dùng cơ sở dữ liệu
USE personal_blog;

-- ==========================================
-- 1. Dữ liệu bảng USERS
-- ==========================================
INSERT INTO users (username, email, full_name, avatar_url, bio) 
VALUES 
('trilam_dev', 'lam.nguyen@example.com', 'Nguyễn Trí Lâm', 'https://example.com/avatars/lam.jpg', 'Software Engineering Student. Đam mê phát triển Full-stack, kiến trúc phần mềm và chia sẻ kiến thức công nghệ.');

-- ==========================================
-- 2. Dữ liệu bảng TAGS
-- ==========================================
INSERT INTO tags (name, slug) 
VALUES 
('Spring Boot', 'spring-boot'),
('ReactJS', 'reactjs'),
('Design Patterns', 'design-patterns'),
('UI/UX', 'ui-ux'),
('Project Management', 'project-management');

-- ==========================================
-- 3. Dữ liệu bảng POSTS
-- Lấy author_id = 1 (tương ứng với user vừa tạo ở trên)
-- ==========================================
INSERT INTO posts (author_id, title, slug, excerpt, content, thumbnail_url, published_at) 
VALUES 
(1, 'Xây dựng RESTful API chuẩn mực với Spring Boot', 'xay-dung-restful-api-spring-boot', 'Hướng dẫn chi tiết cách thiết lập kiến trúc, xử lý dữ liệu và tạo các endpoint mạnh mẽ với Spring Boot.', '<p>Trong bài viết này, chúng ta sẽ cùng tìm hiểu cách cấu hình một dự án Spring Boot từ đầu, cách tổ chức thư mục theo chuẩn MVC...</p>', 'https://example.com/images/spring-boot.jpg', '2026-06-25 09:00:00'),
(1, 'Tổng quan về Facade Design Pattern trong thực tế', 'tong-quan-facade-design-pattern', 'Facade Pattern giúp đơn giản hóa giao diện của các hệ thống phức tạp. Cùng tìm hiểu cách áp dụng nó vào dự án của bạn.', '<p>Khi làm việc với các hệ thống lớn, Microservices, việc giao tiếp với nhiều subsystem có thể gây khó khăn. Facade Pattern sinh ra để giải quyết vấn đề này...</p>', 'https://example.com/images/facade-pattern.jpg', '2026-06-26 14:30:00'),
(1, 'Checklist Manual Testing UI/UX cho Frontend Developer', 'checklist-manual-testing-ui-ux', 'Đừng để những lỗi giao diện nhỏ làm hỏng trải nghiệm người dùng. Đây là danh sách các mục cần kiểm tra trước khi deploy dự án.', '<p>Kiểm tra độ tương phản màu sắc, pixel-perfect alignment, và các trạng thái loading/error là vô cùng quan trọng đối với chất lượng dự án...</p>', 'https://example.com/images/ui-ux-testing.jpg', '2026-06-28 10:15:00');

-- ==========================================
-- 4. Dữ liệu bảng POST_TAGS (Bảng trung gian)
-- ==========================================
-- Bài 1 (Spring Boot) gắn tag "Spring Boot" (id=1)
-- Bài 2 (Facade Pattern) gắn tag "Design Patterns" (id=3)
-- Bài 3 (UI/UX) gắn tag "UI/UX" (id=4) và "ReactJS" (id=2)
INSERT INTO post_tags (post_id, tag_id) 
VALUES 
(1, 1),
(2, 3),
(3, 4),
(3, 2);

-- ==========================================
-- 5. Dữ liệu bảng SUBSCRIBERS
-- ==========================================
INSERT INTO subscribers (email, is_active) 
VALUES 
('reader01@gmail.com', true),
('dev_community@yahoo.com', true),
('student123@edu.vn', false); -- Mô phỏng một người đã ấn Unsubscribe

-- ==========================================
-- 6. Dữ liệu bảng ABOUT_INFO
-- ==========================================
INSERT INTO about_info (id, title, content) 
VALUES 
(1, 'Xin chào, tôi là Nguyễn Trí Lâm', '<p>Tôi hiện là sinh viên chuyên ngành Kỹ thuật Phần mềm. Blog này là nơi tôi ghi lại hành trình học tập, chia sẻ kinh nghiệm làm dự án Full-stack và thảo luận về các công nghệ mới nhất.</p>');