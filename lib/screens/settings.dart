import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/helper/utility.dart';
import 'package:job_ui/screens/select_role.dart';
import 'package:job_ui/screens/settings/about_us_page.dart';
import 'package:page_transition/page_transition.dart';

class Settings extends StatefulWidget {
  @override
  _SettingsState createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  Widget settingsWidget(String text, IconData icon) => InkWell(
        onTap: () {
          if(text=="关于"){
            Navigator.push(context,AboutUsPage.getPageRoute());
          }else if(text=="反馈"){
            final Uri _emailLaunchUri = Uri(
              scheme: 'mailto',
              path: '1963479411@qq.com',
              queryParameters: {'subject': '联系我们'},
            );

            Utility.launchTo(_emailLaunchUri.toString());
          }else if(text=="账户"){
              showCupertinoModalPopup(
                  context: context,
                  builder: (context) {
                return CupertinoActionSheet(
                  ///底部弹出的提示框
                  title: Text(
                    "退出登录",
                    style: TextStyle(fontSize: 22),
                  ),
                  actions: [
                    CupertinoActionSheetAction(
                        onPressed: () {
                          Navigator.push(
                              context,
                              PageTransition(
                                  child: SelectRole(),
                                  type: PageTransitionType.fade));
                        },
                        child: Text("确定",style: TextStyle(color: Colors.red),)),
                  ],

                  cancelButton: CupertinoActionSheetAction(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('取消'),
                  ),
                );

           });

           }

        },
        child: Card(
          shadowColor: Common().appColor,
          child: Container(
            height: 80,
            child: Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: Common().appColor),
                      SizedBox(
                        width: 20,
                      ),
                      Text(
                        text,
                        style: GoogleFonts.lato(
                            color: Common().appColor, fontSize: 16),
                      )
                    ],
                  ),
                  Icon(Icons.chevron_right)
                ],
              ),
            ),
          ),
        ),
      );
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(
        children: [
          settingsWidget("账户", Icons.account_circle),
          settingsWidget("主题", Icons.remove_red_eye),
          settingsWidget("反馈", Icons.mail),
          settingsWidget("关于", Icons.help_outline),
        ],
      ),
    );
  }
}
