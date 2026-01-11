import 'package:intl/intl.dart';

final now=DateTime.now();
final lastMonth=DateTime(now.year,now.month-1,now.day);
String today=DateFormat('yyyy-MM-dd').format(lastMonth);

var api_key="0e9fbbb19fad4a27a12c1c0453f1a58b";
var Url="https://newsapi.org/v2/everything?q=latest&from=$today&sortBy=publishedAt&apiKey=";

String categoryUrl(String category){
  return "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=";
}