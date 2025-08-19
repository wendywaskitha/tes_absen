class PaginatedData<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  const PaginatedData({
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  /// Cek apakah ada halaman berikutnya
  bool get hasNextPage => currentPage < lastPage;

  /// Cek apakah ada halaman sebelumnya
  bool get hasPreviousPage => currentPage > 1;

  /// Hitung total halaman
  int get totalPages => lastPage;

  /// Cek apakah ini halaman pertama
  bool get isFirstPage => currentPage == 1;

  /// Cek apakah ini halaman terakhir
  bool get isLastPage => currentPage == lastPage;
}
