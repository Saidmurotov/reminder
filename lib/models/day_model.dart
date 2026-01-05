/// Model representing a single word with transcriptions
class Word {
  final String hanzi;
  final String pinyin;
  final String translationEn;
  final String translationUz;

  Word({
    required this.hanzi,
    required this.pinyin,
    required this.translationEn,
    required this.translationUz,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      hanzi: json['hanzi'],
      pinyin: json['pinyin'],
      translationEn: json['translationEn'] ?? json['en'] ?? '',
      translationUz: json['translationUz'] ?? json['uz'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'hanzi': hanzi,
      'pinyin': pinyin,
      'translationEn': translationEn,
      'translationUz': translationUz,
    };
  }
}

/// Model representing a grammar rule with formula and examples
class GrammarRule {
  final String formula;
  final String explanationEn;
  final String explanationUz;
  final String exampleHanzi;
  final String examplePinyin;
  final String exampleEn;
  final String exampleUz;

  GrammarRule({
    required this.formula,
    required this.explanationEn,
    required this.explanationUz,
    required this.exampleHanzi,
    required this.examplePinyin,
    required this.exampleEn,
    required this.exampleUz,
  });

  factory GrammarRule.fromJson(Map<String, dynamic> json) {
    return GrammarRule(
      formula: json['formula'],
      explanationEn: json['explanationEn'] ?? json['enExplanation'] ?? '',
      explanationUz: json['explanationUz'] ?? json['uzExplanation'] ?? '',
      exampleHanzi: json['exampleHanzi'],
      examplePinyin: json['examplePinyin'],
      exampleEn: json['exampleEn'],
      exampleUz: json['exampleUz'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'formula': formula,
      'explanationEn': explanationEn,
      'explanationUz': explanationUz,
      'exampleHanzi': exampleHanzi,
      'examplePinyin': examplePinyin,
      'exampleEn': exampleEn,
      'exampleUz': exampleUz,
    };
  }
}

/// Model representing a single day in the 90-day HSK learning journey
class DayModel {
  final int dayNumber;
  final List<Word> words;
  final List<GrammarRule> grammarRules;
  final String videoUrl;
  final String videoSource; // Source name: Yoyo Chinese, Mandarin Corner, etc.
  final String videoTitle; // Specific lesson title
  final String listening;
  final String speaking;
  final String speakingTarget; // The target Chinese text for comparison
  bool isCompleted;

  DayModel({
    required this.dayNumber,
    required this.words,
    required this.grammarRules,
    required this.videoUrl,
    required this.videoSource,
    required this.videoTitle,
    required this.listening,
    required this.speaking,
    required this.speakingTarget,
    this.isCompleted = false,
  });

  /// Create DayModel from JSON
  factory DayModel.fromJson(Map<String, dynamic> json) {
    return DayModel(
      dayNumber: json['dayNumber'] as int,
      words: (json['words'] as List).map((w) => Word.fromJson(w)).toList(),
      grammarRules: (json['grammarRules'] as List)
          .map((g) => GrammarRule.fromJson(g))
          .toList(),
      videoUrl: json['videoUrl'] as String,
      videoSource: json['videoSource'] as String? ?? 'YouTube',
      videoTitle: json['videoTitle'] as String? ?? 'HSK Lesson',
      listening: json['listening'] as String,
      speaking: json['speaking'] as String,
      speakingTarget: json['speakingTarget'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  /// Convert DayModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'dayNumber': dayNumber,
      'words': words.map((w) => w.toJson()).toList(),
      'grammarRules': grammarRules.map((g) => g.toJson()).toList(),
      'videoUrl': videoUrl,
      'videoSource': videoSource,
      'videoTitle': videoTitle,
      'listening': listening,
      'speaking': speaking,
      'speakingTarget': speakingTarget,
      'isCompleted': isCompleted,
    };
  }

  /// Mark this day as completed
  void markCompleted() {
    isCompleted = true;
  }

  /// Get HSK level for this day
  int get hskLevel {
    if (dayNumber <= 30) return 1;
    if (dayNumber <= 60) return 2;
    return 3;
  }

  /// Get phase description
  String getPhaseDescription(String lang) {
    if (lang == 'uz') {
      if (dayNumber <= 30) return 'HSK 1 - Asoslar';
      if (dayNumber <= 60) return 'HSK 2 - Kundalik suhbat';
      return 'HSK 3 - O\'rta daraja';
    } else {
      if (dayNumber <= 30) return 'HSK 1 - Basics';
      if (dayNumber <= 60) return 'HSK 2 - Daily Conversation';
      return 'HSK 3 - Intermediate';
    }
  }
}
