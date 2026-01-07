import 'package:flutter/material.dart';

class ManHinhTaiKhoan extends StatelessWidget {
  const ManHinhTaiKhoan({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(radius: 60, backgroundImage: NetworkImage("https://i.pravatar.cc/150?u=hoang")),
          SizedBox(height: 20),
          Text("Hoàng Nguyễn", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text("Email: hoang.myshop@gmail.com"),
          Text("Hạng thành viên: Kim cương"),
        ],
      ),
    );
  }
}