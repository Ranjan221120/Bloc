import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../exception/app_exception.dart';
import 'base_api_services.dart';
import 'package:http/http.dart' as http;

class NetworkApiServices implements BaseApiServices {
  @override
  Future<dynamic> getApi(String url) async {
    dynamic jsonResponse;
    try{
      final response = await http.get(Uri.parse(url)).timeout(Duration(seconds: 30));
      jsonResponse = returnResponse(response);
    } on SocketException{
      throw InternetException();
    } on BadRequestException{
      throw BadRequestException();
    } on ServerException{
      throw ServerException();
    } on TimeoutException{
      throw FetchException("Time Out please try again");
    }
    return jsonResponse;
  }

  @override
  Future<dynamic> postApi(String url, var data) async {
    dynamic jsonResponse;
    try{
      final response = await http.post(Uri.parse(url),
        body: data
      ).timeout(Duration(seconds: 30));
      jsonResponse = returnResponse(response);
    } on SocketException{
      throw InternetException();
    } on BadRequestException{
      throw BadRequestException();
    } on ServerException{
      throw ServerException();
    } on TimeoutException{
      throw FetchException("Time Out please try again");
    }
    return jsonResponse;
  }


  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
        return jsonDecode(response.body);
      case 400:
        throw FetchException();
      case 500:
        throw ServerException();
      default:
        throw CustomException();
    }
  }
}
