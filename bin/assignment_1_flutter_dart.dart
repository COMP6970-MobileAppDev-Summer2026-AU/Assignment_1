import 'package:assignment_1_flutter_dart/assignment_1_flutter_dart.dart';

void main() {
  final summary    = summarizeBooks(books);
  final longBooks  = filterBooks(books, (pages) => pages > 500);

  printSummary(books, summary);
  printFilteredBooks(longBooks);
}