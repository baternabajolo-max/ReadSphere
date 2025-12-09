
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:myapp/src/models/book.dart';
import 'package:myapp/src/providers/temp_data_provider.dart';

class MyShelfScreen extends StatefulWidget {
  const MyShelfScreen({super.key});

  @override
  State<MyShelfScreen> createState() => _MyShelfScreenState();
}

class _MyShelfScreenState extends State<MyShelfScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final books = TempDataProvider().books;

    final currentlyReading = books.where((book) => book.shelf == 'Currently Reading').toList();
    final wantToRead = books.where((book) => book.shelf == 'Want to Read').toList();
    final finished = books.where((book) => book.shelf == 'Finished').toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colorScheme.onPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'My Shelf',
          style: textTheme.headlineSmall?.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: colorScheme.primary.withAlpha(204),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: colorScheme.onPrimary,
          unselectedLabelColor: colorScheme.onPrimary.withAlpha(178),
          indicatorColor: colorScheme.onPrimary,
          tabs: const [
            Tab(text: 'Reading'),
            Tab(text: 'Want to Read'),
            Tab(text: 'Finished'),
          ],
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colorScheme.primary,
              colorScheme.secondary,
            ],
          ),
        ),
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildShelfGrid(context, currentlyReading),
            _buildShelfGrid(context, wantToRead),
            _buildShelfGrid(context, finished),
          ],
        ),
      ),
    );
  }

  Widget _buildShelfGrid(BuildContext context, List<Book> books) {
    if (books.isEmpty) {
      return Center(
        child: Text(
          'No books on this shelf yet.',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.7,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return GestureDetector(
          onTap: () => context.go('/book/${book.id}'),
          child: Card(
            elevation: 4.0,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
            child: GridTile(
              footer: GridTileBar(
                backgroundColor: Colors.black54,
                title: Text(
                  book.title,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  book.author,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              child: Image.network(
                book.coverImg,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.book, size: 50),
              ),
            ),
          ),
        );
      },
    );
  }
}
