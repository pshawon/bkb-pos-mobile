class PaginatedResponse<T> {
  final int totalRecords;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<T> data;

  PaginatedResponse({
    required this.totalRecords,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.data,
  });

  factory PaginatedResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic>) fromJsonT,
      ) {
    return PaginatedResponse(
      totalRecords: json['TotalRecords'],
      pageNumber: json['PageNumber'],
      pageSize: json['PageSize'],
      totalPages: json['TotalPages'],
      data: (json['Data'] as List<dynamic>)
          .map((item) => fromJsonT(item))
          .toList(),
    );
  }
}
