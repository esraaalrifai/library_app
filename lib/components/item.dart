import 'package:flutter/material.dart';
import 'package:library_app/models/book.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.book,
    required this.onDelete,
    required this.onEdit,
  });
  final Book book;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: .circular(8)),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Icon(Icons.book, size: 32),
        title: Text(book.name, style: TextStyle(fontSize: 20)),
        subtitle: Text(book.author),
        trailing: SizedBox(
          width: 96,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: onEdit,
                icon: Icon(Icons.edit),
              ),
              IconButton(onPressed: onDelete, icon: Icon(Icons.delete)),
            ],
          ),
        ),
      ),
    );
  }
}
