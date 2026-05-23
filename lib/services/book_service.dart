import '../models/book.dart';

// Summary function
({int maxPages, int minPages, double average}) summarizeBooks(
    List<Book> books,
    ) {
  final pages = books.map((b) => b.pageCount).toList();
  final maxPages = pages.reduce((a, b) => a > b ? a : b);
  final minPages = pages.reduce((a, b) => a < b ? a : b);
  final average  = pages.reduce((a, b) => a + b) / pages.length;
  return (maxPages: maxPages, minPages: minPages, average: average);
}

// Filter function using closure
List<Book> filterBooks(
    List<Book> books,
    bool Function(int) condition,
    ) {
  return books.where((b) => condition(b.pageCount)).toList();
}