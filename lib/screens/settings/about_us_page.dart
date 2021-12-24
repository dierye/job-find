import 'package:flutter/material.dart';
import 'package:job_ui/helper/config.dart';
import 'package:job_ui/helper/icons.dart';
import 'package:job_ui/helper/utility.dart';
import 'package:job_ui/theme/theme.dart';

class AboutUsPage extends StatelessWidget {
  static MaterialPageRoute getPageRoute() {
    return MaterialPageRoute(builder: (_) => AboutUsPage());
  }

  const AboutUsPage({Key key}) : super(key: key);

  Widget _getUtilRos(context, String text,
      {Function onPressed,
      IconData icon = GIcons.chevron_right_24,
      String selectedText = ""}) {
    return Row(
      children: <Widget>[
        SizedBox(width: 16, height: 50),
        if (icon != null)
          Icon(
            icon,
            color: Theme.of(context).textTheme.subtitle2.color,
            size: 18,
          ),
        SizedBox(width: 14),
        Text(text,
            style: Theme.of(context)
                .textTheme
                .subtitle1
                .copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
        Text(
          selectedText,
          style: Theme.of(context).textTheme.subtitle2,
        ),
        Spacer(),
        Icon(
          Icons.chevron_right,
          color: Theme.of(context).colorScheme.onSurface,
          size: 18,
        ),
        SizedBox(width: 8, height: 50)
      ],
    ).ripple(onPressed ??
        () {
          // Underdevelopment.displaySnackbar(context, key: scaffoldKey);
        });
  }

  Widget _section2(context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Divider(height: 0),
          _getUtilRos(context, "Github", icon: Icons.merge_type, onPressed: () {
            launch("https://github.com/TheAlphamerc");
          }),
          Divider(height: 0),
          _getUtilRos(context, "视频", icon: Icons.video_library, onPressed: () {
            launch("https://www.youtube.com/user/sonusharma045sonu");
          }),
          Divider(height: 0),
          _getUtilRos(context, "博客", icon: Icons.rate_review,
              onPressed: () {
            launch("https://dev.to/thealphamerc");
          }),
        ],
      ),
    );
  }

  Widget _section1(context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _getUtilRos(context, "Apk 下载", icon: Icons.add_to_home_screen,
              onPressed: () {
            launch(Config.appLink);
          }),
          Divider(height: 0),
          _getUtilRos(context, "工程下载", icon: Icons.move_to_inbox,
              onPressed: () {
            launch("https://gitee.com/yang_shan_quan/job-find.git");
          }),
        ],
      ),
    );
  }

  void launch(String url) {
    Utility.launchTo(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).backgroundColor,
      appBar: AppBar(
        title: Title(
            title: "关于",
            child: Text("关于我们"),
            color: Theme.of(context).textTheme.bodyText1.color),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: 8),
            _section1(context),
            SizedBox(height: 20),
            SizedBox(height: 8),
            _section2(context),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
