import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BookListScreen(),
    );
  }
}

// Model class representing a Book item
class Book {
  String title;
  String author;

  Book({required this.title, required this.author});
}

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  // List built using the Book model class
  List<Book> books = [
    Book(title: 'Atomic Habits', author: 'James Clear'),
    Book(title: 'The Alchemist', author: 'Paulo Coelho'),
    Book(title: 'Deep Work', author: 'Cal Newport'),
  ];

  // Controllers to read user input
  TextEditingController titleController = TextEditingController();
  TextEditingController authorController = TextEditingController();

  // Add a new book using setState
  void addBook() {
    if (titleController.text.isNotEmpty) {
      setState(() {
        books.add(
          Book(
            title: titleController.text,
            author: authorController.text.isEmpty
                ? 'Unknown Author'
                : authorController.text,
          ),
        );
      });
      titleController.clear();
      authorController.clear();
    }
  }

  // Remove a book using setState
  void removeBook(int index) {
    setState(() {
      books.removeAt(index);
    });
  }

  // Clear all books at once to easily view the empty state
  void clearAllBooks() {
    setState(() {
      books.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reading List'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          if (books.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              tooltip: 'Clear All',
              onPressed: clearAllBooks,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input field for Book Title
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'Enter book title...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // Input field for Author Name and Add button in a Row
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: authorController,
                    decoration: const InputDecoration(
                      hintText: 'Author name...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: addBook,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 18,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Empty State when list is clear, otherwise ListView.builder
            Expanded(
              child: books.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.menu_book_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Your reading list is empty!',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Add a book above to get started.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: books.length,
                      itemBuilder: (context, index) {
                        final book = books[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Colors.indigo,
                              child: Icon(
                                Icons.book,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              book.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text('By ${book.author}'),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => removeBook(index),
                            ),
                          ),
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
