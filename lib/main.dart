import 'package:flutter/material.dart';

// Import các màn hình từ thư mục manhinh
import 'manhinh/man_hinh_dang_nhap.dart';
import 'manhinh/man_hinh_san_pham.dart';
import 'manhinh/man_hinh_tin_tuc.dart';
import 'manhinh/man_hinh_tai_khoan.dart';

void main() {
  runApp(const MyShopApp());
}

class MyShopApp extends StatefulWidget {
  const MyShopApp({super.key});

  @override
  State<MyShopApp> createState() => _MyShopAppState();
}

class _MyShopAppState extends State<MyShopApp> {
  ThemeMode _cheDoHienThi = ThemeMode.light;


  void _doiCheDoMau() {
    setState(() {
      _cheDoHienThi = _cheDoHienThi == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyShop',
      
      
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
        ),
      ),
      
    
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.black87,
      ),
      
      themeMode: _cheDoHienThi,

      // Mới vào app sẽ hiện màn hình Đăng Nhập
      // Truyền hàm đổi màu vào để dùng ở màn hình chính sau này
      home: ManHinhDangNhap(onDoiMau: _doiCheDoMau),
    );
  }
}

// --- MÀN HÌNH CHÍNH TỔNG (Sau khi đăng nhập thành công) ---
class ManHinhChinh extends StatefulWidget {
  final VoidCallback onDoiMau;
  const ManHinhChinh({super.key, required this.onDoiMau});

  @override
  State<ManHinhChinh> createState() => _ManHinhChinhState();
}

class _ManHinhChinhState extends State<ManHinhChinh> {
  int _tabHienTai = 0;

  // Danh sách 3 màn hình tương ứng với 3 Icon bên dưới
  late final List<Widget> _cacManHinh;

  @override
  void initState() {
    super.initState();
    _cacManHinh = [
      const ManHinhSanPham(),
      const ManHinhTinTuc(),
      const ManHinhTaiKhoan(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    bool laMauToi = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        // 1. Icon đổi màu bên trái
        leading: IconButton(
          icon: Icon(laMauToi ? Icons.wb_sunny : Icons.nightlight_round),
          onPressed: widget.onDoiMau,
        ),
        // 2. Thanh tìm kiếm ở giữa
        title: SizedBox(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              hintText: "Tìm kiếm sản phẩm...",
              prefixIcon: const Icon(Icons.search, size: 20),
              filled: true,
              fillColor: laMauToi ? Colors.grey[800] : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
      ),

      // Hiển thị nội dung màn hình theo Tab đang chọn
      body: _cacManHinh[_tabHienTai],

      // 3. Thanh chứa 3 icon chuyển đổi màn hình bên dưới
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabHienTai,
        onTap: (index) {
          setState(() {
            _tabHienTai = index;
          });
        },
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: "Sản phẩm",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: "Tin tức",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Tài khoản",
          ),
        ],
      ),
    );
  }
}