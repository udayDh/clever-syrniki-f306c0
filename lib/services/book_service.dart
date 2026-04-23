import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../utils/storage.dart';

class BookService extends ChangeNotifier {
  List<Book> books = [];
  bool loading = true;

  BookService() {
    loadBooks();
  }

  Future<void> loadBooks() async {
    books = await Storage.loadBooks();
    loading = false;
    notifyListeners();
  }

  Future<void> addBook(Book book) async {
    books.add(book);
    await Storage.saveBooks(books);
    notifyListeners();
  }

  Future<void> deleteBook(int index) async {
    books.removeAt(index);
    await Storage.saveBooks(books);
    notifyListeners();
  }

  Future<void> toggleIssue(int index) async {
    books[index].issued = !books[index].issued;
    await Storage.saveBooks(books);
    notifyListeners();
  }

  Future<void> updateBook(int index, Book book) async {
    books[index] = book;
    await Storage.saveBooks(books);
    notifyListeners();
  }
}
