class AppException implements Exception{
  final _message; // it provide exception message
  final _prefix; //this text helps describe that what type of Exception is occur
  AppException([this._message,this._prefix]);

  @override
  String toString() {
    return "$_message $_prefix";
  }
}


class InternetException extends AppException{
  InternetException([String? message]):super(message,"No Internet Connection");
}
class ServerException extends AppException {
  ServerException([String? message]) : super(message, "Internal Server Error");
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, "Invalid Request");
}

class FetchException extends AppException {
  FetchException([String? message]) : super(message, "Api Exception");
}
class CustomException extends AppException {
  CustomException([String? message]) : super(message, "Exception");
}
