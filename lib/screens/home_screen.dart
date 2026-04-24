import 'package:flutter/material.dart';
import 'package:memory_cards/screens/settings_screen.dart';
import 'package:memory_cards/utils/colors.dart';
import '../models/entry.dart';
import '../widgets/entry_card.dart';
import 'create_entry_screen.dart';
import '../widgets/empty_list.dart';
import '../utils/storage.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Entry> _entries = [];
  bool showFavorites = false;
  bool isSearching = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    final saved = await loadEntries();
    setState(() => _entries = saved);
  }

  Future _showDeleteDialog() async {
    return await showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text("Delete entry?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _toggleFavorite(int index) {
    setState(() {
      _entries[index].favorite = !_entries[index].favorite;
    });
    saveEntries(_entries);
  }

  @override
  Widget build(BuildContext context) {
    final entriesToShow = _entries.where((entry) {
      final matchesFavorite = !showFavorites || entry.favorite;
      final matchesSearch =
          _searchQuery.isEmpty ||
          entry.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          entry.text.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesFavorite && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: isSearching
            ? Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: context.surfaceColor,
                  border: Border.all(
                    color: context.primaryColor.withValues(alpha: 0.1),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: context.primaryColor.withValues(alpha: 0.1),
                      blurRadius: 5,
                      spreadRadius: 1,
                      offset: const Offset(0.5, 0.5),
                    ),
                  ],
                ),
                padding: EdgeInsets.only(left: 16),
                child: TextField(
                  autofocus: true,
                  cursorWidth: 1,
                  cursorHeight: 20,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: context.primaryColor,
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    hint: Text(
                      "Search...",
                      style: TextStyle(
                        color: context.primaryColor,
                        fontSize: 14,
                      ),
                    ),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
              )
            : Text('Memory Cards'),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) {
                  _searchQuery = '';
                }
              });
            },
            icon: Icon(
              isSearching ? Icons.close : Icons.search,
              color: context.accentColor,
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                showFavorites = !showFavorites;
              });
            },
            icon: Icon(
              showFavorites ? Icons.favorite : Icons.favorite_outline,
              color: context.accentColor,
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen()),
              );
            },
            icon: Icon(Icons.settings_outlined, color: context.accentColor),
          ),
        ],
      ),
      body: _entries.isEmpty
          ? EmptyList()
          : ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: entriesToShow.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: ValueKey(entriesToShow[index].id),
                  background: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 16),
                    child: entriesToShow[index].favorite
                        ? Icon(Icons.favorite, color: Color(0xFF20504e))
                        : Icon(
                            Icons.favorite_outline,
                            color: Color(0xFF20504e),
                          ),
                  ),
                  secondaryBackground: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 16),
                    child: const Icon(Icons.delete, color: Colors.red),
                  ),

                  confirmDismiss: (direction) async {
                    if (direction == DismissDirection.endToStart) {
                      final bool confirmed = await _showDeleteDialog();
                      return confirmed;
                    } else {
                      _toggleFavorite(_entries.indexOf(entriesToShow[index]));
                      return false;
                    }
                  },
                  onDismissed: (direction) {
                    final Entry deletedItem = entriesToShow[index];
                    final int originalIndex = _entries.indexOf(deletedItem);

                    setState(() => _entries.removeAt(originalIndex));
                    saveEntries(_entries);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Item deleted'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            setState(() {
                              _entries.insert(originalIndex, deletedItem);
                              saveEntries(_entries);
                            });
                          },
                        ),
                        persist: false,
                      ),
                    );
                  },
                  child: EntryCard(
                    entry: entriesToShow[index],
                    searchQuery: _searchQuery,
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newEntry = await Navigator.push<Entry>(
            context,
            MaterialPageRoute(builder: (_) => CreateEntryScreen()),
          );
          if (newEntry != null) {
            setState(() {
              _entries.insert(0, newEntry);
              _entries.sort((a, b) => b.date.compareTo(a.date));
              saveEntries(_entries);
            });
          }
        },
        tooltip: 'Add memory',
        child: Icon(Icons.add),
      ),
    );
  }
}
