import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../service/dich_vu_api.dart';
import '../models/tin_tuc.dart';

class ManHinhTinTuc extends StatelessWidget {
  const ManHinhTinTuc({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<TinTuc>>(
      future: DichVuApi.layTinTucCongNghe(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Không thể tải tin tức"));
        }

        final danhSachTin = snapshot.data!;

        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: danhSachTin.length,
          separatorBuilder: (context, index) => const Divider(height: 25),
          itemBuilder: (context, index) {
            final tin = danhSachTin[index];
            
            return InkWell(
              onTap: () => _openUrl(tin.duongDan),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // PHẦN FIX LỖI ẢNH: Cố gắng tải trực tiếp
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 120,
                      height: 90,
                      color: Colors.grey[200],
                      child: Image.network(
                        tin.anhNen, // Tải trực tiếp giống bên Sản phẩm
                        fit: BoxFit.cover,
                        // Nếu vẫn bị chặn (CORS), chúng ta sẽ dùng ảnh dự phòng
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.blueGrey[50],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.newspaper, color: Colors.blueGrey, size: 30),
                                Text("No Image", style: TextStyle(fontSize: 10, color: Colors.blueGrey)),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  
                  // Nội dung tin tức
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tin.tieuDe,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold, 
                            fontSize: 15,
                            height: 1.3
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                "Tin mới",
                                style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.arrow_forward_ios, size: 10, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint("Không thể mở link: $url");
    }
  }
}