import 'package:buzzline/modals/article_modals.dart';
import 'package:buzzline/modals/category_modals.dart';
import 'package:buzzline/pages/article_view.dart';
import 'package:buzzline/services/data.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../services/news.dart';
import '../styles/colors.dart';
import '../styles/styles.dart';
import 'categoryNews.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<CategoryModel> categories = [];
  List<ArticleModel> articles = [];

  bool isLoading = true;

  void initState() {
    getNews();
    categories = getCategories();
    super.initState();
  }

  getNews() async {
    News newsClass = News();
    await newsClass.getNews();
    articles = newsClass.news;
    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Buzz", style: Styles.txtBlueBold),
            Text("Line", style: Styles.textBoldBigBlack),
          ],
        ),
      ),
      body: isLoading==true?
      Center(
        child: LoadingAnimationWidget.fourRotatingDots(color: AppColors.themeColorBlue, size: 65),
      ):SingleChildScrollView(
        child: Container(
          color: AppColors.backgroundColor,

          padding: EdgeInsets.fromLTRB(12, 5, 12, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(left: 4),
                child: Text("Hottest News", style: Styles.textBoldBlack),
              ),
              SizedBox(height: 5),
              Container(
                height: MediaQuery.of(context).size.height / 2.9,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: articles.length > 5 ? 6 : articles.length,
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 3, left: 5, right: 10),
                      width: MediaQuery.of(context).size.width * 0.56,
                      child: Material(
                        elevation: 3,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                        ),
                        color: AppColors.themeColorWhite,
                        child: Container(
                          padding: EdgeInsets.only(top: 10),

                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.network(
                                  articles[index].urlToImage!,
                                  height:
                                      MediaQuery.of(context).size.height * 0.15,
                                  width:
                                      MediaQuery.of(context).size.width * 0.5,
                                  fit: BoxFit.fill,
                                ),
                              ),
                              SizedBox(height: 5),

                              Container(
                                width: MediaQuery.of(context).size.width * 0.5,
                                child: Text(
                                  articles[index].title!,
                                  maxLines: 2,
                                  textAlign: TextAlign.center,
                                  style: Styles.textBoldBlackMid,
                                ),
                              ),
                              SizedBox(height: 2),
                              Container(
                                width: MediaQuery.of(context).size.width * 0.5,
                                child: Text(
                                  maxLines: 2,
                                  articles[index].desc!,
                                  textAlign: TextAlign.center,
                                  style: Styles.textBoldGreySmall,
                                ),
                              ),
                              Spacer(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (BuildContext context) =>
                                              ArticleView(
                                                url: articles[index].url!,
                                              ),
                                        ),
                                      );
                                    },

                                    child: Container(
                                      width: 80,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: AppColors.themeColorBlue,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.arrow_forward_outlined,
                                        color: AppColors.themeColorWhite,
                                        size: 25,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 10),

              Container(
                padding: EdgeInsets.only(left: 4),
                child: Text("Explore", style: Styles.textBoldBlack),
              ),
              SizedBox(height: 5),

              Container(
                height: MediaQuery.of(context).size.height * 0.15,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return CategoryTile(
                      categoryName: categories[index].categoryName,
                      image: categories[index].image,
                    );
                  },
                ),
              ),

              SizedBox(height: 10),

              Container(
                padding: EdgeInsets.only(left: 4),
                child: Text("Trending News", style: Styles.textBoldBlack),
              ),
              SizedBox(height: 5),
              Container(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: articles.length>10?10:articles.length,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) =>
                                ArticleView(url: articles[index].url!),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadiusGeometry.only(
                            topLeft: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                          ),
                          color: AppColors.themeColorWhite

                        ),
                        margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.only(
                                topLeft: Radius.circular(10),
                                bottomLeft: Radius.circular(10),
                              ),
                              child: Image.network(
                                articles[index].urlToImage!,
                                height: 120,
                                width: 120,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.only(left: 8, right: 5),
                                  width:
                                      MediaQuery.of(context).size.width / 1.7,
                                  child: Text(
                                    articles[index].title!,
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    style: Styles.textBoldBlackMid,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(left: 8, right: 5),

                                  width:
                                      MediaQuery.of(context).size.width / 1.7,
                                  child: Text(
                                    maxLines: 3,
                                    articles[index].desc!,
                                    textAlign: TextAlign.center,
                                    style: Styles.textBoldGreySmall,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryTile extends StatelessWidget {
  final image, categoryName;

  const CategoryTile({super.key, this.image, this.categoryName});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) =>
                categoryNews(catName: categoryName),
          ),
        );
      },

      child: Container(
        margin: EdgeInsets.only(right: 20),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: Image.asset(
                "assets/$image",
                height: 110,
                width: 110,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10),
            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  categoryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.textBoldSmallWhite,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
