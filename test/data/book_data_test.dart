import 'package:assignment_1_flutter_dart/assignment_1_flutter_dart.dart';
import 'package:test/test.dart';

void main() {
  group('Book Dataset', () {
    test('dataset has at least 5 books', () {
      expect(books.length, greaterThanOrEqualTo(5));
    });

    test('all books have non-empty titles', () {
      for (final book in books) {
        expect(book.title, isNotEmpty);
      }
    });

    test('all books have non-empty authors', () {
      for (final book in books) {
        expect(book.author, isNotEmpty);
      }
    });

    test('all books have positive page counts', () {
      for (final book in books) {
        expect(book.pageCount, greaterThan(0));
      }
    });

    test('dataset contains The Pragmatic Programmer', () {
      final titles = books.map((b) => b.title).toList();
      expect(titles, contains('The Pragmatic Programmer'));
    });

    test('dataset contains Clean Code', () {
      final titles = books.map((b) => b.title).toList();
      expect(titles, contains('Clean Code'));
    });
  });
}