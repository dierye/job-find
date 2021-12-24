import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/screens/home.dart';
import 'package:job_ui/screens/post_job.dart';
import 'package:job_ui/screens/profile.dart';
import 'package:job_ui/screens/user_widget/custom_text.dart';
import 'package:page_transition/page_transition.dart';
import 'package:job_ui/util/utils.dart';

class Widgets {
  Widgets();

  Widget appBar(BuildContext context, String screen, int prevScreen,
          String title, String recipientImg,
          {int role = 0}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Container(
            height: 60,
            child: Padding(
              padding: const EdgeInsets.only(left: 20, top: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(
                      (Utils().stringEqual(screen, "message") ||
                              Utils().stringEqual(screen, "job") ||
                              Utils().stringEqual(screen, "chat") ||
                              Utils().stringEqual(screen, "normal") ||
                              Utils().stringEqual(screen, "profile"))
                          ? Icons.arrow_back
                          : Icons.short_text,
                      color: Common().appColor,
                    ),
                    onPressed: () {
                      if (Utils().stringEqual(screen, "message") ||
                          Utils().stringEqual(screen, "profile")) {
                        Navigator.push(
                            context,
                            PageTransition(
                                child: Home(
                                  title: Common().appName,
                                  initialIndex: prevScreen,
                                ),
                                type: PageTransitionType.fade));
                      } else if (Utils().stringEqual(screen, "chat") ||
                          Utils().stringEqual(screen, "normal")) {
                        Navigator.pop(context);
                      } else if (Utils().stringEqual(screen, "job")) {
                        Navigator.push(
                            context,
                            PageTransition(
                                child: Home(
                                  title: Common().appName,
                                  initialIndex: prevScreen,
                                ),
                                type: PageTransitionType.fade));
                      }
                    },
                  ),
                  Expanded(
                    child: Text(
                        (Utils().stringEqual(screen, "home"))
                            ? Common().appName
                            : (Utils().stringEqual(screen, "message"))
                                ? Common().messages
                                : (Utils().stringEqual(screen, "normal"))
                                    ? title
                                    : (Utils().stringEqual(screen, "job"))
                                        ? title
                                        : (Utils().stringEqual(screen, "chat"))
                                            ? title
                                            : (Utils().stringEqual(
                                                    screen, "explore"))
                                                ? "探索"
                                                : (Utils().stringEqual(
                                                        screen, "bookmark"))
                                                    ? "事务"
                                                    : (Utils().stringEqual(
                                                            screen, "settings"))
                                                        ? "设置"
                                                        : (Utils().stringEqual(
                                                                screen,
                                                                "profile"))
                                                            ? "简历"
                                                            : screen,
                        maxLines: 1,
                        style: TextStyle(
                            fontSize: 22,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.bold,
                            color: Common().matteBlack)),
                  ),
                  if (!Utils().stringEqual(screen, "normal"))
                    (!Utils().stringEqual(screen, "message"))
                        ? (Utils().stringEqual(screen, "chat"))
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: Hero(
                                  tag: title,
                                  child: Image.asset(
                                    recipientImg,
                                    height: 40,
                                    width: 40,
                                  ),
                                ))
                            : (Utils().stringEqual(screen, "job"))
                                ? Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                        color: Common().appColor,
                                        borderRadius:
                                            BorderRadius.circular(50)),
                                    child: Transform.rotate(
                                      angle: 5.8,
                                      child: Icon(
                                        Icons.send,
                                        color: Common().white,
                                      ),
                                    ))
                                : InkWell(
                                    onTap: () {
                                      if (!Utils()
                                          .stringEqual(screen, "profile")) {
                                        Navigator.push(
                                            context,
                                            PageTransition(
                                                child: role==0?Profile(
                                                  prevScreen: prevScreen,
                                                ):PostJob(),
                                                type: PageTransitionType.fade));
                                      }
                                    },
                                    child: ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: (role == 0)
                                            ? Image.asset(
                                                Common().head,
                                                height: 40,
                                                width: 40,
                                              )
                                            : Row(
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                    .only(
                                                                right: 10),
                                                        child: TextWidget(
                                                          text: "发布",
                                                          color: Common()
                                                              .matteBlack,
                                                          size: 18,
                                                        ),
                                                      ),
                                                      Icon(
                                                        Icons.publish,
                                                        color:
                                                            Common().matteBlack,
                                                      )
                                                    ],
                                                  )),
                                  )
                        : Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                                color: Common().appColor,
                                borderRadius: BorderRadius.circular(50)),
                            child: Hero(
                              tag: "messages",
                              child: Icon(
                                Icons.message,
                                color: Common().white,
                              ),
                            )),
                ],
              ),
            )),
      );
}
