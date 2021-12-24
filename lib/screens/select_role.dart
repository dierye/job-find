import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/screens/login_screen.dart';
import 'package:job_ui/util/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home.dart';
import 'post_job.dart';

class SelectRole extends StatefulWidget {
  @override
  _SelectRoleState createState() => _SelectRoleState();
}

class _SelectRoleState extends State<SelectRole> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Common().backgroundColor1,
        statusBarBrightness: Brightness.light));


    return SafeArea(
      child: Scaffold(
        backgroundColor: Common().backgroundColor1,
        body: Column(
          children: [
            Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Image.asset(Common().coding)),
            Padding(
              padding: const EdgeInsets.only(bottom: 30.0, top: 40),
              child: ElevatedButton(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: 70,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Text(
                            '学生',
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.arrow_forward_rounded)
                      ],
                      mainAxisSize: MainAxisSize.min,
                    ),
                  ),
                  onPressed: () => {
                        Utils.setPreferencesRole(0),
                        Navigator.push(
                          //跳转到第二个界面
                          context,
                          MaterialPageRoute(
                              builder: (context) => SigninScreen(
                                    role: 0,
                                  )),
                        )
                      },
                  style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all<Color>(Colors.white),
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.black),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40))),
                    elevation: MaterialStateProperty.all<double>(0),
                  )),
            ),
            Padding(
              padding: EdgeInsets.only(top: 30),
              child: ElevatedButton(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: 70,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text(
                          '校外人员',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_rounded)
                    ],
                    mainAxisSize: MainAxisSize.min,
                  ),
                ),
                onPressed: () => {
                  Utils.setPreferencesRole(1),
                  Navigator.push(
                    //跳转到第二个界面
                    context,
                    MaterialPageRoute(
                        builder: (context) => SigninScreen(
                              role: 1,
                            )),
                  )
                },
                style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all<Color>(Colors.black),
                    foregroundColor:
                        MaterialStateProperty.all<Color>(Colors.white),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(40))),
                    elevation: MaterialStateProperty.all<double>(0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
