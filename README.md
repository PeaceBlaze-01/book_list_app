# My Reading List (Flutter State & ListView App)

## What I Built
A single-screen **Book Reading List** app built in Flutter that allows users to add books with an author name, remove individual books, or clear the entire list.

## Technical Implementation
- **State Management (`setState`):** Used `StatefulWidget` and `setState()` to dynamically update the UI whenever books are added or removed from the list.
- **Model Class & `ListView.builder`:** Created a `Book` model class (`title` and `author`) and rendered the dynamic scrollable list using `ListView.builder`.
- **Empty State Handling:** Added a conditional empty state view (`books.isEmpty`) displaying an icon and helpful message whenever all items are removed from the list.
