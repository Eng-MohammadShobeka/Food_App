class AppResponse<T> {
  bool success;
  T? data;
  String? errorMessage;

  AppResponse({this.success = false, this.data, this.errorMessage});
}
