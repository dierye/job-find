# job-find

#### 介绍
+ 注意Flutter版本为2.5.3
+ gradle-tools 4.1.0
+ gradle 6.5

#### 软件架构
软件架构说明

## 实体类

### 学生 Student

```java
private Integer id;
private String account;
private String password;
private Integer grade;
private String academy;
```

### 公司 Company

```java
private Integer id;
private String account;//邮箱
private String password;
private String name;
private String code;
private String industry;
private String phone;
```

### 招聘会 Recruit

```java
private Integer id;
@JsonFormat(pattern="yyyy-MM-dd HH:mm:ss",timezone = "GMT+8")
private Date startTime;
private String place;
private Integer companyId;
private String companyName;
private Integer staus;//0正在审核 1成功 2失败
private String reason;//失败原因
private String info;
private String picture;
private Integer outdata;
private Integer maxnum;
```

### 注册 Register

```java
private Integer id;
private String mail;
private String password;
private String code;
private String name;
private String industry;
private String phone;
private String info;
```

## 返回格式

```json
data:{
    code: 0[success],1[fail],
	msg: 信息,
	data: Object
}
```

## 学生 ```url: /student```

### 登陆功能

```json
url: /login
输入: account, password
输出: Student
```

### 所有招聘信息

```json
url: /alljob get
输入：空
输出：List<Recruit>
```

### 参加的招聘会

```json
url: /myJoin get
输入：id:学号
输出：List<Recruit>
```

### 参加招聘会

```json
url: /join 
输入: student_id, recruit_id
输出：成功或失败
```

### 查看公司信息

```json
url: /getCompanyInfo
输入：company_id
输出：Company
```

## 公司 ```url: /company```

### 注册

```json
url: /register
输入：Register
输出：
```

### 登陆

```json
url: /getMyRecruits
输入: id
输出: List<Recruit>
```

### 申请招聘

```json
url: /registerRecruits
输入: Recruit
输出: 
```



#### 使用说明

1.  xxxx
2.  xxxx
3.  xxxx

#### 参与贡献

1.  Fork 本仓库
2.  新建 Feat_xxx 分支
3.  提交代码
4.  新建 Pull Request


#### 特技

1.  使用 Readme\_XXX.md 来支持不同的语言，例如 Readme\_en.md, Readme\_zh.md
2.  Gitee 官方博客 [blog.gitee.com](https://blog.gitee.com)
3.  你可以 [https://gitee.com/explore](https://gitee.com/explore) 这个地址来了解 Gitee 上的优秀开源项目
4.  [GVP](https://gitee.com/gvp) 全称是 Gitee 最有价值开源项目，是综合评定出的优秀开源项目
5.  Gitee 官方提供的使用手册 [https://gitee.com/help](https://gitee.com/help)
6.  Gitee 封面人物是一档用来展示 Gitee 会员风采的栏目 [https://gitee.com/gitee-stars/](https://gitee.com/gitee-stars/)
