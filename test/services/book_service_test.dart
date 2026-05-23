import 'package:assignment_1_flutter_dart/assignment_1_flutter_dart.dart';
import 'package:test/test.dart';

void main() {
  // Controlled test dataset
  final testBooks = [
    (title: 'Book A', author: 'Author 1', pageCount: 100),
    (title: 'Book B', author: 'Author 2', pageCount: 300),
    (title: 'Book C', author: 'Author 3', pageCount: 500),
    (title: 'Book D', author: 'Author 4', pageCount: 700),
    (title: 'Book E', author: 'Author 5', pageCount: 900),
  ];

  // ─────────────────────────────────────────────
  // SUMMARY TESTS
  // ─────────────────────────────────────────────

  group('summarizeBooks', () {
    test('returns correct max pages', () {
      expect(summarizeBooks(testBooks).maxPages, equals(900));
    });

    test('returns correct min pages', () {
      expect(summarizeBooks(testBooks).minPages, equals(100));
    });

    test('returns correct average', () {
      expect(summarizeBooks(testBooks).average, equals(500.0));
    });

    test('works with single book', () {
      final single = [(title: 'Solo', author: 'Author', pageCount: 200)];
      final result = summarizeBooks(single);
      expect(result.maxPages, equals(200));
      expect(result.minPages, equals(200));
      expect(result.average, equals(200.0));
    });

    test('works with two books', () {
      final two = [
        (title: 'Book A', author: 'Author 1', pageCount: 100),
        (title: 'Book B', author: 'Author 2', pageCount: 300),
      ];
      final result = summarizeBooks(two);
      expect(result.maxPages, equals(300));
      expect(result.minPages, equals(100));
      expect(result.average, equals(200.0));
    });
  });

  // ─────────────────────────────────────────────
  // FILTER TESTS
  // ─────────────────────────────────────────────

  group('filterBooks', () {
    test('filters books with more than 500 pages', () {
      final result = filterBooks(testBooks, (pages) => pages > 500);
      expect(result.length, equals(2));
      expect(result.map((b) => b.title), containsAll(['Book D', 'Book E']));
    });

    test('filters books with less than 300 pages', () {
      final result = filterBooks(testBooks, (pages) => pages < 300);
      expect(result.length, equals(1));
      expect(result.first.title, equals('Book A'));
    });

    test('filters books equal to 500 pages', () {
      final result = filterBooks(testBooks, (pages) => pages == 500);
      expect(result.length, equals(1));
      expect(result.first.title, equals('Book C'));
    });

    test('returns empty list when no books match', () {
      final result = filterBooks(testBooks, (pages) => pages > 1000);
      expect(result, isEmpty);
    });

    test('returns all books when all match', () {
      final result = filterBooks(testBooks, (pages) => pages > 0);
      expect(result.length, equals(testBooks.length));
    });
  });
}