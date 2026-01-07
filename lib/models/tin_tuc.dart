class TinTuc {
  final String tieuDe, duongDan, anhNen;
  TinTuc({required this.tieuDe, required this.duongDan, required this.anhNen});

  factory TinTuc.tuJson(Map<String, dynamic> json) {
    return TinTuc(
      tieuDe: json['title'] ?? 'Không có tiêu đề',
      duongDan: json['url'] ?? '',
      anhNen: json['urlToImage'] ?? 'https://via.placeholder.com/150',
    );
  }
}