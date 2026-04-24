import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:memory_cards/utils/colors.dart';
import 'package:memory_cards/widgets/highlighted_text.dart';
import '../models/entry.dart';

class EntryCard extends StatefulWidget {
  final Entry entry;
  final String searchQuery;

  const EntryCard({super.key, required this.entry, this.searchQuery = ''});

  @override
  State<EntryCard> createState() => _EntryCardState();
}

class _EntryCardState extends State<EntryCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.surfaceColor.withValues(alpha: 0.9),
      margin: EdgeInsets.only(top: 16, bottom: 16),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                color: context.primaryColor,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Expanded(
                          child: HighlightedText(
                            text: widget.entry.title,
                            searchQuery: widget.searchQuery,
                            textStyle: Theme.of(context).textTheme.titleLarge!
                                .copyWith(fontWeight: FontWeight.bold, color: context.primaryColor),
                            wrap: isExpanded,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(left: 16),
                          child: Row(
                            children: [
                              Icon(
                                Icons.auto_stories,
                                size: 16,
                                color: context.accentColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                DateFormat(
                                  'EEEE, d MMM yyyy',
                                ).format(widget.entry.date),
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: context.accentColor, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isExpanded = !isExpanded;
                        });
                      },
                      child: HighlightedText(
                        text: widget.entry.text,
                        searchQuery: widget.searchQuery,
                        textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: context.secondaryColor),
                        wrap: isExpanded,
                      ),
                    ),


                    if (widget.entry.tags.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        children: widget.entry.tags
                            .map(
                              (tag) => Chip(
                                label: Text(tag, style: TextStyle(
                                  color: context.primaryColor
                                ),),
                                backgroundColor: tagColor(
                                  tag,
                                ).withValues(alpha: 0.08),
                                side: BorderSide(color: tagColor(tag)),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
