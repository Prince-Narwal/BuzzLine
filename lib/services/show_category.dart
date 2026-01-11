import 'dart:convert';

import 'package:buzzline/constants/constants.dart';

import 'package:buzzline/services/data.dart';
import 'package:http/http.dart' as http;

import '../modals/show_category_modal.dart';

class ShowCategoryNews{
  List<showCategoryModal> categories=[];


  Future<void> getCategoryNews(String category) async{
    String url=categoryUrl(category)+api_key;
    var response=await http.get(Uri.parse(url));
    print(url);
    print(response);

    var jsonData=jsonDecode(response.body);

    if (jsonData["status"] == "ok") {
      jsonData["articles"].forEach((element) {
        if (element["urlToImage"] != null && element['description'] != null && element["url"]!=null) {
          showCategoryModal ShowCategoryModal = showCategoryModal(
            urlToImage: element['urlToImage'],
            title: element["title"] ?? "",
            desc: element["description"],
            url: element["url"]
          );
          categories.add(ShowCategoryModal);
        }
      });
    }



  }
}


