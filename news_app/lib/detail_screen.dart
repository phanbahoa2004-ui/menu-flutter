import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'article.dart';  // Import model

class DetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Lấy dữ liệu từ arguments
    final Article article = ModalRoute.of(context)!.settings.arguments as Article;

    return Scaffold(
      appBar: AppBar(title: Text(article.title)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.urlToImage.isNotEmpty)
              Image.network(
                article.urlToImage,
                errorBuilder: (context, error, stack) => Icon(Icons.image_not_supported, size: 200),
              ),
            SizedBox(height: 16),
            Text(
              article.title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(article.description),
            SizedBox(height: 16),
            Text(article.content),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final Uri uri = Uri.parse(article.url);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);  // Mở bằng trình duyệt bên ngoài
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Không thể mở liên kết')),
                  );
                }
              },
              child: Text('Mở bài viết gốc'),
            ),
          ],
        ),
      ),
    );
  }
}