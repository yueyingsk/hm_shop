# hm_shop

## 项目介绍

这是学习黑马的Flutter视频课程时完成的项目实战，是一个基于Flutter的电商应用。

## 项目结构

```
hm_shop/
├── lib/
│   ├── api/           # API接口定义
│   ├── components/    # 通用组件
│   ├── constans/      # 常量定义
│   ├── pages/         # 页面组件
│   ├── routes/        # 路由配置
│   ├── stores/        # 状态管理
│   ├── utils/         # 工具类
│   ├── viewmodels/    # 视图模型
│   └── main.dart      # 应用入口
├── android/           # Android平台代码
├── ios/               # iOS平台代码
├── linux/             # Linux平台代码
├── macos/             # macOS平台代码
├── windows/           # Windows平台代码
└── web/               # Web平台代码
```

## 技术栈

- **Flutter**：跨平台UI框架
- **Dart**：编程语言
- **GetX**：状态管理、路由管理
- **Dio**：网络请求
- **SharedPreferences**：本地存储
- **CarouselSlider**：轮播图组件

## 功能模块

- 首页：轮播图、分类导航、推荐商品、热门商品
- 分类：商品分类浏览
- 购物车：商品添加、删除、结算
- 我的：用户信息、个人设置
- 登录：用户登录功能

## 运行说明

1. 确保已安装Flutter SDK：[Flutter安装指南](https://docs.flutter.dev/get-started/install)
2. 克隆项目：`git clone https://github.com/yueyingsk/hm_shop.git`
3. 进入项目目录：`cd hm_shop`
4. 获取依赖：`flutter pub get`
5. 运行项目：`flutter run`

## 开发环境

- Flutter SDK: ^3.10.0
- Dart SDK: ^3.10.0

## 学习资源

- 黑马Flutter视频课程
- [Flutter官方文档](https://docs.flutter.dev/)

## 许可证

MIT License
