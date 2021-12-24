import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_ui/bloc/cubit/authcubit_cubit.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/common/widgets.dart';
import 'package:job_ui/screens/home.dart';
import 'package:job_ui/screens/select_role.dart';
import 'package:job_ui/screens/user_widget/custom_button.dart';
import 'package:job_ui/screens/user_widget/custom_text.dart';
import 'package:job_ui/screens/user_widget/custom_textfield.dart';
import 'package:job_ui/screens/user_widget/wsizedb.dart';
import 'package:page_transition/page_transition.dart';

import 'login_screen.dart';

// ignore_for_file: prefer_const_constructors
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key key}) : super(key: key);

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController namecontroller = TextEditingController();
  TextEditingController mailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  TextEditingController passccontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void showCupertinoAlertDialog() {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return CupertinoAlertDialog(
              title: Text("注册"),
              content: Column(
                children: <Widget>[
                  TextWidget(text: "请等待学校管理员审核，结果会通过邮件通知您", color: Colors.black, size: 14),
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
                    Navigator.push(
                      //跳转到第二个界面
                      context,
                      MaterialPageRoute(builder: (context) => SelectRole()),
                    );
                  },
                ),
              ],
            );
          });
    }
    return BlocListener<AuthcubitCubit, AuthcubitState>(
        listener: (context, state) async {
          if (state is AuthcubitLoged) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: Duration(seconds: 2),
                content: Text("注册完成!"),
              ),
            );
            //JobsRepositery().allJobs();
            await Future.delayed(Duration(seconds: 2));
            Navigator.push(
              //跳转到第二个界面
              context,
              MaterialPageRoute(builder: (context) => SignUpScreen()),
            );
          } else if (state is AuthcubitFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: Duration(seconds: 2),
                content: Text("注册失败!"),
              ),
            );
          }
        },
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15,bottom: 10),
            child: ListView(
              children: [
                Widgets().appBar(context, "normal", 2, "", null),
                WSizedBox(
                  wval: 0,
                  hval: 0.02,
                ),
                TextWidget(
                  text: '注册账户',
                  color: Colors.black87,
                  size: 24,
                  fontWeight: FontWeight.bold,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.01,
                ),
                TextWidget(
                  text: '请仔细填写单位名称、联系方式等信息\n提交注册后等待管理员审核',
                  color: Colors.black87,
                  size: 14,
                  fontWeight: FontWeight.normal,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.04,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: '单位名称',
                  icon: Icons.person,
                  iconColor: Common().appColor,
                  widh: 0.9,
                  obscureText: false,
                  controller: namecontroller,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: '社会统一信用代码',
                  icon: Icons.business,
                  iconColor: Common().appColor,
                  widh: 0.9,
                  obscureText: false,
                  controller: mailcontroller,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: '电子邮箱',
                  icon: Icons.mail,
                  iconColor: Common().appColor,
                  widh: 0.9,
                  obscureText: false,
                  controller: mailcontroller,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: '联系方式',
                  icon: Icons.phone,
                  iconColor: Common().appColor,
                  widh: 0.9,
                  obscureText: false,
                  controller: mailcontroller,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: '密码',
                  icon: Icons.lock,
                  iconColor: Common().appColor,
                  widh: 0.9,
                  obscureText: false,
                  controller: passcontroller,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: '确认密码',
                  icon: Icons.lock,
                  iconColor: Common().appColor,
                  widh: 0.9,
                  obscureText: false,
                  controller: passccontroller,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                CustomButton(
                  bordercolor: Common().appColor,
                  borderradius: 8,
                  buttontext: '注册',
                  fontcolor: Colors.white,
                  fontsize: 12,
                  fontweight: FontWeight.bold,
                  height: 0.05,
                  width: 0.9,
                  onPressed: () {
                    /*BlocProvider.of<AuthcubitCubit>(context).registerMethod(
                    mail: mailcontroller.text,
                    name: namecontroller.text,
                    pass: passcontroller.text,
                    passconfirmation: passccontroller.text);*/
                    showCupertinoAlertDialog();
                  },
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.07,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: TextWidget(
                        text: '已有账户 ?',
                        color: Colors.black87,
                        size: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    WSizedBox(
                      wval: 0.01,
                      hval: 0,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SigninScreen(role: 1,)),
                        );
                      },
                      child: TextWidget(
                        text: '登录',
                        color: Colors.red,
                        size: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ));
  }
}
