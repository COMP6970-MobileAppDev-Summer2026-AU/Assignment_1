import '../models/book.dart';

void printSummary(
    List<Book> books,
    ({int maxPages, int minPages, double average}) summary,
    ) {
  print('📚 BOOK DATASET SUMMARY');
  print('────────────────────────────────');
  print('Total Books  : ${books.length}');
  print('Max Pages    : ${summary.maxPages}');
  print('Min Pages    : ${summary.minPages}');
  print('Average Pages: ${summary.average.toStringAsFixed(1)}');
}

void printFilteredBooks(List<Book> books) {
  print('\n📖 BOOKS WITH MORE THAN 500 PAGES');
  print('────────────────────────────────');
  for (final book in books) {
    print('• ${book.title} by ${book.author} — ${book.pageCount} pages');
  }
}