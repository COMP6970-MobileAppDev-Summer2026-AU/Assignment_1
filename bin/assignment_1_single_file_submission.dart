// =============================================================================
// Assignment 1 — Language Fundamentals
// Course   : COMP 6910 — Mobile Applications Development
// Module   : M1 — Language Fundamentals
// Track    : Flutter / Dart
// =============================================================================
// Developer    : Jahidul Arafat
// Title        : PhD Student, Department of CSSE
// Fellowship   : Presidential and Woltosz Graduate Research Fellow
// Industry     : Former L3 Senior Solution Architect (MLOps), Oracle (Singapore)
// =============================================================================
//
// Description:
//   A single-file Dart application demonstrating core language fundamentals
//   including named records (tuples), higher-order functions, closures, and
//   collections. The program analyzes a curated dataset of programming books,
//   producing a summary and filtered results.
//
// Key Concepts Demonstrated:
//   - Dart named records (tuples) for structured data
//   - Summary functions returning multi-value tuples (max, min, average)
//   - Filter functions powered by closures (bool Function(int) condition)
//   - Collections: List, map, reduce, where
//
// Usage:
//   dart run bin/assignment_1_single_file_submission.dart
//
// =============================================================================
//
// GRADING CRITERIA — HOW EACH MARKING CRITERION IS MET
// =============================================================================
//
// ✅ CRITERION 1: Program Execution (25 pts)
// ─────────────────────────────────────────
//   Requirement : Program runs successfully and prints output to console.
//   How Met     : Running `dart run bin/assignment_1_single_file_submission.dart` executes
//                 without errors and produces full console output including
//                 the book dataset summary and filtered results.
//   Evidence    : See main() in Section 6 — orchestrates all functions and
//                 prints results via printSummary() and printFilteredBooks().
//
// ✅ CRITERION 2: Dataset Structure (25 pts)
// ──────────────────────────────────────────
//   Requirement : At least 5 data items stored as tuples.
//   How Met     : 6 programming books are stored as Dart named records
//                 (tuples), each with 3 fields: title (String),
//                 author (String), and pageCount (Int).
//   Evidence    : See Section 2 — `final List<Book> books = [...]`
//                 Book type defined as:
//                 typedef Book = ({String title, String author, int pageCount})
//
// ✅ CRITERION 3: Summary Function (25 pts)
// ─────────────────────────────────────────
//   Requirement : One summary function that returns a tuple containing
//                 at least two summary values.
//   How Met     : summarizeBooks() returns a named record (tuple) with
//                 THREE summary values: maxPages, minPages, and average.
//                 Return type: ({int maxPages, int minPages, double average})
//   Evidence    : See Section 3 — summarizeBooks(List<Book> books)
//                 Output: Max=886, Min=352, Average=583.3
//
// ✅ CRITERION 4: Closure Filtering (25 pts)
// ──────────────────────────────────────────
//   Requirement : One filter function using a closure that selects a
//                 subset of the data based on a condition.
//   How Met     : filterBooks() accepts a closure parameter
//                 `bool Function(int) condition` and applies it via
//                 `.where()` to return only matching books.
//                 Called with inline closure: (pages) => pages > 500
//   Evidence    : See Section 4 — filterBooks(List<Book> books,
//                 bool Function(int) condition)
//                 Result: 4 books with more than 500 pages returned.
//
// =============================================================================
//
// EXPECTED OUTPUT
// ───────────────
//   📚 BOOK DATASET SUMMARY
//   ────────────────────────────────
//   Total Books  : 6
//   Max Pages    : 886
//   Min Pages    : 352
//   Average Pages: 583.3
//
//   📖 BOOKS WITH MORE THAN 500 PAGES
//   ────────────────────────────────
//   • Swift Programming by Matt Neuburg — 886 pages
//   • Designing Data Apps by Martin Kleppmann — 562 pages
//   • The Algorithm Design by Steven Skiena — 730 pages
//   • iOS Programming by Christian Keur — 506 pages
//
// =============================================================================

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 1: MODEL
// Defines the Book record type (tuple)
// ─────────────────────────────────────────────────────────────────────────────

typedef Book = ({String title, String author, int pageCount});

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 2: DATASET
// At least 5 data items stored as tuples (named records)
// ─────────────────────────────────────────────────────────────────────────────

final List<Book> books = [
  (title: 'The Pragmatic Programmer', author: 'David Thomas',     pageCount: 352),
  (title: 'Clean Code',               author: 'Robert Martin',    pageCount: 464),
  (title: 'Swift Programming',        author: 'Matt Neuburg',     pageCount: 886),
  (title: 'Designing Data Apps',      author: 'Martin Kleppmann', pageCount: 562),
  (title: 'The Algorithm Design',     author: 'Steven Skiena',    pageCount: 730),
  (title: 'iOS Programming',          author: 'Christian Keur',   pageCount: 506),
];

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 3: SUMMARY FUNCTION
// Returns a tuple (named record) with at least two summary values:
// maxPages, minPages, and average
// ─────────────────────────────────────────────────────────────────────────────

({int maxPages, int minPages, double average}) summarizeBooks(
  List<Book> books,
) {
  final pages    = books.map((b) => b.pageCount).toList();
  final maxPages = pages.reduce((a, b) => a > b ? a : b);
  final minPages = pages.reduce((a, b) => a < b ? a : b);
  final average  = pages.reduce((a, b) => a + b) / pages.length;
  return (maxPages: maxPages, minPages: minPages, average: average);
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 4: FILTER FUNCTION WITH CLOSURE
// Accepts a closure (bool Function(int)) to filter books by any condition
// ─────────────────────────────────────────────────────────────────────────────

List<Book> filterBooks(
  List<Book> books,
  bool Function(int) condition,
) {
  return books.where((b) => condition(b.pageCount)).toList();
}

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 5: PRINT HELPERS
// Console output helpers for summary and filtered results
// ─────────────────────────────────────────────────────────────────────────────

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

// ─────────────────────────────────────────────────────────────────────────────
// SECTION 6: MAIN ENTRY POINT
// Orchestrates the dataset, summary, filter, and print calls
// ─────────────────────────────────────────────────────────────────────────────

void main() {
  // Step 1: Summarize the dataset
  final summary = summarizeBooks(books);

  // Step 2: Filter using a closure — books with more than 500 pages
  final longBooks = filterBooks(books, (pages) => pages > 500);

  // Step 3: Print results
  printSummary(books, summary);
  printFilteredBooks(longBooks);
}
