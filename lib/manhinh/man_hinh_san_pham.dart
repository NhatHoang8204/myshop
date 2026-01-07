import 'package:flutter/material.dart';
import '../models/san_pham.dart';
import 'man_hinh_chi_tiet.dart';

class ManHinhSanPham extends StatelessWidget {
  const ManHinhSanPham({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng đúng danh sách sản phẩm với link Unsplash bạn đã cung cấp
    final List<SanPham> danhSachSanPham = [
      SanPham(
        ten: "MacBook Pro M3", 
        anh: "https://plus.unsplash.com/premium_photo-1681666713728-9ed75e148617?q=80&w=1170&auto=format&fit=crop", 
        gia: "45.900.000"
      ),
      SanPham(
        ten: "iPhone 15 Pro Max", 
        anh: "https://plus.unsplash.com/premium_photo-1680985551009-05107cd2752c?q=80&w=1332&auto=format&fit=crop", 
        gia: "32.500.000"
      ),
      SanPham(
        ten: "Apple Watch Ultra 2", 
        anh: "https://images.unsplash.com/photo-1579586337278-3befd40fd17a?q=80&w=1172&auto=format&fit=crop", 
        gia: "21.000.000"
      ),
      SanPham(
        ten: "Sony WH-1000XM5", 
        anh: "https://images.unsplash.com/photo-1631281637549-fb740447b4ee?w=600&auto=format&fit=crop", 
        gia: "8.500.000"
      ),
      SanPham(
        ten: "iPad Pro M2", 
        anh: "https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=600&auto=format&fit=crop", 
        gia: "24.900.000"
      ),
      SanPham(
        ten: "Bàn phím Cơ Keychron", 
        anh: "https://images.unsplash.com/photo-1595044426077-d36d9236d54a?w=600&auto=format&fit=crop", 
        gia: "2.500.000"
      ),
      SanPham(
        ten: "Máy ảnh Sony A7 IV", 
        anh: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?q=80&w=600&auto=format&fit=crop", 
        gia: "58.000.000"
      ),
      SanPham(
        ten: "Loa Marshall Stanmore III", 
        anh: "https://images.unsplash.com/photo-1545454675-3531b543be5d?q=80&w=600&auto=format&fit=crop", 
        gia: "9.200.000"
      ),
      SanPham(
        ten: "Chuột Logitech MX Master 3S", 
        anh: "https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?q=80&w=600&auto=format&fit=crop", 
        gia: "2.350.000"
      ),
      SanPham(
        ten: "Máy chơi game Nintendo Switch", 
        anh: "https://images.unsplash.com/photo-1578303512597-81e6cc155b3e?q=80&w=600&auto=format&fit=crop", 
        gia: "7.800.000"
      ),
      SanPham(
        ten: "Microphone Shure SM7B", 
        anh: "https://images.unsplash.com/photo-1590602847861-f357a9332bbc?q=80&w=600&auto=format&fit=crop", 
        gia: "11.500.000"
      ),
      SanPham(
        ten: "Tai nghe Gaming Razer", 
        anh: "https://images.unsplash.com/photo-1612287230202-1ff1d85d1bdf?q=80&w=600&auto=format&fit=crop", 
        gia: "3.600.000"
      ),
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: danhSachSanPham.length,
      itemBuilder: (context, index) {
        final sp = danhSachSanPham[index];
        
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ManHinhChiTiet(sanPham: sp)),
            );
          },
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                    child: Image.network(
                      sp.anh,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => 
                        Container(color: Colors.grey[200], child: const Icon(Icons.broken_image)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sp.ten, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1),
                      const SizedBox(height: 4),
                      Text("${sp.gia} đ", style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}