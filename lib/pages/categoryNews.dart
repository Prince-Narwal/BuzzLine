import 'package:buzzline/modals/show_category_modal.dart';
import 'package:buzzline/services/show_category.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../styles/colors.dart';
import '../styles/styles.dart';
import 'article_view.dart';

class categoryNews extends StatefulWidget {
  String catName;
  categoryNews({super.key, required this.catName});

  @override
  State<categoryNews> createState() => _categoryNewsState();
}

class _categoryNewsState extends State<categoryNews> {
  List<showCategoryModal> categories = [];
  bool isLoading = true;

  void initState() {
    getCatNews();

    super.initState();
  }

  getCatNews() async {
    ShowCategoryNews showCategoryNews = ShowCategoryNews();
    await showCategoryNews.getCategoryNews(widget.catName.toLowerCase());
    categories = showCategoryNews.categories;
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, color: AppColors.themeColorWhite),
        ),
        backgroundColor: AppColors.themeColorBlue,
        elevation: 0,
        centerTitle: true,
        title: Text(widget.catName, style: Styles.textBoldBigWhite),
      ),
      backgroundColor: AppColors.themeColorBlue,
      body:isLoading==true? Center(
    child: LoadingAnimationWidget.fourRotatingDots(color: AppColors.themeColorWhite, size: 65)): Container(
        width: MediaQuery.of(context).size.width,
        decoration: Styles.boxStyleWhite,
        child: ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context , index){
          return CategoryTile(
            image: categories[index].urlToImage,
            title: categories[index].title,
            desc: categories[index].desc,
            url: categories[index].url,

          );
        })
      ),
    );
  }
}

class CategoryTile extends StatelessWidget {
  final image, title,desc,url;

  const CategoryTile({super.key, this.image, this.title,this.desc,this.url});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>ArticleView(url:url ,)));
      },
      child: Container(

        margin: EdgeInsets.only(top:20,right: 15,left: 15,bottom: 20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: MediaQuery.of(context).size.height*0.27,
                width: MediaQuery.of(context).size.width*0.9,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 5),
            Center(
              child: Text(
                title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Styles.textBoldBlackMid,
              ),
            ),
            SizedBox(height: 5),
            Center(
              child: Text(
                desc,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Styles.textBoldGreySmall,
              ),
            ),
          ],
        ),

      ),
    );
  }
}

