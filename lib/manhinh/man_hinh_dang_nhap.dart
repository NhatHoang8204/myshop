import 'package:flutter/material.dart';
import '../main.dart'; // Để gọi được ManHinhChinh
import 'man_hinh_dang_ky.dart'; // Để chuyển sang màn hình Đăng ký

class ManHinhDangNhap extends StatefulWidget {
  // Nhận hàm đổi màu từ main.dart
  final VoidCallback onDoiMau;
  const ManHinhDangNhap({super.key, required this.onDoiMau});

  @override
  State<ManHinhDangNhap> createState() => _ManHinhDangNhapState();
}

class _ManHinhDangNhapState extends State<ManHinhDangNhap> {
  // Các bộ điều khiển ô nhập liệu
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _matKhauController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Kiểm tra xem app đang ở chế độ tối hay sáng để chỉnh màu chữ cho hợp
    bool laMauToi = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // AppBar đơn giản cho màn hình đăng nhập
      appBar: AppBar(
        title: const Text("Đăng Nhập MyShop"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo ứng dụng
            Icon(
              Icons.shopping_cart_outlined,
              size: 100,
              color: laMauToi ? Colors.blueAccent : Colors.blue,
            ),
            const SizedBox(height: 10),
            const Text(
              "Chào mừng quay lại!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),

            // Ô nhập Email
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: "Email hoặc Số điện thoại",
                prefixIcon: const Icon(Icons.email),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Ô nhập Mật khẩu
            TextField(
              controller: _matKhauController,
              obscureText: true, // Ẩn mật khẩu
              decoration: InputDecoration(
                labelText: "Mật khẩu",
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Nút Đăng Nhập
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // Giả lập đăng nhập thành công
                  // Chuyển sang màn hình chính và truyền hàm onDoiMau đi tiếp
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ManHinhChinh(onDoiMau: widget.onDoiMau),
                    ),
                  );
                },
                child: const Text(
                  "ĐĂNG NHẬP",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Dòng chữ chuyển sang Đăng ký
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Bạn chưa có tài khoản? "),
                GestureDetector(
                  onTap: () {
                    // Chuyển sang màn hình Đăng Ký
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ManHinhDangKy(),
                      ),
                    );
                  },
                  child: const Text(
                    "Đăng ký ngay",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}