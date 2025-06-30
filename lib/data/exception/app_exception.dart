class AppException implements Exception{
  final String _message; // it provide exception message
  final String _prefix; //this text helps describe that what type of Exception is occur
  AppException([this._message="",this._prefix=""]);

  @override
  String toString() {
    return "$_message $_prefix";
  }
}


class InternetException extends AppException{
  InternetException([String? message]):super(message??"Error","No Internet Connection");
}
class ServerException extends AppException {
  ServerException([String? message]) : super(message??"Error", "Internal Server Error");
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message??"Error", "Invalid Request");
}

class FetchException extends AppException {
  FetchException([String? message]) : super(message??"Error", "Api Exception");
}
class CustomException extends AppException {
  CustomException([String? message]) : super(message??"Error", "Exception");
}
