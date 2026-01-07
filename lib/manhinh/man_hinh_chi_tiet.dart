import 'package:flutter/material.dart';
import '../models/san_pham.dart';

class ManHinhChiTiet extends StatefulWidget {
  final SanPham sanPham;
  const ManHinhChiTiet({super.key, required this.sanPham});

  @override
  State<ManHinhChiTiet> createState() => _ManHinhChiTietState();
}

class _ManHinhChiTietState extends State<ManHinhChiTiet> {
  int _soLuong = 1;
  String _mauDaChon = 'Bạc (Silver)';
  final List<String> _danhSachMau = ['Bạc (Silver)', 'Xám không gian', 'Xanh dương', 'Vàng hồng'];

  // Proxy để fix lỗi ảnh trên Web
  final String proxy = "https://corsproxy.io/?";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết sản phẩm"),
        // Nút trở lại mặc định sẽ xuất hiện nếu bạn dùng Navigator.push
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hình ảnh sản phẩm
            Image.network(
              widget.sanPham.anh.startsWith('http') ? widget.sanPham.anh : "${proxy}${widget.sanPham.anh}",
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                  Container(height: 300, color: Colors.grey[200], child: const Icon(Icons.image, size: 100)),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Tên và Giá
                  Text(widget.sanPham.ten, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("${widget.sanPham.gia} đ", style: const TextStyle(fontSize: 20, color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  const Divider(height: 30),

                  // 3. Chọn Màu Sắc
                  const Text("Chọn màu sắc:", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButton<String>(
                      value: _mauDaChon,
                      isExpanded: true,
                      underline: const SizedBox(),
                      items: _danhSachMau.map((String value) {
                        return DropdownMenuItem<String>(value: value, child: Text(value));
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() { _mauDaChon = newValue!; });
                      },
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. Chọn Số Lượng
                  const Text("Số lượng:", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () { if (_soLuong > 1) setState(() => _soLuong--); },
                        icon: const Icon(Icons.remove_circle_outline),
                        color: Colors.blue,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(5)),
                        child: Text("$_soLuong", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      IconButton(
                        onPressed: () { setState(() => _soLuong++); },
                        icon: const Icon(Icons.add_circle_outline),
                        color: Colors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // 5. Nút Thêm vào giỏ hàng
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, foregroundColor: Colors.white),
                      onPressed: () {
                        // Hiển thị thông báo
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Đã thêm ${widget.sanPham.ten} vào giỏ hàng!\nSố lượng: $_soLuong - Màu: $_mauDaChon"),
                            backgroundColor: Colors.green,
                            duration: const Duration(seconds: 3),
                          ),
                        );
                      },
                      child: const Text("THÊM VÀO GIỎ HÀNG", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
