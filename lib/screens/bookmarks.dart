import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:job_ui/bloc/job/job_model.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/screens/job.dart';
import 'package:job_ui/screens/user_widget/custom_text.dart';
import 'package:job_ui/util/utils.dart';
import 'package:page_transition/page_transition.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Bookmarks extends StatefulWidget {
  int role = -1;

  @override
  _BookmarksState createState() => _BookmarksState();
}

class _BookmarksState extends State<Bookmarks> {
  @override
  Widget build(BuildContext context) {
    final List<JobModel> bookJobList = [];

    @override
    void initState() {
      super.initState();
    }

    void showDeleteDialog(JobModel job) {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return CupertinoAlertDialog(
              title: Text("删除"),
              content: Column(
                children: <Widget>[
                  TextWidget(text: "确定删除？", color: Colors.black, size: 14),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
              actions: <Widget>[
                CupertinoDialogAction(
                  child: Text("取消"),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                CupertinoDialogAction(
                  child: Text("确定"),
                  onPressed: () {
                    setState(() {
                      bookJobList.remove(job);
                    });
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          });
    }

    Widget bookmarked(JobModel job) => InkWell(
          onTap: () {
            Navigator.push(
                context,
                PageTransition(
                    child: Job(
                      job: job,
                      isBookmark: true,
                    ),
                    type: PageTransitionType.fade));
          },
          child: Card(
            shadowColor: Common().appColor,
            child: Container(
                height: 180,
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    children: [
                      widget.role == 0
                          ? Image.asset(
                              job.companyLogo,
                              width: 120,
                            )
                          : Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    job.status == 'checking'
                                        ? Common().checking
                                        : job.status == 'checked'
                                            ? Common().checked
                                            : Common().fail_check,
                                    width: 80,
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 10, 0, 0),
                                    child: TextWidget(
                                      color: null,
                                      text: job.status == 'checking'
                                          ? '审核中'
                                          : job.status == 'checked'
                                              ? '审核通过'
                                              : '审核未通过',
                                      size: 16,
                                    ),
                                  )
                                ],
                              )),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 190,
                            child: Text(job.title,
                                style: GoogleFonts.lato(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 22,
                                    color: Common().appColor)),
                          ),
                          Container(
                            width: 190,
                            child: Text(job.company,
                                style: GoogleFonts.lato(
                                    fontSize: 18, color: Common().matteBlack)),
                          ),
                          Container(
                            width: 190,
                            child: Text(job.location,
                                style: GoogleFonts.lato(
                                    fontSize: 16, color: Common().matteBlack)),
                          ),
                          Divider(),
                          Container(
                              width: 220,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.access_time,
                                          color: Common().appColor),
                                      Text(job.createdAt,
                                          style: GoogleFonts.lato(
                                              fontSize: 16,
                                              color: Common().appColor))
                                    ],
                                  ),
                                  widget.role == 0
                                      ? Row(
                                          children: [
                                            Icon(
                                              Icons.bookmark,
                                              color: Common().appColor,
                                            ),
                                            Text("已报名",
                                                style: GoogleFonts.lato(
                                                    fontSize: 16,
                                                    color: Common().appColor))
                                          ],
                                        )
                                      : InkWell(
                                          onTap: () {
                                            showDeleteDialog(job);
                                          },
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.delete,
                                                color: Colors.redAccent,
                                              ),
                                              Text("删除",
                                                  style: GoogleFonts.lato(
                                                      fontSize: 16,
                                                      color: Common().appColor))
                                            ],
                                          ),
                                        ),
                                  //Icon(Icons.bookmark, color: Common().appColor)
                                ],
                              ))
                        ],
                      ),
                    ],
                  ),
                )),
          ),
        );
    List<Widget> getBookJobWidget() {
      bookJobList.add(JobModel(
          id: "1009",
          title: "Real Time 分析",
          company: "IT Company",
          location: "深圳",
          type: "正式",
          createdAt: "11.02 18:30",
          companyLogo: Common().ipsum3,
          url: Common().jobbg,
          status: "checking",
          description: Common().description));
      bookJobList.add(JobModel(
          id: "1013",
          title: "Administrator",
          company: "Simplexinternet Philippines, Inc.",
          location: "杭州",
          type: "正式",
          createdAt: "10.30 19:00",
          companyLogo: Common().ipsum,
          url: Common().jobbg,
          status: "checked",
          description: Common().description));
      bookJobList.add(JobModel(
          id: "10011",
          title: "UI/UX  开发",
          company: "IT Company",
          location: "杭州",
          type: "正式",
          createdAt: "10.30 19:00",
          companyLogo: Common().ipsum2,
          url: Common().jobbg,
          status: "fail",
          description: Common().description));
      List<Widget> jobWidgets = [];
      for (var job in bookJobList) {
        jobWidgets.add(bookmarked(job));
      }
      return jobWidgets;
    }

    Utils.getPreferencesRole().then((value) {
      print("role--" + widget.role.toString());
      setState(() {
        widget.role = value;
      });
    });
    return Container(
        child: widget.role == -1
            ? Padding(
                padding: new EdgeInsets.fromLTRB(0.0, 35.0, 0.0, 0.0),
                child: Center(
                  child: Text('数据加载中，请稍等...'),
                ))
            : ListView(children: getBookJobWidget()));
  }
}
