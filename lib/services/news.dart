import 'dart:convert';

import '../constants/constants.dart';
import '../modals/article_modals.dart';
import 'package:http/http.dart' as http;

class News {
  List<ArticleModel> news = [];

  Future<String> getNews() async {
    String newsUrl = Url + api_key;
    var response = await http.get(Uri.parse(newsUrl));
    print(newsUrl);
    print(response);

    var jsonData = jsonDecode(response.body);

    if (jsonData["status"] == "ok") {
      jsonData["articles"].forEach((element) {
        if (element["urlToImage"] != null && element['description'] != null && element["url"]!=null) {
          ArticleModel articleModel = ArticleModel(
            urlToImage: element['urlToImage'],
            title: element["title"] ?? "",
            desc: element["description"],
            url: element["url"],
          );
          news.add(articleModel);
        }
      });
    }
    return "success";

  }
}
