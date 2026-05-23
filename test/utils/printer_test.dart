import 'dart:io';
import 'package:assignment_1_flutter_dart/assignment_1_flutter_dart.dart';
import 'package:test/test.dart';

void main() {
  final testBooks = [
    (title: 'Book A', author: 'Author 1', pageCount: 100),
    (title: 'Book B', author: 'Author 2', pageCount: 300),
    (title: 'Book C', author: 'Author 3', pageCount: 500),
    (title: 'Book D', author: 'Author 4', pageCount: 700),
    (title: 'Book E', author: 'Author 5', pageCount: 900),
  ];

  group('printSummary', () {
    test('prints without throwing any errors', () {
      final summary = summarizeBooks(testBooks);
      expect(
            () => printSummary(testBooks, summary),
        returnsNormally,
      );
    });

    test('summary has correct max before printing', () {
      final summary = summarizeBooks(testBooks);
      expect(summary.maxPages, equals(900));
    });

    test('summary has correct min before printing', () {
      final summary = summarizeBooks(testBooks);
      expect(summary.minPages, equals(100));
    });

    test('summary has correct average before printing', () {
      final summary = summarizeBooks(testBooks);
      expect(summary.average, equals(500.0));
    });
  });

  group('printFilteredBooks', () {
    test('prints without throwing any errors', () {
      final longBooks = filterBooks(testBooks, (pages) => pages > 500);
      expect(
            () => printFilteredBooks(longBooks),
        returnsNormally,
      );
    });

    test('filtered list has correct count before printing', () {
      final longBooks = filterBooks(testBooks, (pages) => pages > 500);
      expect(longBooks.length, equals(2));
    });

    test('filtered list has correct books before printing', () {
      final longBooks = filterBooks(testBooks, (pages) => pages > 500);
      expect(
        longBooks.map((b) => b.title),
        containsAll(['Book D', 'Book E']),
      );
    });

    test('prints empty list without throwing', () {
      final emptyBooks = filterBooks(testBooks, (pages) => pages > 1000);
      expect(
            () => printFilteredBooks(emptyBooks),
        returnsNormally,
      );
    });
  });
}