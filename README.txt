CHRISTMAS TREE 3D — WEBSITE GIÁNG SINH

XEM THỬ:
- Mở index.html qua một local server hoặc đưa lên GitHub Pages.
- Vì Three.js được tải từ CDN, cần kết nối Internet.
- Font Be Vietnam Pro và Cormorant Garamond cũng tải từ Google Fonts.
- Không nên mở trực tiếp bằng file:// nếu trình duyệt chặn JavaScript module.

ĐƯA LÊN GITHUB PAGES:
1. Tạo repository mới.
2. Upload index.html lên thư mục gốc.
3. Settings > Pages > Deploy from a branch > main > /(root) > Save.
4. Mở URL GitHub Pages được cung cấp.

BẬT LƯU LỜI NHẮN TRỰC TUYẾN:
Project URL và publishable key đã được điền sẵn cho project của bạn.
1. Mở Supabase > SQL Editor và chạy toàn bộ schema.sql (bắt buộc để tạo bảng wishes và chính sách RLS).
2. Sau khi chạy SQL thành công, upload index.html lên GitHub Pages.
3. Không bao giờ đưa secret key hoặc service_role key vào website.
4. Nếu sau này rotate publishable key, cập nhật hằng SUPABASE_ANON_KEY trong index.html.

XEM LỜI NHẮN:
Đăng nhập Supabase > Table Editor > wishes. Policy RLS trong schema chỉ cho phép khách INSERT; không cấp quyền SELECT công khai.

GHI CHÚ:
- Cây 3D dùng Three.js qua CDN, được căn giữa bằng canvas responsive và camera lookAt; có thể xoay nhẹ theo con trỏ.
- Header luôn nằm trong luồng bố cục phía trên canvas; canvas có chiều cao riêng cho desktop và điện thoại.
- Font tiêu đề dùng Cormorant Garamond; toàn bộ tiếng Việt dùng Be Vietnam Pro để hiển thị dấu chính xác.
- Hiện tại hộp quà được thêm sau khi gửi thành công; dữ liệu cũ vẫn có trong Supabase nhưng chưa tự tải lại thành hộp quà khi refresh. Có thể bổ sung trang quản trị riêng và cơ chế tải danh sách bằng xác thực chủ sở hữu.
- Form có giới hạn độ dài cơ bản nhưng chưa có CAPTCHA/chống spam nâng cao.
- Ẩn tên trên form không đồng nghĩa ẩn danh tuyệt đối khỏi metadata kỹ thuật của nhà cung cấp.
