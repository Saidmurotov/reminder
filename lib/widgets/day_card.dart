import 'package:flutter/material.dart';
import '../models/day_model.dart';
import '../services/app_localizations.dart';
import '../services/language_provider.dart';

/// Card widget to display a day in the list
class DayCard extends StatelessWidget {
  final DayModel day;
  final VoidCallback onTap;

  const DayCard({super.key, required this.day, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: LanguageProvider.instance.languageNotifier,
      builder: (context, lang, child) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  // Day number circle
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: day.isCompleted
                          ? const Color(0xFF27AE60)
                          : const Color(0xFFC0392B).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${day.dayNumber}',
                        style: TextStyle(
                          color: day.isCompleted
                              ? Colors.white
                              : const Color(0xFFC0392B),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Day info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${AppLocalizations.get('day')} ${day.dayNumber}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          day.getPhaseDescription(lang),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _getPreviewText(day, lang),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Completion indicator
                  if (day.isCompleted)
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFF27AE60),
                      size: 32,
                    )
                  else
                    Icon(
                      Icons.circle_outlined,
                      color: Colors.grey[400],
                      size: 32,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _getPreviewText(DayModel day, String lang) {
    if (day.words.isEmpty) return '';
    final firstWords = day.words.take(3).map((w) => w.hanzi).join(', ');
    return firstWords;
  }
}
