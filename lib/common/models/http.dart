class ResponseDto<T> {
  ResponseDto({
    this.message = "",
    this.result = 0,
    this.isSuccessful = false,
    this.status = 0,
    this.errors,
    this.body,
  });

  String? message;
  int? result;
  bool? isSuccessful;
  int? status;
  List<String>? errors;
  T? body;

  factory ResponseDto.fromMap(Map<String, dynamic> json) => ResponseDto(
        message: json["message"],
        result: json["result"],
        isSuccessful: json["isSuccessful"],
        status: json["status"],
        errors: List<String>.from(json["errors"].map((x) => x)),
        body: json["data"],
      );
}
