import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:job_ui/bloc/job/job_model.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/common/widgets.dart';

class Profile extends StatefulWidget {
  final int prevScreen;

  Profile({
    Key key,
    @required this.prevScreen,
  });

  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Widget textWidget(String text1, String text2) => Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Container(
          child: Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                child: Text(text1,
                    style: GoogleFonts.lato(
                        color: Common().appColor, fontWeight: FontWeight.w600)),
              ),
              Container(
                width: MediaQuery.of(context).size.width,
                child: Text(text2,
                    style: GoogleFonts.lato(
                        color: Common().appColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w300)),
              ),
            ],
          ),
        ),
      ));

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: Scaffold(
            body: SafeArea(
          child: Column(
            children: [
              Widgets().appBar(context, "profile", widget.prevScreen, null, null),
              Expanded(
                child: Container(
                    child: Padding(
                  padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                  child: ListView(children: [
                    textWidget("姓名", "王浩"),
                    textWidget("教育", "南京理工大学 硕士"),
                    textWidget("实习经历", "高级开发工程师"),
                    textWidget("技能",
                        "擅长word、excel、ppt、wind等软件的安装与卸载, 精通PE、PS、PB、DCF、PEG等单词的拼写, 熟悉Windows、Linux、Mac、Android、IOS、WP8等系统的开关机。"),
                    textWidget("地址", "南京"),
                    textWidget("Github", "https://github.com/wanghao"),
                    textWidget("自我介绍",
                        """初级Java开发人员经验，有信息技术和服务行业的工作经验。\n熟练掌握批处理、Javascript及前端开发、颤振、面向对象编程(OOP)。\n优秀的工程专业人才，拥有Pangasinan大学计算机编程学士学位。"""),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          height: 50,
                          margin: EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                              color: Common().appColor,
                              borderRadius: BorderRadius.circular(10)),
                          child: Center(
                              child: Text("编辑",
                                  style:
                                      GoogleFonts.lato(color: Common().white,fontSize: 20))),
                        ),
                      ),
                    )
                  ]),
                )),
              ),
            ],
          ),
        )),
        onWillPop: () async => false);
  }
}
