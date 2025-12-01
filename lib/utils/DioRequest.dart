import 'package:dio/dio.dart';
import 'package:hm_shop/constans/index.dart';
import 'package:hm_shop/stores/TokenManager.dart';
class DioRequest {
  final _dio = Dio();

  DioRequest() {
    _dio.options
      ..baseUrl = GlobalConstans.BASE_URL
      ..connectTimeout = Duration(seconds: GlobalConstans.TIME_OUT)
      ..sendTimeout = Duration(seconds: GlobalConstans.TIME_OUT)
      ..receiveTimeout = Duration(seconds: GlobalConstans.TIME_OUT);
    _addInterceptors();
  }

  void _addInterceptors() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // 从本地存储获取token
        if(tokenManager.getToken().isNotEmpty){
          options.headers={
            "Authorization":"Bearer ${tokenManager.getToken()}"
          };
        }
        // 在请求被发送之前做一些事情
        return handler.next(options); // 继续处理请求
      },
      onResponse: (response, handler) {
        // 在响应被返回之前做一些事情
        if(response.statusCode!>=200&&response.statusCode!<300){
          return handler.next(response); // 继续处理响应
        }
        return handler.reject(DioException(requestOptions: response.requestOptions));
      },
      onError: (error,handler){
        // 在 Dio 发生错误时做一些事情
        return handler.reject(error); // 继续处理错误
      }
    ));
  }
  Future<dynamic> get(String url,{Map<String,dynamic>? queryParameters}) async{
    try{
      Response response = await _dio.get(url,queryParameters: queryParameters);
      final data= response.data as Map<String,dynamic>;
      if(data["code"]==GlobalConstans.SUCCESS_CODE){
        return data["result"];
      }
      throw DioException(requestOptions: response.requestOptions,message: data["msg"]);
    }on DioException catch(e){
      return e;
    }
  }
  Future<dynamic> post(String url,{Map<String,dynamic>? params}) async{
    try{
      Response response = await _dio.post(url,data: params);
      final data= response.data as Map<String,dynamic>;
      if(data["code"]==GlobalConstans.SUCCESS_CODE){
        return data["result"];
      }
      throw DioException(requestOptions: response.requestOptions,message: data["msg"]);
    }on DioException catch(e){
      return e;
    }
  }
}

final dioRequest = DioRequest(); // 单例模式
