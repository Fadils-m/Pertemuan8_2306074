class PhotoModel {
  String id;
  String author;
  String downloadUrl;

  PhotoModel({
    required this.id,
    required this.author,
    required this.downloadUrl,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'] ?? '',
      author: json['author'] ?? '',
      downloadUrl: json['download_url'] ?? '',
    );
  }
}