
import 'package:html_unescape/html_unescape_small.dart';
class HtmlUtils {

   static String removeAllHtmlTags(String htmlText) {
    RegExp exp = RegExp(
      r"<[^>]*>",
      multiLine: true,
      caseSensitive: true
    );

    return htmlText.replaceAll(exp, '');
  }

  static String unescape(String content){

    HtmlUnescape unescaper = HtmlUnescape();
    return unescaper.convert(content);

  }

}