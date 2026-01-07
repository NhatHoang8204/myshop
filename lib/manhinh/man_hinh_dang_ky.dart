import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;

class ManHinhDangKy extends StatefulWidget {
  const ManHinhDangKy({super.key});

  @override
  State<ManHinhDangKy> createState() => _ManHinhDangKyState();
}

class _ManHinhDangKyState extends State<ManHinhDangKy> {
  // Khóa để quản lý và kiểm tra lỗi của toàn bộ Form
  final _formKey = GlobalKey<FormState>();
  
  // Các bộ điều khiển nội dung nhập
  final _tenController = TextEditingController();
  final _emailController = TextEditingController();
  final _matKhauController = TextEditingController();

  XFile? _anhDaChon;

  // Hàm chọn ảnh từ máy tính/điện thoại
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _anhDaChon = image;
      });
    }
  }

  // Hàm kiểm tra định dạng Email hợp lệ
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập Email';
    }
    // Cấu trúc Regex kiểm tra email chuẩn
    String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    RegExp regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Email không đúng định dạng (VD: abc@gmail.com)';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng ký tài khoản")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: _formKey, // Gắn khóa vào Form
          child: Column(
            children: [
              // 1. Phần chọn ảnh đại diện
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue[50],
                  backgroundImage: _anhDaChon != null 
                      ? (kIsWeb ? NetworkImage(_anhDaChon!.path) : FileImage(File(_anhDaChon!.path)) as ImageProvider)
                      : null,
                  child: _anhDaChon == null 
                      ? const Icon(Icons.add_a_photo, size: 30, color: Colors.blue) 
                      : null,
                ),
              ),
              const SizedBox(height: 10),
              const Text("Chọn ảnh đại diện"),
              const SizedBox(height: 30),

              // 2. Ô nhập Họ tên
              TextFormField(
                controller: _tenController,
                decoration: const InputDecoration(
                  labelText: "Họ và tên",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value!.isEmpty ? 'Vui lòng nhập họ tên' : null,
              ),
              const SizedBox(height: 20),

              // 3. Ô nhập Email (Có kiểm tra hợp lệ)
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                  hintText: "example@gmail.com"
                ),
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail, // Gọi hàm kiểm tra email
              ),
              const SizedBox(height: 20),

              // 4. Ô nhập Mật khẩu
              TextFormField(
                controller: _matKhauController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Mật khẩu",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 4) {
                    return 'Mật khẩu phải từ 4 ký tự trở lên';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              // 5. Nút Đăng ký
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () {
                    // Kiểm tra xem tất cả các ô đã nhập đúng chưa
                    if (_formKey.currentState!.validate()) {
                      // Nếu đúng, thực hiện đăng ký
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Đang xử lý đăng ký...")),
                      );
                      // Quay lại màn hình đăng nhập sau 1 giây
                      Future.delayed(const Duration(seconds: 1), () {
                        Navigator.pop(context);
                      });
                    }
                  },
                  child: const Text("ĐĂNG KÝ", style: TextStyle(color: Colors.white)),
                ),
              ),

              // 6. Nút chuyển sang Đăng nhập
              const SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  // Quay lại màn hình trước đó (Màn hình Đăng nhập)
                  Navigator.pop(context);
                },
                child: const Text("Đã có tài khoản? Đăng nhập ngay"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}