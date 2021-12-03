import 'package:flutter_octo_job_search/bloc/job/job_model.dart';
import 'package:flutter_octo_job_search/helper/config.dart';
import 'package:flutter_octo_job_search/resources/dio_client.dart';
import 'package:flutter_octo_job_search/resources/gatway/api_gateway.dart';

class ApiGatewayImpl implements ApiGateway {
  final DioClient _dioClient;

  ApiGatewayImpl(this._dioClient);

  @override
  Future<List<JobModel>> getJobs(
      {String description, String location, bool isFullTime, int page}) async {
    try {
      String url = Config.all;
      if (description != null || location != null || isFullTime != null) {
        url = Config.filerJob(pageNo: page,
          description: description,
          location: location,
          isFullTime: isFullTime,);
      }

      List<JobModel> list = [];

      /*var response = await _dioClient.get(url);
      list = _dioClient.getJsonBodyList(response).map((value) {
        return JobModel.fromJson(value);
      }).toList();*/

      JobModel jobModel1 = JobModel(
          id: '11',
          type: '服务端开发高级工程师',
          url: 'www.baidu.com',
          createdAt: '2021-12-03',
          company: '字节跳动',
          companyUrl: 'www.baidu.com',
          location: '北京',
          title: '服务端开发高级工程师 20-40K·15薪',
          description: '职位描述\n1、参与数据平台服务端的设计，研发以及文档编写，独立完成需求分析，测试，上线工作；\n2、对需求进行技术选型，开发，确保设计合理；\n3、对大数据平台新技术的预研探索和选型，新功能的设计、评审和研发。',
          howToApply: '点击登录，立即与BOSS沟通',
          companyLogo: 'https://cn.bing.com/images/search?view=detailV2&ccid=xk8FKrw%2f&id=3B8B21E7A18739269205B3E097999C8F3C616366&thid=OIP.xk8FKrw_AYcVPpXbWu3aUwHaHa&mediaurl=https%3a%2f%2ftse1-mm.cn.bing.net%2fth%2fid%2fR-C.c64f052abc3f0187153e95db5aedda53%3frik%3dZmNhPI%252bcmZfgsw%26riu%3dhttp%253a%252f%252fwww.kuaipng.com%252fUploads%252fpic%252fw%252f2020%252f08-04%252f90414%252fwater_90414_698_698_.png%26ehk%3dUZqdW08EdYl%252bxqUcxFCrbC62Eq17qwjXOjPogyASULA%253d%26risl%3d%26pid%3dImgRaw%26r%3d0&exph=698&expw=698&q=%e5%ad%97%e8%8a%82%e8%b7%b3%e5%8a%a8logo&simid=608043648461767757&FORM=IRPRST&ck=A047070A3F9355AA4DA1D568CE62FB85&selectedIndex=0'
      );
      JobModel jobModel2 = JobModel(
          id: '12',
          type: 'Java全栈',
          url: 'www.baidu.com',
          createdAt: '2021-12-03',
          company: '新奥新智科技有限公司',
          companyUrl: 'www.baidu.com',
          location: '北京',
          title: 'Java全栈 25-40K·14薪',
          description: '职位描述\n1、参与数据平台服务端的设计，研发以及文档编写，独立完成需求分析，测试，上线工作；\n2、对需求进行技术选型，开发，确保设计合理；\n3、对大数据平台新技术的预研探索和选型，新功能的设计、评审和研发。',
          howToApply: '点击登录，立即与BOSS沟通',
          companyLogo: 'https://cn.bing.com/images/search?view=detailV2&ccid=xk8FKrw%2f&id=3B8B21E7A18739269205B3E097999C8F3C616366&thid=OIP.xk8FKrw_AYcVPpXbWu3aUwHaHa&mediaurl=https%3a%2f%2ftse1-mm.cn.bing.net%2fth%2fid%2fR-C.c64f052abc3f0187153e95db5aedda53%3frik%3dZmNhPI%252bcmZfgsw%26riu%3dhttp%253a%252f%252fwww.kuaipng.com%252fUploads%252fpic%252fw%252f2020%252f08-04%252f90414%252fwater_90414_698_698_.png%26ehk%3dUZqdW08EdYl%252bxqUcxFCrbC62Eq17qwjXOjPogyASULA%253d%26risl%3d%26pid%3dImgRaw%26r%3d0&exph=698&expw=698&q=%e5%ad%97%e8%8a%82%e8%b7%b3%e5%8a%a8logo&simid=608043648461767757&FORM=IRPRST&ck=A047070A3F9355AA4DA1D568CE62FB85&selectedIndex=0'
      );
      JobModel jobModel3 = JobModel(
          id: '13',
          type: 'Java后端开发工程师',
          url: 'www.baidu.com',
          createdAt: '2021-12-01',
          company: '字节跳动',
          companyUrl: 'www.baidu.com',
          location: '北京',
          title: 'Java后端开发工程师（南京） 15-30K·16薪',
          description: '工作职责:\n1、负责证券业务后台的整体设计，核心代码的开发工作；\n2、参与产品的需求及设计文档的编写；\n3、了解项目需求，完成系统设计、系统架构、编码实现、测试等工作；\n4、持续完善系统功能，解决系统遇到的业务、技术方面问题，推行可行的改进方案；\n5、完成公司交办的其他工作。',
          howToApply: '点击登录，立即与BOSS沟通',
          companyLogo: 'https://cn.bing.com/images/search?view=detailV2&ccid=xk8FKrw%2f&id=3B8B21E7A18739269205B3E097999C8F3C616366&thid=OIP.xk8FKrw_AYcVPpXbWu3aUwHaHa&mediaurl=https%3a%2f%2ftse1-mm.cn.bing.net%2fth%2fid%2fR-C.c64f052abc3f0187153e95db5aedda53%3frik%3dZmNhPI%252bcmZfgsw%26riu%3dhttp%253a%252f%252fwww.kuaipng.com%252fUploads%252fpic%252fw%252f2020%252f08-04%252f90414%252fwater_90414_698_698_.png%26ehk%3dUZqdW08EdYl%252bxqUcxFCrbC62Eq17qwjXOjPogyASULA%253d%26risl%3d%26pid%3dImgRaw%26r%3d0&exph=698&expw=698&q=%e5%ad%97%e8%8a%82%e8%b7%b3%e5%8a%a8logo&simid=608043648461767757&FORM=IRPRST&ck=A047070A3F9355AA4DA1D568CE62FB85&selectedIndex=0'
      );
      JobModel jobModel4 = JobModel(
          id: '14',
          type: '服务端开发高级工程师',
          url: 'www.baidu.com',
          createdAt: '2021-11-03',
          company: '百度',
          companyUrl: 'www.baidu.com',
          location: '北京',
          title: '服务端开发高级工程师 20-40K·15薪',
          description: '职位描述\n1、参与数据平台服务端的设计，研发以及文档编写，独立完成需求分析，测试，上线工作；\n2、对需求进行技术选型，开发，确保设计合理；\n3、对大数据平台新技术的预研探索和选型，新功能的设计、评审和研发。',
          howToApply: '点击登录，立即与BOSS沟通',
          companyLogo: 'https://cn.bing.com/images/search?view=detailV2&ccid=xk8FKrw%2f&id=3B8B21E7A18739269205B3E097999C8F3C616366&thid=OIP.xk8FKrw_AYcVPpXbWu3aUwHaHa&mediaurl=https%3a%2f%2ftse1-mm.cn.bing.net%2fth%2fid%2fR-C.c64f052abc3f0187153e95db5aedda53%3frik%3dZmNhPI%252bcmZfgsw%26riu%3dhttp%253a%252f%252fwww.kuaipng.com%252fUploads%252fpic%252fw%252f2020%252f08-04%252f90414%252fwater_90414_698_698_.png%26ehk%3dUZqdW08EdYl%252bxqUcxFCrbC62Eq17qwjXOjPogyASULA%253d%26risl%3d%26pid%3dImgRaw%26r%3d0&exph=698&expw=698&q=%e5%ad%97%e8%8a%82%e8%b7%b3%e5%8a%a8logo&simid=608043648461767757&FORM=IRPRST&ck=A047070A3F9355AA4DA1D568CE62FB85&selectedIndex=0'
      );


      list = [jobModel1,jobModel2,jobModel3,jobModel4];
      print(list.length);
      return list;
    } catch (error) {
      throw error;
    }
  }
}
