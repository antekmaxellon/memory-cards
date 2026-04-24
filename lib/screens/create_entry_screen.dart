import 'package:flutter/material.dart';
import 'package:memory_cards/utils/colors.dart';
import '../data/sample_entries.dart';
import '../models/entry.dart';

class CreateEntryScreen extends StatefulWidget {
  const CreateEntryScreen({super.key});

  @override
  State<CreateEntryScreen> createState() => _CreateEntryScreenState();
}

class _CreateEntryScreenState extends State<CreateEntryScreen> {
  Future<bool?> _showBackDialog() {
    return showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure?'),
          content: const Text('Are you sure you want to leave this page?'),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Nevermind'),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Leave'),
              onPressed: () {
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
    );
  }

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  final Set<String> _selectedTags = {};

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final uniqueId = DateTime.now().millisecondsSinceEpoch;
      Navigator.pop(
        context,
        Entry(
          id: uniqueId.toString(),
          title: _titleController.text.trim(),
          text: _noteController.text.trim(),
          date: _selectedDate,
          tags: _selectedTags.toList(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) {
          return;
        }
        final bool shouldPop = await _showBackDialog() ?? false;
        if (context.mounted && shouldPop) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text("Add memory"),
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.primaryColor.withValues(alpha: 0.5),
                  width: 1.5,
                ),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.arrow_back, size: 20),
                color: context.primaryColor,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Card(
                      color: context.surfaceColor.withValues(alpha: 0.9),
                      child: Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                          child: TextFormField(
                            controller: _titleController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hint: Text(
                                "Title...",
                                style: TextStyle(
                                  color: context.secondaryColor,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter some text';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Card(
                      color: context.surfaceColor.withValues(alpha: 0.9),
                      child: Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                          child: TextFormField(
                            controller: _noteController,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hint: Text(
                                "Description...",
                                style: TextStyle(
                                  color: context.secondaryColor,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter some text';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _pickDate,
                      icon: Icon(
                        Icons.calendar_today,
                        color: context.surfaceColor,
                      ),
                      label: Text(
                        'Date: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                        style: TextStyle(color: context.surfaceColor),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: context.primaryColor,
                      ),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: Text(
                        "Tags",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.center,
                      children: availableTags.map((tag) {
                        return FilterChip(
                          label: Text(
                            tag,
                            style: TextStyle(
                              color: _selectedTags.contains(tag)
                                  ? context.primaryColor
                                  : context.secondaryColor,
                            ),
                          ),
                          showCheckmark: false,
                          selectedColor: tagColor(tag).withValues(alpha: 0.05),
                          selected: _selectedTags.contains(tag),
                          onSelected: (selected) {
                            setState(() {
                              if (!selected) {
                                _selectedTags.remove(tag);
                              } else {
                                _selectedTags.add(tag);
                              }
                            });
                          },
                          backgroundColor: _selectedTags.contains(tag)
                              ? tagColor(tag).withValues(alpha: 0.05)
                              : context.surfaceColor,
                          side: BorderSide(
                            color: _selectedTags.contains(tag)
                                ? tagColor(tag)
                                : context.secondaryColor,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
                Card(
                  margin: null,
                  color: context.primaryColor,
                  child: ListTile(
                    onTap: _save,
                    titleAlignment: ListTileTitleAlignment.center,
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_task, color: context.surfaceColor),
                        SizedBox(width: 8,),
                        Text("Add", style: TextStyle(color: context.surfaceColor, fontWeight: FontWeight.bold),)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
