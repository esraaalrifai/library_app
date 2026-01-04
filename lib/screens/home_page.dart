import 'package:flutter/material.dart';
import 'package:library_app/components/item.dart';
import 'package:library_app/models/book.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController authorController = TextEditingController();
  void showDialog1({Book? book}) {
    nameController.text = book?.name ?? '';
    authorController.text = book?.author ?? '';
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(book == null ? 'Add Book' : 'Edit Book'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(hintText: 'Book name'),
              ),
              TextField(
                controller: authorController,
                decoration: InputDecoration(hintText: 'Author\'s name'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (book == null) {
                  final newBook = Book(
                    name: nameController.text,
                    author: authorController.text,
                  );
                  setState(() {
                    book1.add(newBook);
                  });
                } else {
                  setState(() {
                    book.name = nameController.text;
                    book.author = authorController.text;
                  });
                }
                Navigator.pop(context);
                nameController.clear();
                authorController.clear();
              },
              child: Text('save'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('close'),
            ),
          ],
        );
      },
    );
  }

  final List<Book> book1 = [
    Book(name: 'Clean Code', author: 'Robert C. Martin'),
    Book(
      name: 'The Pragmatic Programmer',
      author: 'Andrew Hunt & David Thomas',
    ),
    Book(name: 'Design Patterns', author: 'Erich Gamma'),
    Book(name: 'Refactoring', author: 'Martin Fowler'),
    Book(name: 'You Don’t Know JS', author: 'Kyle Simpson'),
    Book(name: 'Clean Code', author: 'Robert C. Martin'),
    Book(
      name: 'The Pragmatic Programmer',
      author: 'Andrew Hunt & David Thomas',
    ),
    Book(name: 'Design Patterns', author: 'Erich Gamma'),
    Book(name: 'Refactoring', author: 'Martin Fowler'),
    Book(name: 'You Don’t Know JS', author: 'Kyle Simpson'),
  ];

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filteredBooks = book1.where((book) {
      return book.name.toLowerCase().contains(searchText.toLowerCase()) ||
          book.author.toLowerCase().contains(searchText.toLowerCase());
    }).toList();
    return SafeArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: showDialog1,
          child: Icon(Icons.add),
        ),
        body: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredBooks.length,
                itemBuilder: (context, index) {
                  final book = filteredBooks[index];
                  return CardItem(
                    book: filteredBooks[index],
                    onDelete: () {
                      setState(() {
                        book1.remove(book);
                      });
                    },
                    onEdit: () {
                      showDialog1(book: book);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
