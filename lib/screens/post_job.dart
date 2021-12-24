import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/common/widgets.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import 'package:job_ui/common/data_of_jobs.dart';

import 'home.dart';

class PostJob extends StatelessWidget {
  static const routeName = '/post-job';
  final descriptionController = TextEditingController();

  final rateController = TextEditingController();

  final dateController = TextEditingController();

  final imageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void showCupertinoAlertDialog() {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return CupertinoAlertDialog(
              title: Text("确认提交？"),
              content: Column(
                children: <Widget>[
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
                    print("取消");
                  },
                ),
                CupertinoDialogAction(
                  child: Text("确定"),
                  onPressed: () {
                    Navigator.push(
                        context,
                        PageTransition(
                            child: Home(
                              title: Common().appName,
                              initialIndex: 2,
                            ),
                            type: PageTransitionType.fade));
                    print("确定");
                  },
                ),
              ],
            );
          });
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Common().backgroundColor1,
      body: Column(
        children: [
          Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Widgets().appBar(context, "normal", 2, "招聘信息", null)),
          Divider(height: 1, color: Colors.white),
          Container(
              height: MediaQuery.of(context).size.height * 0.85,
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: ListView(
                children: [
                  Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        '标题:',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 5, bottom: 10),
                    width: MediaQuery.of(context).size.width * 0.90,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.white),
                    child: TextField(
                      controller: descriptionController,
                      style: TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                          hintText: '标题',
                          hintStyle: TextStyle(
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10)),
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        '公司名称:',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 5, bottom: 10),
                    width: MediaQuery.of(context).size.width * 0.90,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.white),
                    child: TextField(
                      controller: descriptionController,
                      style: TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                          hintText: '公司名称',
                          hintStyle: TextStyle(
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10)),
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        '所在城市:',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 5, bottom: 10),
                    width: MediaQuery.of(context).size.width * 0.90,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.white),
                    child: TextField(
                      controller: descriptionController,
                      style: TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                          hintText: '南京/上海',
                          hintStyle: TextStyle(
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10)),
                    ),
                  ),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                '招聘类型:',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(
                                top: 5,
                                left: 5,
                                bottom: 10,
                              ),
                              width: MediaQuery.of(context).size.width * 0.40,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.white),
                              child: TextField(
                                keyboardType: TextInputType.number,
                                controller: rateController,
                                style: TextStyle(fontSize: 16),
                                decoration: InputDecoration(
                                    hintText: '正式/实习',
                                    hintStyle: TextStyle(
                                      fontSize: 14,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.all(10)),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text(
                                '日期时间:',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.only(
                                  top: 5, left: 5, bottom: 10, right: 5),
                              width: MediaQuery.of(context).size.width * 0.40,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.white),
                              child: TextField(
                                keyboardType: TextInputType.number,
                                controller: dateController,
                                style: TextStyle(fontSize: 16),
                                decoration: InputDecoration(
                                    hintText: '10.20 19:30',
                                    hintStyle: TextStyle(
                                      fontSize: 14,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.all(10)),
                              ),
                            ),
                          ],
                        )
                      ]),
                  Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        '宣传图片 :',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 5, bottom: 10),
                    width: MediaQuery.of(context).size.width * 0.90,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Colors.white),
                    child: TextField(
                      controller: imageController,
                      style: TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "点击上传",
                          contentPadding: EdgeInsets.all(10),
                          suffixIcon: Icon(Icons.image)),
                    ),
                  ),
                  Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        '详情描述:',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      )),
                  Container(
                    margin: EdgeInsets.only(top: 5, left: 5, bottom: 10),
                    width: MediaQuery.of(context).size.width * 0.90,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white),
                    child: TextField(
                      controller: descriptionController,
                      style: TextStyle(fontSize: 16),
                      keyboardType: TextInputType.multiline,
                      maxLines: 10,
                      decoration: InputDecoration(
                          hintText: '招聘岗位，薪资，待遇等...',
                          hintStyle: TextStyle(
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(10)),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.all(5),
                        child: ElevatedButton(
                            child: Container(
                              width: MediaQuery.of(context).size.width * 0.45,
                              height: 60,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10, right: 10),
                                    child: Text(
                                      '提交',
                                      style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Icon(
                                          Icons.file_download_done_outlined))
                                ],
                                mainAxisSize: MainAxisSize.min,
                              ),
                            ),
                            onPressed: () => {
                                  showCupertinoAlertDialog()
                                  //Navigator.of(context).pop()
                                },
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all<Color>(
                                  Colors.black),
                              foregroundColor: MaterialStateProperty.all<Color>(
                                  Colors.white),
                              shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(40))),
                              elevation: MaterialStateProperty.all<double>(0),
                            )),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              )),
          //Container(child: Image.asset('assets/images/coding.png'))
        ],
      ),
    );
  }
}
