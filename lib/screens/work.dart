import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:job_ui/bloc/job/job_model.dart';
import 'package:job_ui/common/common.dart';
import 'package:job_ui/screens/job.dart';
import 'package:page_transition/page_transition.dart';

class Work extends StatefulWidget {
  @override
  _WorkState createState() => _WorkState();
}

class _WorkState extends State<Work> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _currentIndex = 0;
  }

  Widget searchAndControler(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 5, right: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
                width: MediaQuery.of(context).size.width - 90,
                child: TextField(
                  cursorColor: Common().appColor,
                  style: GoogleFonts.lato(),
                  decoration: InputDecoration(
                    hintText: Common().searchJob,
                    hintStyle: GoogleFonts.lato(color: Common().appColor),
                    suffixIcon: Icon(
                      Icons.search,
                      color: Common().appColor,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide:
                          BorderSide(width: 0.1, color: Common().appColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      borderSide:
                          BorderSide(width: 0.5, color: Common().appColor),
                    ),
                  ),
                )),
            IconButton(
              icon: Icon(Icons.tune, color: Common().appColor),
              onPressed: () {},
            )
          ],
        ),
      );

  Widget greetings() => Padding(
      padding: const EdgeInsets.only(left: 20, bottom: 20, right: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
              alignment: Alignment.centerLeft,
              child: Column(
                children: [
                  Container(
                    width: 170,
                    child: Text(Common().greetings,
                        style: GoogleFonts.lato(
                            fontSize: 18, color: Common().matteBlack)),
                  ),
                  Container(
                    width: 170,
                    child: Text(Common().findPerfectJob,
                        style: GoogleFonts.lato(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Common().appColor)),
                  )
                ],
              )),
        ],
      ));

  Widget category(int index, String title) => Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InkWell(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
        },
        child: Container(
          height: 40,
          width: 70,
          decoration: BoxDecoration(
              color:
                  (_currentIndex != index) ? Common().white : Common().appColor,
              border: Border.all(color: Common().appColor, width: 0.5),
              borderRadius: BorderRadius.circular(30)),
          child: Center(
            child: Text(title,
                style: GoogleFonts.lato(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: (_currentIndex != index)
                        ? Common().appColor
                        : Common().white)),
          ),
        ),
      ));

  Widget jobCategories(BuildContext context) => Padding(
      padding: const EdgeInsets.only(left: 20, top: 10, bottom: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                    width: 150,
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: Text(Common().jobCategories,
                          style: GoogleFonts.lato(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Common().appColor)),
                    ))),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: 30,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  category(0, Common().all),
                  category(1, Common().design),
                  category(2, Common().software),
                  category(3, Common().business),
                  category(4, Common().realState),
                ],
              ),
            ),
          ),
        ],
      ));

  Widget jobWidget(BuildContext context, JobModel job) => InkWell(
        onTap: () {
          Navigator.push(
              context,
              PageTransition(
                  child: Job(
                    job: job,
                    isBookmark: false,
                  ),
                  type: PageTransitionType.fade));
        },
        child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
            child: Card(
              shadowColor: Common().appColor,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 140,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Hero(
                      tag: job.id,
                      child: Image.asset(
                        job.companyLogo,
                        width: 115,
                      ),
                    ),
                    Spacer(),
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
                              maxLines: 1,
                              style: GoogleFonts.lato(
                                  fontSize: 18, color: Common().matteBlack),
                              overflow: TextOverflow.ellipsis),
                        ),
                        Container(
                          width: 190,
                          child: Text(job.location,
                              style: GoogleFonts.lato(
                                  fontSize: 16, color: Common().matteBlack)),
                        ),
                        Divider(),
                        Container(
                          width: 190,
                          child: SingleChildScrollView(
                              child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              Row(
                                children: [
                                  Icon(
                                    Icons.work,
                                    color: Common().appColor,
                                  ),
                                  Text(job.type,
                                      style: GoogleFonts.lato(
                                          fontSize: 16,
                                          color: Common().appColor))
                                ],
                              )
                            ],
                          )),
                        ),
                      ],
                    ),
                    Spacer(),
                  ],
                ),
              ),
            )),
      );

  Widget recommendedJob(JobModel job) => Padding(
      padding: const EdgeInsets.only(left: 5),
      child: InkWell(
          onTap: () {
            Navigator.push(
                context,
                PageTransition(
                    child: Job(
                      job: job,
                      isBookmark: false,
                    ),
                    type: PageTransitionType.fade));
          },
          child: Card(
            shadowColor: Common().appColor,
            child: Container(
              width: 280,
              height: 265,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Hero(
                      tag: job.id,
                      child: Image.asset(
                        job.companyLogo,
                        height: 115,
                      ),
                    ),
                  ),
                  Text(
                    job.title,
                    style: GoogleFonts.lato(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Common().appColor),
                  ),
                  Text(
                    job.company,
                    style: GoogleFonts.lato(
                        fontSize: 17, color: Common().appColor),
                  ),
                  Text(
                    job.location,
                    style: GoogleFonts.lato(
                        fontSize: 17, color: Common().appColor),
                  ),
                  Divider(),
                  Container(
                    width: 250,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.access_time, color: Common().appColor),
                            Text(job.createdAt,
                                style: GoogleFonts.lato(
                                    fontSize: 16, color: Common().appColor))
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.work,
                              color: Common().appColor,
                            ),
                            Text(job.type,
                                style: GoogleFonts.lato(
                                    fontSize: 16, color: Common().appColor))
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          )));

  Widget recommendedJobList(List<Widget> recommendedWidgets) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, bottom: 10),
            child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                    width: 150,
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: Text(Common().recommendedJobs,
                          style: GoogleFonts.lato(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Common().appColor)),
                    ))),
          ),
          Container(
              height: 260,
              //  decoration: BoxDecoration(color: Common().appColor),
              child: Padding(
                padding: const EdgeInsets.only(left: 5, right: 5),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: recommendedWidgets,
                ),
              )),
        ],
      );

  @override
  Widget build(BuildContext context) {
    List<JobModel> recommendedJobs = [];

    recommendedJobs.add(JobModel(
        id: "1001",
        title: "Flutter  开发",
        company: "IT Company",
        location: "上海",
        createdAt: "10.20 18:30",
        type: "正式",
        companyLogo: Common().ipsum2,
        url: Common().jobbg,
        status: "checked",
        description: "干活少，来钱快，加班少，离家近"));
    recommendedJobs.add(JobModel(
        id: "1002",
        title: "Full-stack  开发",
        company: "IT Company",
        location: "南京",
        createdAt: "10.21 19:30",
        type: "实习",
        companyLogo: Common().ipsum3,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    recommendedJobs.add(JobModel(
        id: "1003",
        title: "网站运维",
        company: "江苏银行",
        location: "南京，苏州",
        type: "正式",
        createdAt: "10.21 18:00",
        companyLogo: Common().ipsum3,
        url: Common().background,
        status: "checked",
        description: Common().description2));
    recommendedJobs.add(JobModel(
        id: "1004",
        title: "Business 分析",
        company: "IT Company",
        location: "南京",
        type: "正式",
        createdAt: "10.18 19:30",
        companyLogo: Common().ipsum2,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    recommendedJobs.add(JobModel(
        id: "1005",
        title: "SQL  开发",
        company: "IT Company",
        location: "北京",
        type: "实习",
        createdAt: "10.29 19:00",
        companyLogo: Common().ipsum3,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    recommendedJobs.add(JobModel(
        id: "1006",
        title: "QA Tester",
        company: "Simplexinternet Philippines, Inc.",
        location: "杭州",
        type: "实习",
        createdAt: "10.11 19:00",
        companyLogo: Common().ipsum,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    recommendedJobs.add(JobModel(
        id: "1007",
        title: "AppHosting Azure",
        company: "IT Company",
        location: "深圳",
        type: "正式",
        createdAt: "10.15 18:00",
        companyLogo: Common().ipsum2,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));

    List<Widget> recommendedWidgets = [];
    for (var job in recommendedJobs) {
      recommendedWidgets.add(recommendedJob(job));
    }

    List<JobModel> jobList = [];
    jobList.add(JobModel(
        id: "1008",
        title: "Mobile  开发",
        company: "IT Company",
        location: "南京",
        type: "正式",
        createdAt: "11.13 19:00",
        companyLogo: Common().ipsum,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    jobList.add(JobModel(
        id: "1009",
        title: "Real Time 分析",
        company: "IT Company",
        location: "深圳",
        type: "正式",
        createdAt: "11.02 18:30",
        companyLogo: Common().ipsum3,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    jobList.add(JobModel(
        id: "1010",
        title: "Java EE  开发",
        company: "IT Company",
        location: "北京",
        type: "实习",
        createdAt: "11.02 19:00",
        companyLogo: Common().ipsum3,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    jobList.add(JobModel(
        id: "1011",
        title: "UI/UX  开发",
        company: "Simplexinternet Philippines, Inc.",
        location: "杭州",
        type: "正式",
        createdAt: "10.30 19:00",
        companyLogo: Common().ipsum,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    jobList.add(JobModel(
        id: "10012",
        title: "AWS Administrator",
        company: "IT Company",
        location: "深圳",
        type: "正式",
        createdAt: "10.30 18:00",
        companyLogo: Common().ipsum2,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));
    jobList.add(JobModel(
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
    jobList.add(JobModel(
        id: "10014",
        title: "Real Time 分析",
        company: "IT Company",
        location: "深圳",
        type: "正式",
        createdAt: "10.30 18:00",
        companyLogo: Common().ipsum2,
        url: Common().jobbg,
        status: "checked",
        description: Common().description));

    List<Widget> jobWidgets = [];
    for (var job in jobList) {
      jobWidgets.add(jobWidget(context, job));
    }
    return Column(
      children: [
        //greetings(),
        searchAndControler(context),
        jobCategories(context),
        Expanded(
            child: Container(
                child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: ListView(
            addSemanticIndexes: true,
            shrinkWrap: true,
            children: [
              recommendedJobList(recommendedWidgets),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                        width: 150,
                        child: Padding(
                          padding: const EdgeInsets.all(3),
                          child: Text(Common().recentJobs,
                              style: GoogleFonts.lato(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Common().appColor)),
                        ))),
              ),
              ListView(
                shrinkWrap: true, //解决无限高度问题
                physics: new NeverScrollableScrollPhysics(), //禁用滑动事件
                children: jobWidgets,
              ),
            ],
          ),
        )))
      ],
    );
  }
}
