import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_ui/bloc/cubit/authcubit_cubit.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/common/widgets.dart';
import 'package:job_ui/screens/home.dart';
import 'package:job_ui/screens/register_screen.dart';
import 'package:job_ui/screens/user_widget/custom_button.dart';
import 'package:job_ui/screens/user_widget/custom_text.dart';
import 'package:job_ui/screens/user_widget/custom_textfield.dart';
import 'package:job_ui/screens/user_widget/wsizedb.dart';
import 'package:job_ui/util/utils.dart';

// ignore_for_file: prefer_const_constructors

class SigninScreen extends StatefulWidget {
  int role;

  @override
  _SigninScreenState createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  TextEditingController mailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Utils.getPreferencesRole().then((value) {
      print("role--" + widget.role.toString());
      setState(() {
        widget.role = value;
      });
    });
    return BlocListener<AuthcubitCubit, AuthcubitState>(
        listener: (context, state) async {
          if (state is AuthcubitLoged) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: Duration(seconds: 2),
                content: Text("登录成功!"),
              ),
            );
            //JobsRepositery().allJobs();
            await Future.delayed(Duration(seconds: 2));
            Navigator.push(
              //跳转到第二个界面
              context,
              MaterialPageRoute(
                  builder: (context) => Home(
                        title: Common().appName,
                        initialIndex: 0,
                      )),
            );
          } else if (state is AuthcubitFailed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                duration: Duration(seconds: 2),
                content: Text("登录失败 !"),
              ),
            );
          }
        },
        child: Scaffold(
          body: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: ListView(children: [
                Widgets().appBar(context, "normal", 2, "", null),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                TextWidget(
                  text: widget.role == 0 ? '学生登录' : '校外人员登录',
                  color: Colors.black87,
                  size: 24,
                  fontWeight: FontWeight.bold,
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.01,
                ),
                if (widget.role == 1)
                  Column(
                    children: [
                      TextWidget(
                        text: '公司、企业等校外人员使用邮箱账密登录',
                        color: Colors.black87,
                        size: 14,
                        fontWeight: FontWeight.normal,
                      ),
                      WSizedBox(
                        wval: 0.01,
                        hval: 0,
                      ),
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextWidget(
                              text: '没有账户请先',
                              color: Colors.black87,
                              size: 14,
                              fontWeight: FontWeight.normal,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SignUpScreen()),
                                );
                              },
                              child: TextWidget(
                                text: '注册',
                                color: Colors.redAccent,
                                size: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ]),
                    ],
                  ),
                WSizedBox(
                  wval: 0,
                  hval: 0.08,
                ),
                CustomTextField(
                  bordercolor: Colors.white,
                  borderradius: 8,
                  fontsize: 16,
                  height: 0.06,
                  hintColor: Common().appColor,
                  hinttext: widget.role == 0 ? '学号' : '邮箱',
                  icon: widget.role == 0 ? Icons.person : Icons.mail,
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
                  hinttext: widget.role == 0 ? '默认密码身份证后六位' : '输入密码',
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
                CustomButton(
                  bordercolor: Common().appColor,
                  borderradius: 8,
                  buttontext: '登录',
                  fontcolor: Colors.white,
                  fontsize: 18,
                  fontweight: FontWeight.bold,
                  height: 0.05,
                  width: 0.9,
                  onPressed: () {
                    /*BlocProvider.of<AuthcubitCubit>(context).loginMethod(
                        username: mailcontroller.text,
                        password: passcontroller.text);*/
                    Navigator.push(
                      //跳转到第二个界面
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              Home(title: Common().appName, initialIndex: 0,)),
                    );
                  },
                ),
                WSizedBox(
                  wval: 0,
                  hval: 0.03,
                ),
                if (widget.role == 1)
                  GestureDetector(
                    onTap: () {},
                    child: TextWidget(
                      text: '忘记密码?',
                      color: Colors.redAccent,
                      size: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                WSizedBox(
                  wval: 0,
                  hval: 0.07,
                ),
              ])),
        ));
  }
}
