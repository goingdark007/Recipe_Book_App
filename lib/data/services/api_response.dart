part of 'api_service.dart';
class APIResponse {
  final dynamic body;
  final int responseCode;
  final bool isSuccess;
  final String? errorMessage;

  const APIResponse({this.body, required this.responseCode, required this.isSuccess, this.errorMessage = 'Something went wrong (response)'});
}