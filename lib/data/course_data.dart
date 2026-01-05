import '../models/day_model.dart';

/// Singleton class containing the complete 90-day HSK curriculum
class CourseData {
  static final CourseData _instance = CourseData._internal();
  factory CourseData() => _instance;
  CourseData._internal();

  /// Get the singleton instance
  static CourseData get instance => _instance;

  /// Complete 90-day curriculum
  final List<DayModel> _allDays = [
    // ==================== PHASE 1: HSK 1 (Days 1-30) ====================
    DayModel(
      dayNumber: 1,
      words: [
        Word(
          hanzi: '我',
          pinyin: 'wǒ',
          translationEn: 'I / Me',
          translationUz: 'Men',
        ),
        Word(
          hanzi: '你',
          pinyin: 'nǐ',
          translationEn: 'You',
          translationUz: 'Sen',
        ),
        Word(
          hanzi: '他',
          pinyin: 'tā',
          translationEn: 'He',
          translationUz: 'U (o\'g\'il bola)',
        ),
        Word(
          hanzi: '她',
          pinyin: 'tā',
          translationEn: 'She',
          translationUz: 'U (qiz bola)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Subject] + 是 + [Noun]',
          explanationEn:
              'The verb 是 (shì) is used to link two nouns, similar to "to be" in English.',
          explanationUz:
              '是 (shì) fe\'li ikki otni bog\'lash uchun ishlatiladi, o\'zbek tilidagi "-dir" qo\'shimchasi kabi.',
          exampleHanzi: '我是学生',
          examplePinyin: 'Wǒ shì xuésheng',
          exampleEn: 'I am a student',
          exampleUz: 'Men talabaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Unit 1: Greeting" videosini ko\'ring',
      listening: '我，你，他，她',
      speaking: 'Introduce yourself using 我是 + [Name].',
      speakingTarget: '我是学生',
    ),
    DayModel(
      dayNumber: 2,
      words: [
        Word(
          hanzi: '好',
          pinyin: 'hǎo',
          translationEn: 'Good',
          translationUz: 'Yaxshi',
        ),
        Word(
          hanzi: '很',
          pinyin: 'hěn',
          translationEn: 'Very',
          translationUz: 'Juda',
        ),
        Word(
          hanzi: '不',
          pinyin: 'bù',
          translationEn: 'No / Not',
          translationUz: 'Yo\'q / Emas',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Subject] + 很 + [Adjective]',
          explanationEn:
              'Basic adjectives in Chinese usually require the adverb 很 (hěn) even if "very" is not intended.',
          explanationUz:
              'Xitoy tilida sifatlar oldidan odatda 很 (hěn) ravishi ishlatiladi, hatto "juda" ma\'nosida bo\'lmasa ham.',
          exampleHanzi: '我很好',
          examplePinyin: 'Wǒ hěn hǎo',
          exampleEn: 'I am (very) good',
          exampleUz: 'Men yaxshiman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Basic Adjectives" videosini ko\'ring',
      listening: '很好，不好',
      speaking: 'Say "I am very good" in Chinese.',
      speakingTarget: '我很好',
    ),
    DayModel(
      dayNumber: 3,
      words: [
        Word(
          hanzi: '吗',
          pinyin: 'ma',
          translationEn: 'question particle',
          translationUz: 'savol yuklamasi',
        ),
        Word(
          hanzi: '呢',
          pinyin: 'ne',
          translationEn: 'how about?',
          translationUz: 'siz-chi?',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Sentence] + 吗？',
          explanationEn:
              'Turning a statement into a yes/no question by adding 吗 at the end.',
          explanationUz:
              'Gap oxiriga 吗 qo\'shish orqali darak gapni so\'roq gapga aylantirish.',
          exampleHanzi: '你好吗？',
          examplePinyin: 'Nǐ hǎo ma?',
          exampleEn: 'Are you well? / How are you?',
          exampleUz: 'Yaxshimisiz?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Questions with Ma" videosini ko\'ring',
      listening: '你好吗？',
      speaking: 'Ask "How are you?" and answer.',
      speakingTarget: '你好吗',
    ),
    DayModel(
      dayNumber: 4,
      words: [
        Word(
          hanzi: '有',
          pinyin: 'yǒu',
          translationEn: 'to have / there is',
          translationUz: 'bor / ega bo\'lmoq',
        ),
        Word(
          hanzi: '没有',
          pinyin: 'méiyǒu',
          translationEn: 'not have / there is not',
          translationUz: 'yo\'q / emas',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Subject] + 有 + [Object]',
          explanationEn: 'Expressing possession or existence.',
          explanationUz: 'Egalik yoki mavjudlikni ifodalash.',
          exampleHanzi: '我有书',
          examplePinyin: 'Wǒ yǒu shū',
          exampleEn: 'I have a book',
          exampleUz: 'Menda kitob bor',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Possession with You" videosini ko\'ring',
      listening: '我有书，我没有书',
      speaking: 'Talk about what you have.',
      speakingTarget: '我有书',
    ),
    DayModel(
      dayNumber: 5,
      words: [
        Word(
          hanzi: '这',
          pinyin: 'zhè',
          translationEn: 'this',
          translationUz: 'bu',
        ),
        Word(
          hanzi: '那',
          pinyin: 'nà',
          translationEn: 'that',
          translationUz: 'u / o\'sha',
        ),
        Word(
          hanzi: '什么',
          pinyin: 'shénme',
          translationEn: 'what',
          translationUz: 'nima',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '这是 + [Noun] / 那是 + [Noun]',
          explanationEn: 'Using demonstrative pronouns with 是.',
          explanationUz: 'Ko\'rsatish olmoshlarini 是 bilan ishlatish.',
          exampleHanzi: '这是什么？',
          examplePinyin: 'Zhè shì shénme?',
          exampleEn: 'What is this?',
          exampleUz: 'Bu nima?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Demonstrative Pronouns" videosini ko\'ring',
      listening: '这是什么？',
      speaking: 'Ask "What is this?" and answer.',
      speakingTarget: '这是什么',
    ),
    DayModel(
      dayNumber: 6,
      words: [
        Word(
          hanzi: '一',
          pinyin: 'yī',
          translationEn: 'one',
          translationUz: 'bir',
        ),
        Word(
          hanzi: '二',
          pinyin: 'èr',
          translationEn: 'two',
          translationUz: 'ikki',
        ),
        Word(
          hanzi: '三',
          pinyin: 'sān',
          translationEn: 'three',
          translationUz: 'uch',
        ),
        Word(
          hanzi: '四',
          pinyin: 'sì',
          translationEn: 'four',
          translationUz: 'to\'rt',
        ),
        Word(
          hanzi: '五',
          pinyin: 'wǔ',
          translationEn: 'five',
          translationUz: 'besh',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Counting 1-5',
          explanationEn: 'Basic Chinese numbers from one to five.',
          explanationUz:
              'Xitoy tilida birdan beshgacha bo\'lgan asosiy sonlar.',
          exampleHanzi: '三个学生',
          examplePinyin: 'Sān gè xuésheng',
          exampleEn: 'Three students',
          exampleUz: 'Uchta talaba',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle: 'Slow Chinese kanalidan "Counting 1-5" videosini ko\'ring',
      listening: '一，二，三，四，五',
      speaking: 'Count from 1 to 5.',
      speakingTarget: '一二三四五',
    ),
    DayModel(
      dayNumber: 7,
      words: [
        Word(
          hanzi: '六',
          pinyin: 'liù',
          translationEn: 'six',
          translationUz: 'olti',
        ),
        Word(
          hanzi: '七',
          pinyin: 'qī',
          translationEn: 'seven',
          translationUz: 'yetti',
        ),
        Word(
          hanzi: '八',
          pinyin: 'bā',
          translationEn: 'eight',
          translationUz: 'sakkiz',
        ),
        Word(
          hanzi: '九',
          pinyin: 'jiǔ',
          translationEn: 'nine',
          translationUz: 'to\'qqiz',
        ),
        Word(
          hanzi: '十',
          pinyin: 'shí',
          translationEn: 'ten',
          translationUz: 'o\'n',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Counting 6-10',
          explanationEn: 'Basic Chinese numbers from six to ten.',
          explanationUz:
              'Xitoy tilida oltidan o\'ngacha bo\'lgan asosiy sonlar.',
          exampleHanzi: '十个老师',
          examplePinyin: 'Shí gè lǎoshī',
          exampleEn: 'Ten teachers',
          exampleUz: 'O\'nta o\'qituvchi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle: 'Yoyo Chinese kanalidan "Counting 6-10" videosini ko\'ring',
      listening: '六，七，八，九，十',
      speaking: 'Count from 1 to 10.',
      speakingTarget: '一二三四五六七八九十',
    ),
    DayModel(
      dayNumber: 8,
      words: [
        Word(
          hanzi: '人',
          pinyin: 'rén',
          translationEn: 'person',
          translationUz: 'kishi',
        ),
        Word(
          hanzi: '学生',
          pinyin: 'xuésheng',
          translationEn: 'student',
          translationUz: 'talaba',
        ),
        Word(
          hanzi: '老师',
          pinyin: 'lǎoshī',
          translationEn: 'teacher',
          translationUz: 'o\'qituvchi',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Noun] + [Noun]',
          explanationEn: 'Combining nouns for professions or descriptions.',
          explanationUz: 'Kasb yoki tavsif uchun otlarni birlashtirish.',
          exampleHanzi: '他是老师',
          examplePinyin: 'Tā xxx lǎoshī',
          exampleEn: 'He is a teacher',
          exampleUz: 'U o\'qituvchi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle: 'Mandarin Corner kanalidan "Professions" videosini ko\'ring',
      listening: '学生，老师',
      speaking: 'Describe people using common nouns.',
      speakingTarget: '他是老师',
    ),
    DayModel(
      dayNumber: 9,
      words: [
        Word(
          hanzi: '书',
          pinyin: 'shū',
          translationEn: 'book',
          translationUz: 'kitob',
        ),
        Word(
          hanzi: '桌子',
          pinyin: 'zhuōzi',
          translationEn: 'table',
          translationUz: 'stol',
        ),
        Word(
          hanzi: '椅子',
          pinyin: 'yǐzi',
          translationEn: 'chair',
          translationUz: 'stul',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Measure word "个" (gè)',
          explanationEn:
              'The most common measure word in Chinese, used for many objects.',
          explanationUz:
              'Xitoy tilidagi eng ko\'p ishlatiladigan sanash so\'zi (ge).',
          exampleHanzi: '一个桌子',
          examplePinyin: 'Yī gè zhuōzi',
          exampleEn: 'One table',
          exampleUz: 'Bitta stol',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle: 'Slow Chinese kanalidan "Measure Word Ge" videosini ko\'ring',
      listening: '一个书，一个桌子',
      speaking: 'Name objects around you with measure words.',
      speakingTarget: '一个椅子',
    ),
    DayModel(
      dayNumber: 10,
      words: [
        Word(
          hanzi: '中国',
          pinyin: 'Zhōngguó',
          translationEn: 'China',
          translationUz: 'Xitoy',
        ),
        Word(
          hanzi: '美国',
          pinyin: 'Měiguó',
          translationEn: 'USA',
          translationUz: 'AQSH',
        ),
        Word(
          hanzi: '人',
          pinyin: 'rén',
          translationEn: 'person',
          translationUz: 'kishi',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Country] + 人',
          explanationEn:
              'Forming nationalities by adding 人 to the country name.',
          explanationUz:
              'Mamlakat nomiga 人 qo\'shish orqali millatni ifodalash.',
          exampleHanzi: '中国人',
          examplePinyin: 'Zhōngguórén',
          exampleEn: 'Chinese person',
          exampleUz: 'Xitoylik',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Countries and Nationalities" videosini ko\'ring',
      listening: '中国人，美国人',
      speaking: 'Say your nationality and where you are from.',
      speakingTarget: '我是中国人',
    ),

    // Days 11-15: Family and Basic Verbs
    DayModel(
      dayNumber: 11,
      words: [
        Word(
          hanzi: '爸爸',
          pinyin: 'bàba',
          translationEn: 'dad',
          translationUz: 'dada',
        ),
        Word(
          hanzi: '妈妈',
          pinyin: 'māma',
          translationEn: 'mom',
          translationUz: 'oyi',
        ),
        Word(
          hanzi: '家',
          pinyin: 'jiā',
          translationEn: 'family/home',
          translationUz: 'oila/uy',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Possessive] + 家',
          explanationEn: 'Talking about one\'s family or home.',
          explanationUz: 'Oila yoki uy haqida gapirish.',
          exampleHanzi: '我爱我的家',
          examplePinyin: 'Wǒ ài wǒ de jiā',
          exampleEn: 'I love my family/home',
          exampleUz: 'Men oilamni/uyimni sevaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Family Members" videosini ko\'ring',
      listening: '爸爸，妈妈，我的家',
      speaking: 'Introduce your family members.',
      speakingTarget: '这是我妈妈',
    ),
    DayModel(
      dayNumber: 12,
      words: [
        Word(
          hanzi: '哥哥',
          pinyin: 'gēge',
          translationEn: 'older brother',
          translationUz: 'aka',
        ),
        Word(
          hanzi: '姐姐',
          pinyin: 'jiějie',
          translationEn: 'older sister',
          translationUz: 'opa',
        ),
        Word(
          hanzi: '弟弟',
          pinyin: 'dìdi',
          translationEn: 'younger brother',
          translationUz: 'uka',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Family Title + Name',
          explanationEn: 'Using family titles to address siblings.',
          explanationUz:
              'Akalar/opalarni chaqirish uchun oilaviy unvonlardan foydalanish.',
          exampleHanzi: '他是我哥哥',
          examplePinyin: 'Tā shì wǒ gēge',
          exampleEn: 'He is my older brother',
          exampleUz: 'U mening akam',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Siblings in Chinese" videosini ko\'ring',
      listening: '哥哥，姐姐，弟弟',
      speaking: 'Talk about your siblings.',
      speakingTarget: '他是我哥哥',
    ),
    DayModel(
      dayNumber: 13,
      words: [
        Word(
          hanzi: '吃',
          pinyin: 'chī',
          translationEn: 'to eat',
          translationUz: 'yemoq',
        ),
        Word(
          hanzi: '喝',
          pinyin: 'hē',
          translationEn: 'to drink',
          translationUz: 'ichmoq',
        ),
        Word(
          hanzi: '饭',
          pinyin: 'fàn',
          translationEn: 'meal/rice',
          translationUz: 'ovqat/guruch',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '吃/喝 + [Noun]',
          explanationEn: 'Basic verbs for consumption.',
          explanationUz: 'Iste\'mol qilish uchun asosiy fe\'llar.',
          exampleHanzi: '我吃饭',
          examplePinyin: 'Wǒ chīfàn',
          exampleEn: 'I eat rice/meal',
          exampleUz: 'Men ovqat yeyman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Eating and Drinking" videosini ko\'ring',
      listening: '吃饭，喝水',
      speaking: 'Say what you eat and drink.',
      speakingTarget: '我吃饭',
    ),
    DayModel(
      dayNumber: 14,
      words: [
        Word(
          hanzi: '看',
          pinyin: 'kàn',
          translationEn: 'to see/watch',
          translationUz: 'ko\'rmoq/tomosha qilmoq',
        ),
        Word(
          hanzi: '读',
          pinyin: 'dú',
          translationEn: 'to read',
          translationUz: 'o\'qimoq',
        ),
        Word(
          hanzi: '写',
          pinyin: 'xiě',
          translationEn: 'to write',
          translationUz: 'yozmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Verb + [Object]',
          explanationEn: 'Common verbs related to studying and activities.',
          explanationUz: 'O\'qish va faoliyatga oid umumiy fe\'llar.',
          exampleHanzi: '我看书',
          examplePinyin: 'Wǒ kànshū',
          exampleEn: 'I read a book',
          exampleUz: 'Men kitob o\'qiyman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Studying Verbs" videosini ko\'ring',
      listening: '看书，写字',
      speaking: 'Describe your study activities.',
      speakingTarget: '我看书',
    ),
    DayModel(
      dayNumber: 15,
      words: [
        Word(
          hanzi: '去',
          pinyin: 'qù',
          translationEn: 'to go',
          translationUz: 'bormoq',
        ),
        Word(
          hanzi: '来',
          pinyin: 'lái',
          translationEn: 'to come',
          translationUz: 'kelmoq',
        ),
        Word(
          hanzi: '在',
          pinyin: 'zài',
          translationEn: 'at/in',
          translationUz: 'da/ichida',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '去/来 + [Place]',
          explanationEn: 'Expressing movement to or from a location.',
          explanationUz: 'Joyga borish yoki kelishni ifodalash.',
          exampleHanzi: '我去学校',
          examplePinyin: 'Wǒ qù xuéxiào',
          exampleEn: 'I go to school',
          exampleUz: 'Men maktabga boraman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Going and Coming" videosini ko\'ring',
      listening: '去学校，来我家',
      speaking: 'Say where you are going or coming from.',
      speakingTarget: '我去学校',
    ),
    DayModel(
      dayNumber: 16,
      words: [
        Word(
          hanzi: '今天',
          pinyin: 'jīntiān',
          translationEn: 'today',
          translationUz: 'bugun',
        ),
        Word(
          hanzi: '明天',
          pinyin: 'míngtiān',
          translationEn: 'tomorrow',
          translationUz: 'ertaga',
        ),
        Word(
          hanzi: '昨天',
          pinyin: 'zuótiān',
          translationEn: 'yesterday',
          translationUz: 'kecha',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Time] + [Subject] + [Verb]',
          explanationEn:
              'Time words can come at the beginning or before the verb.',
          explanationUz:
              'Vaqt so\'zlari gap boshida yoki fe\'ldan oldin kelishi mumkin.',
          exampleHanzi: '今天我去商店',
          examplePinyin: 'Jīntiān wǒ qù shāngdiàn',
          exampleEn: 'Today I go to the store',
          exampleUz: 'Bugun men do\'konga boraman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Time Words: Today, Tomorrow" videosini ko\'ring',
      listening: '今天，明天，昨天',
      speaking: 'Talk about your plans for today and tomorrow.',
      speakingTarget: '明天我去学校',
    ),
    DayModel(
      dayNumber: 17,
      words: [
        Word(
          hanzi: '现在',
          pinyin: 'xiànzài',
          translationEn: 'now',
          translationUz: 'hozir',
        ),
        Word(
          hanzi: '上午',
          pinyin: 'shàngwǔ',
          translationEn: 'morning',
          translationUz: 'tushdan oldin',
        ),
        Word(
          hanzi: '下午',
          pinyin: 'xiàwǔ',
          translationEn: 'afternoon',
          translationUz: 'tushdan keyin',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Time of Day + Action',
          explanationEn: 'Specifying when an action occurs during the day.',
          explanationUz:
              'Kun davomida harakat qachon sodir bo\'lishini ko\'rsatish.',
          exampleHanzi: '现在是下午',
          examplePinyin: 'Xiànzài shì xiàwǔ',
          exampleEn: 'Now it is afternoon',
          exampleUz: 'Hozir tushdan keyin',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Times of the Day" videosini ko\'ring',
      listening: '上午，下午，现在',
      speaking: 'Describe what you do at different times of the day.',
      speakingTarget: '现在是上午',
    ),
    DayModel(
      dayNumber: 18,
      words: [
        Word(
          hanzi: '点',
          pinyin: 'diǎn',
          translationEn: 'o\'clock',
          translationUz: 'soat (aniq vaqt)',
        ),
        Word(
          hanzi: '分',
          pinyin: 'fēn',
          translationEn: 'minute',
          translationUz: 'daqiqa',
        ),
        Word(
          hanzi: '半',
          pinyin: 'bàn',
          translationEn: 'half',
          translationUz: 'yarim',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Hour] + 点 + [Minute] + 分',
          explanationEn: 'Telling exact time in Chinese.',
          explanationUz: 'Xitoy tilida aniq vaqtni aytish.',
          exampleHanzi: '三点半',
          examplePinyin: 'Sān diǎn bàn',
          exampleEn: '3:30',
          exampleUz: 'Soat uch yarim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle: 'Slow Chinese kanalidan "Telling Time" videosini ko\'ring',
      listening: '三点，五点半',
      speaking: 'Tell the target time provided.',
      speakingTarget: '三点半',
    ),
    DayModel(
      dayNumber: 19,
      words: [
        Word(
          hanzi: '起床',
          pinyin: 'qǐchuáng',
          translationEn: 'get up',
          translationUz: 'o\'rindan turmoq',
        ),
        Word(
          hanzi: '睡觉',
          pinyin: 'shuìjiào',
          translationEn: 'sleep',
          translationUz: 'uxlamoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Time] + [Action]',
          explanationEn: 'Describing your daily routine steps.',
          explanationUz: 'Kundalik odat bosqichlarini tasvirlash.',
          exampleHanzi: '我七点起床',
          examplePinyin: 'Wǒ qī diǎn qǐchuáng',
          exampleEn: 'I get up at 7 o\'clock',
          exampleUz: 'Men soat yettida turaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle: 'Yoyo Chinese kanalidan "Daily Routine" videosini ko\'ring',
      listening: '起床，睡觉',
      speaking: 'Describe your own daily routine.',
      speakingTarget: '我七点起床',
    ),
    DayModel(
      dayNumber: 20,
      words: [
        Word(
          hanzi: '工作',
          pinyin: 'gōngzuò',
          translationEn: 'work',
          translationUz: 'ishlamoq/ish',
        ),
        Word(
          hanzi: '学习',
          pinyin: 'xuéxí',
          translationEn: 'study',
          translationUz: 'o\'qimoq/o\'qish',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Place] + 工作 / 学习',
          explanationEn: 'Stating where you work or study.',
          explanationUz: 'Qayerda ishlash yoki o\'qishingizni aytish.',
          exampleHanzi: '我在中国工作',
          examplePinyin: 'Wǒ zài Zhōngguó gōngzuò',
          exampleEn: 'I work in China',
          exampleUz: 'Men Xitoyda ishlayman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Work and Study Locations" videosini ko\'ring',
      listening: '工作，学习',
      speaking: 'Talk about your work or studies.',
      speakingTarget: '我在学校学习',
    ),

    // Days 21-25: Shopping and Money
    DayModel(
      dayNumber: 21,
      words: [
        Word(
          hanzi: '钱',
          pinyin: 'qián',
          translationEn: 'money',
          translationUz: 'pul',
        ),
        Word(
          hanzi: '块',
          pinyin: 'kuài',
          translationEn: 'yuan (local)',
          translationUz: 'yuan (mahalliy)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Number] + 块 + [Noun]',
          explanationEn: 'Specifying the price of an item.',
          explanationUz: 'Buyumning narxini ko\'rsatish.',
          exampleHanzi: '五块钱',
          examplePinyin: 'Wǔ kuài qián',
          exampleEn: 'Five yuan',
          exampleUz: 'Besh yuan',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Money and Currency" videosini ko\'ring',
      listening: '五块，十块',
      speaking: 'Say the price of different items.',
      speakingTarget: '五块钱',
    ),
    DayModel(
      dayNumber: 22,
      words: [
        Word(
          hanzi: '多',
          pinyin: 'duō',
          translationEn: 'many/much',
          translationUz: 'ko\'p',
        ),
        Word(
          hanzi: '少',
          pinyin: 'shǎo',
          translationEn: 'few/little',
          translationUz: 'kam',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '多少钱？',
          explanationEn: 'Asking for the price of something.',
          explanationUz: 'Narsaning narxini so\'rash.',
          exampleHanzi: '这个多少钱？',
          examplePinyin: 'Zhè gè duōshǎo qián?',
          exampleEn: 'How much is this?',
          exampleUz: 'Bu qancha turadi?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Asking Prices" videosini ko\'ring',
      listening: '多少钱？',
      speaking: 'Ask "How much is this?" in Chinese.',
      speakingTarget: '这个多少钱',
    ),
    DayModel(
      dayNumber: 23,
      words: [
        Word(
          hanzi: '买',
          pinyin: 'mǎi',
          translationEn: 'to buy',
          translationUz: 'sotib olmoq',
        ),
        Word(
          hanzi: '卖',
          pinyin: 'mài',
          translationEn: 'to sell',
          translationUz: 'sotmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '我想买 + [Noun]',
          explanationEn: 'Expressing a desire to buy something.',
          explanationUz: 'Biror narsani sotib olish istagini ifodalash.',
          exampleHanzi: '我想买书',
          examplePinyin: 'Wǒ xiǎng mǎi shū',
          exampleEn: 'I want to buy a book',
          exampleUz: 'Men kitob sotib olmoqchiman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Buying and Selling" videosini ko\'ring',
      listening: '买东西，卖东西',
      speaking: 'Say what you want to buy.',
      speakingTarget: '我想买书',
    ),
    DayModel(
      dayNumber: 24,
      words: [
        Word(
          hanzi: '太',
          pinyin: 'tài',
          translationEn: 'too',
          translationUz: 'juda/haddan tashqari',
        ),
        Word(
          hanzi: '贵',
          pinyin: 'guì',
          translationEn: 'expensive',
          translationUz: 'qimmat',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '太 + [Adjective] + 了',
          explanationEn: 'Expressing excessiveness.',
          explanationUz: 'Haddan tashqari ko\'plikni ifodalash.',
          exampleHanzi: '太贵了！',
          examplePinyin: 'Tài guì le!',
          exampleEn: 'Too expensive!',
          exampleUz: 'Juda qimmat!',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Bargaining with Tai... Le" videosini ko\'ring',
      listening: '太贵了，太好了',
      speaking: 'Complain about the price of an item.',
      speakingTarget: '太贵了',
    ),
    DayModel(
      dayNumber: 25,
      words: [
        Word(
          hanzi: '便宜',
          pinyin: 'piányi',
          translationEn: 'cheap',
          translationUz: 'arzon',
        ),
        Word(
          hanzi: '可以',
          pinyin: 'kěyǐ',
          translationEn: 'can/may',
          translationUz: 'mumkin',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '可以 + [Verb] + 吗？',
          explanationEn: 'Asking for permission or possibility.',
          explanationUz: 'Ruxsat yoki imkoniyatni so\'rash.',
          exampleHanzi: '可以便宜一点吗？',
          examplePinyin: 'Kěyǐ piányi yīdiǎn ma?',
          exampleEn: 'Can it be a bit cheaper?',
          exampleUz: 'Bir oz arzonroq bo\'lishi mumkinmi?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Bargaining Phrases" videosini ko\'ring',
      listening: '可以便宜一点吗？',
      speaking: 'Ask for a discount.',
      speakingTarget: '可以便宜一点吗',
    ),

    // Days 26-30: Weather and Health
    DayModel(
      dayNumber: 26,
      words: [
        Word(
          hanzi: '天气',
          pinyin: 'tiānqì',
          translationEn: 'weather',
          translationUz: 'ob-havo',
        ),
        Word(
          hanzi: '热',
          pinyin: 'rè',
          translationEn: 'hot',
          translationUz: 'issiq',
        ),
        Word(
          hanzi: '冷',
          pinyin: 'lěng',
          translationEn: 'cold',
          translationUz: 'sovuq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '今天天气 + [Adjective]',
          explanationEn: 'Describing current weather conditions.',
          explanationUz: 'Joriy ob-havo holatini tasvirlash.',
          exampleHanzi: '今天天气太热了',
          examplePinyin: 'Jīntiān tiānqì tài rè le',
          exampleEn: 'Today\'s weather is too hot',
          exampleUz: 'Bugun ob-havo juda issiq',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Talking About Weather" videosini ko\'ring',
      listening: '天气太热了',
      speaking: 'Describe the weather today.',
      speakingTarget: '今天天气太热了',
    ),
    DayModel(
      dayNumber: 27,
      words: [
        Word(
          hanzi: '下雨',
          pinyin: 'xiàyǔ',
          translationEn: 'to rain',
          translationUz: 'yomg\'ir yog\'moq',
        ),
        Word(
          hanzi: '下雪',
          pinyin: 'xiàxuě',
          translationEn: 'to snow',
          translationUz: 'qor yog\'moq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '下 + [Weather Phenomenon]',
          explanationEn: 'Using 下 to describe falling rain or snow.',
          explanationUz:
              'Yomg\'ir yoki qor yog\'ishini tasvirlash uchun 下 fe\'lidan foydalanish.',
          exampleHanzi: '外面下雨了',
          examplePinyin: 'Wàimiàn xiàyǔ le',
          exampleEn: 'It\'s raining outside',
          exampleUz: 'Tashqarida yomg\'ir yog\'yapti',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle: 'Yoyo Chinese kanalidan "Rain and Snow" videosini ko\'ring',
      listening: '下雨了，下雪了',
      speaking: 'Say it is raining or snowing.',
      speakingTarget: '外面下雨了',
    ),
    DayModel(
      dayNumber: 28,
      words: [
        Word(
          hanzi: '身体',
          pinyin: 'shēntǐ',
          translationEn: 'body/health',
          translationUz: 'tana/sog\'liq',
        ),
        Word(
          hanzi: '舒服',
          pinyin: 'shūfu',
          translationEn: 'comfortable',
          translationUz: 'qulay/yaxshi (sog\'liq)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '身体 + [Adjective]',
          explanationEn: 'Talking about health or physical state.',
          explanationUz: 'Sog\'liq yoki jismoniy holat haqida gapirish.',
          exampleHanzi: '我不舒服',
          examplePinyin: 'Wǒ bù shūfu',
          exampleEn: 'I don\'t feel well',
          exampleUz: 'O\'zimni yaxshi his qilmayapman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Health and Body" videosini ko\'ring',
      listening: '我不舒服',
      speaking: 'Explain how you are feeling.',
      speakingTarget: '我不舒服',
    ),
    DayModel(
      dayNumber: 29,
      words: [
        Word(
          hanzi: '医生',
          pinyin: 'yīshēng',
          translationEn: 'doctor',
          translationUz: 'doktor',
        ),
        Word(
          hanzi: '医院',
          pinyin: 'yīyuàn',
          translationEn: 'hospital',
          translationUz: 'shifoxona',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '在 + 医院',
          explanationEn: 'Specifying location related to medical care.',
          explanationUz: 'Tibbiy yordam bilan bog\'liq joyni ko\'rsatish.',
          exampleHanzi: '他在医院',
          examplePinyin: 'Tā zài yīyuàn',
          exampleEn: 'He is at the hospital',
          exampleUz: 'U shifoxonada',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Medical Locations" videosini ko\'ring',
      listening: '医生，医院',
      speaking: 'Talk about going to the hospital.',
      speakingTarget: '他在医院',
    ),
    DayModel(
      dayNumber: 30,
      words: [
        Word(
          hanzi: '药',
          pinyin: 'yào',
          translationEn: 'medicine',
          translationUz: 'dori',
        ),
        Word(
          hanzi: '吃药',
          pinyin: 'chīyào',
          translationEn: 'to take medicine',
          translationUz: 'dori ichmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '吃 + 药',
          explanationEn: 'Describing the action of taking medicine.',
          explanationUz: 'Dori ichish harakatini tasvirlash.',
          exampleHanzi: '我需要吃药',
          examplePinyin: 'Wǒ xūyào chīyào',
          exampleEn: 'I need to take medicine',
          exampleUz: 'Men dori ichishim kerak',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle: 'Yoyo Chinese kanalidan "Taking Medicine" videosini ko\'ring',
      listening: '吃药，买药',
      speaking: 'Say you need to take medicine.',
      speakingTarget: '我需要吃药',
    ),

    // ==================== PHASE 2: HSK 2 (Days 31-60) ====================
    DayModel(
      dayNumber: 31,
      words: [
        Word(
          hanzi: '了',
          pinyin: 'le',
          translationEn: 'completion marker',
          translationUz: 'tugallanganlik ko\'rsatkichi',
        ),
        Word(
          hanzi: '过',
          pinyin: 'guo',
          translationEn: 'experience marker',
          translationUz: 'tajriba ko\'rsatkichi',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Verb + 了',
          explanationEn: 'Indicating that an action is completed.',
          explanationUz: 'Harakatning tugallanganligini ko\'rsatish.',
          exampleHanzi: '我吃饭了',
          examplePinyin: 'Wǒ chīfàn le',
          exampleEn: 'I have eaten',
          exampleUz: 'Men ovqat yedim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle: 'Slow Chinese kanalidan "The Particle Le" videosini ko\'ring',
      listening: '我吃饭了',
      speaking: 'Say that you have finished eating.',
      speakingTarget: '我吃饭了',
    ),
    DayModel(
      dayNumber: 32,
      words: [
        Word(
          hanzi: '已经',
          pinyin: 'yǐjīng',
          translationEn: 'already',
          translationUz: 'allaqachon',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '已经... 了',
          explanationEn: 'Emphasizing that something has already happened.',
          explanationUz:
              'Biror narsa allaqachon sodir bo\'lganligini ta\'kidlash.',
          exampleHanzi: '我已经知道了',
          examplePinyin: 'Wǒ yǐjīng zhīdào le',
          exampleEn: 'I already know',
          exampleUz: 'Men allaqachon bilaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Already with Yijing" videosini ko\'ring',
      listening: '我已经知道了',
      speaking: 'Say you already know something.',
      speakingTarget: '我已经知道了',
    ),
    DayModel(
      dayNumber: 33,
      words: [
        Word(
          hanzi: '要',
          pinyin: 'yào',
          translationEn: 'to want / will',
          translationUz: 'xohlamoq / bo\'lak',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '我要 + [Verb]',
          explanationEn: 'Expressing future intention.',
          explanationUz: 'Kelajakdagi niyatni ifodalash.',
          exampleHanzi: '我要去商店',
          examplePinyin: 'Wǒ yào qù shāngdiàn',
          exampleEn: 'I am going to the store',
          exampleUz: 'Men do\'konga bormoqchiman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Future Tense with Yao" videosini ko\'ring',
      listening: '我要去商店',
      speaking: 'Say where you are going to go.',
      speakingTarget: '我要去商店',
    ),
    DayModel(
      dayNumber: 34,
      words: [
        Word(
          hanzi: '比',
          pinyin: 'bǐ',
          translationEn: 'than (comparison)',
          translationUz: 'qaraganda (qiyoslash)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'A + 比 + B + Adj',
          explanationEn: 'Making basic comparisons.',
          explanationUz: 'Asosiy qiyoslashlarni amalga oshirish.',
          exampleHanzi: '明天比今天热',
          examplePinyin: 'Míngtiān bǐ jīntiān rè',
          exampleEn: 'Tomorrow is hotter than today',
          exampleUz: 'Ertaga bugungidan issiqroq bo\'ladi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Comparisons with Bi" videosini ko\'ring',
      listening: '明天比今天热',
      speaking: 'Compare the weather of two days.',
      speakingTarget: '明天比今天热',
    ),
    DayModel(
      dayNumber: 35,
      words: [
        Word(
          hanzi: '最',
          pinyin: 'zuì',
          translationEn: 'most / -est',
          translationUz: 'eng',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '最 + Adj',
          explanationEn: 'Expressing superlatives.',
          explanationUz: 'Ortirma darajani ifodalash.',
          exampleHanzi: '他最好',
          examplePinyin: 'Tā zuì hǎo',
          exampleEn: 'He is the best',
          exampleUz: 'U eng yaxshisi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Superlatives with Zui" videosini ko\'ring',
      listening: '他最好',
      speaking: 'Say that someone is the best.',
      speakingTarget: '他最好',
    ),

    // Days 36-40: Directions and Locations
    DayModel(
      dayNumber: 36,
      words: [
        Word(
          hanzi: '往',
          pinyin: 'wǎng',
          translationEn: 'towards',
          translationUz: 'tomon',
        ),
        Word(
          hanzi: '走',
          pinyin: 'zǒu',
          translationEn: 'to walk/go',
          translationUz: 'yurmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '往 + Direction + 走',
          explanationEn: 'Giving directions.',
          explanationUz: 'Yo\'nalish ko\'rsatish.',
          exampleHanzi: '往前走',
          examplePinyin: 'Wǎng qián zǒu',
          exampleEn: 'Walk forward',
          exampleUz: 'Oldinga qarab yuring',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Asking for Directions" videosini ko\'ring',
      listening: '往前走',
      speaking: 'Tell someone to walk forward.',
      speakingTarget: '往前走',
    ),
    DayModel(
      dayNumber: 37,
      words: [
        Word(
          hanzi: '左',
          pinyin: 'zuǒ',
          translationEn: 'left',
          translationUz: 'chap',
        ),
        Word(
          hanzi: '右',
          pinyin: 'yòu',
          translationEn: 'right',
          translationUz: 'o\'ng',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '往左/右 + 拐',
          explanationEn: 'Telling someone to turn left or right.',
          explanationUz: 'Kimdirga chapga yoki o\'ngga burilishini aytish.',
          exampleHanzi: '往左拐',
          examplePinyin: 'Wǎng zuǒ guǎi',
          exampleEn: 'Turn left',
          exampleUz: 'Chapga buriling',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Left and Right Turns" videosini ko\'ring',
      listening: '往左拐',
      speaking: 'Tell someone to turn left.',
      speakingTarget: '往左拐',
    ),
    DayModel(
      dayNumber: 38,
      words: [
        Word(
          hanzi: '离',
          pinyin: 'lí',
          translationEn: 'away from',
          translationUz: 'dan (masofa)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'A + 离 + B + 很近/远',
          explanationEn: 'Describing distance between two places.',
          explanationUz: 'Ikki joy orasidagi masofani tasvirlash.',
          exampleHanzi: '我家离学校很近',
          examplePinyin: 'Wǒ jiā lí xuéxiào hěn jìn',
          exampleEn: 'My home is very close to school',
          exampleUz: 'Uyim maktabga juda yaqin',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Distance with Li" videosini ko\'ring',
      listening: '我家离学校很近',
      speaking: 'Say your home is close to school.',
      speakingTarget: '我家离学校很近',
    ),
    DayModel(
      dayNumber: 39,
      words: [
        Word(
          hanzi: '从',
          pinyin: 'cóng',
          translationEn: 'from',
          translationUz: 'dan (boshlanish)',
        ),
        Word(
          hanzi: '到',
          pinyin: 'dào',
          translationEn: 'to',
          translationUz: 'gacha',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '从 A 到 B',
          explanationEn: 'Expressing from... to...',
          explanationUz: '... dan ... gacha ifodalash.',
          exampleHanzi: '从我家到学校',
          examplePinyin: 'Cóng wǒ jiā dào xuéxiào',
          exampleEn: 'From my home to school',
          exampleUz: 'Uyimdan maktabgacha',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle: 'Mandarin Corner kanalidan "From A to B" videosini ko\'ring',
      listening: '从我家到学校',
      speaking: 'Say "From my home to school".',
      speakingTarget: '从我家到学校',
    ),
    DayModel(
      dayNumber: 40,
      words: [
        Word(
          hanzi: '怎么',
          pinyin: 'zěnme',
          translationEn: 'how',
          translationUz: 'qanday',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '怎么 + [Verb]',
          explanationEn: 'Asking how to do something.',
          explanationUz: 'Biror narsani qanday qilishni so\'rash.',
          exampleHanzi: '怎么走？',
          examplePinyin: 'Zěnme zǒu?',
          exampleEn: 'How do I get there?',
          exampleUz: 'Qanday boriladi?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "How to Get There" videosini ko\'ring',
      listening: '怎么走？',
      speaking: 'Ask for directions using "How do I get there?".',
      speakingTarget: '怎么走',
    ),

    // Days 41-45: Time and Frequency
    DayModel(
      dayNumber: 41,
      words: [
        Word(
          hanzi: '过',
          pinyin: 'guò',
          translationEn: 'to pass / cross',
          translationUz: 'o\'tmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Time + 过 + [Fraction]',
          explanationEn: 'Expressing time passed.',
          explanationUz: 'O\'tgan vaqtni ifodalash.',
          exampleHanzi: '五点过十分',
          examplePinyin: 'Wǔ diǎn guò shí fēn',
          exampleEn: 'Ten minutes past five',
          exampleUz: 'Beshdan o\'nta o\'tdi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Telling Time - Past" videosini ko\'ring',
      listening: '五点过十分',
      speaking: 'Say ten minutes past five.',
      speakingTarget: '五点过十分',
    ),
    DayModel(
      dayNumber: 42,
      words: [
        Word(
          hanzi: '次',
          pinyin: 'cì',
          translationEn: 'time (occurrence)',
          translationUz: 'marta',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Number] + 次',
          explanationEn: 'Expressing frequency.',
          explanationUz: 'Chastotani ifodalash.',
          exampleHanzi: '一次',
          examplePinyin: 'Yī cì',
          exampleEn: 'One time / once',
          exampleUz: 'Bir marta',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Frequency with Ci" videosini ko\'ring',
      listening: '去过一次',
      speaking: 'Say you have been somewhere once.',
      speakingTarget: '去过一次',
    ),
    DayModel(
      dayNumber: 43,
      words: [
        Word(
          hanzi: '经常',
          pinyin: 'jīngcháng',
          translationEn: 'often',
          translationUz: 'tez-tez',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '经常 + [Verb]',
          explanationEn: 'Expressing that something happens often.',
          explanationUz: 'Biror narsa tez-tez sodir bo\'lishini ifodalash.',
          exampleHanzi: '我经常学汉语',
          examplePinyin: 'Wǒ jīngcháng xué Hànyǔ',
          exampleEn: 'I often study Chinese',
          exampleUz: 'Men tez-tez xitoy tilini o\'rganaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Adverbs of Frequency" videosini ko\'ring',
      listening: '我经常学汉语',
      speaking: 'Say you often study Chinese.',
      speakingTarget: '我经常学汉语',
    ),
    DayModel(
      dayNumber: 44,
      words: [
        Word(
          hanzi: '还是',
          pinyin: 'háishi',
          translationEn: 'or (in questions)',
          translationUz: 'yoki (savollarda)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'A + 还是 + B？',
          explanationEn: 'Asking a question with options.',
          explanationUz: 'Variantlar bilan savol so\'rash.',
          exampleHanzi: '你要咖啡还是茶？',
          examplePinyin: 'Nǐ yào kāfēi háishi chá?',
          exampleEn: 'Do you want coffee or tea?',
          exampleUz: 'Kofe xohlaysizmi yoki choy?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle: 'Yoyo Chinese kanalidan "Or in Questions" videosini ko\'ring',
      listening: '你要咖啡还是茶？',
      speaking: 'Ask "Do you want coffee or tea?".',
      speakingTarget: '你要咖啡还是茶',
    ),
    DayModel(
      dayNumber: 45,
      words: [
        Word(
          hanzi: '或者',
          pinyin: 'huòzhě',
          translationEn: 'or (in statements)',
          translationUz: 'yoki (tasdiq gaplarda)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'A + 或者 + B',
          explanationEn: 'Giving options in a statement.',
          explanationUz: 'Tasdiq gapda variantlar berish.',
          exampleHanzi: '咖啡或者茶都可以',
          examplePinyin: 'Kāfēi huòzhě chá dōu kěyǐ',
          exampleEn: 'Both coffee or tea are fine',
          exampleUz: 'Kofe yoki choy, ikkalasi ham bo\'laveradi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Or in Statements" videosini ko\'ring',
      listening: '咖啡或者茶都可以',
      speaking: 'Say "Coffee or tea are both okay".',
      speakingTarget: '咖啡或者茶都可以',
    ),

    // Days 46-50: Possessions and Existence
    DayModel(
      dayNumber: 46,
      words: [
        Word(
          hanzi: '有',
          pinyin: 'yǒu',
          translationEn: 'to have',
          translationUz: 'bor',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Place] + 有 + [Noun]',
          explanationEn: 'Describing what is at a location.',
          explanationUz: 'Biror joyda nima borligini tasvirlash.',
          exampleHanzi: '桌子上有一本书',
          examplePinyin: 'Zhuōzi shàng yǒu yī běn shū',
          exampleEn: 'There is a book on the table',
          exampleUz: 'Stolning ustida kitob bor',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Existence with You" videosini ko\'ring',
      listening: '桌子上有一本书',
      speaking: 'Say there is a book on the table.',
      speakingTarget: '桌子上有一本书',
    ),
    DayModel(
      dayNumber: 47,
      words: [
        Word(
          hanzi: '没有',
          pinyin: 'méiyǒu',
          translationEn: 'not have',
          translationUz: 'yo\'q',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Place] + 没有 + [Noun]',
          explanationEn: 'Describing what is NOT at a location.',
          explanationUz: 'Biror joyda nima yo\'qligini tasvirlash.',
          exampleHanzi: '这里没有医生',
          examplePinyin: 'Zhèlǐ méiyǒu yīshēng',
          exampleEn: 'There is no doctor here',
          exampleUz: 'Bu yerda shifokor yo\'q',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Negation of Existence" videosini ko\'ring',
      listening: '这里没有医生',
      speaking: 'Say there is no doctor here.',
      speakingTarget: '这里没有医生',
    ),
    DayModel(
      dayNumber: 48,
      words: [
        Word(
          hanzi: '一些',
          pinyin: 'yīxiē',
          translationEn: 'some',
          translationUz: 'bir qancha',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '一些 + [Noun]',
          explanationEn: 'Talking about an unspecified amount.',
          explanationUz: 'Aniqlanmagan miqdor haqida gapirish.',
          exampleHanzi: '我买了一些苹果',
          examplePinyin: 'Wǒ mǎile yīxiē píngguǒ',
          exampleEn: 'I bought some apples',
          exampleUz: 'Men bir nechta olma sotib oldim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle: 'Mandarin Corner kanalidan "Some and Any" videosini ko\'ring',
      listening: '我买了一些苹果',
      speaking: 'Say "I bought some apples".',
      speakingTarget: '我买了一些苹果',
    ),
    DayModel(
      dayNumber: 49,
      words: [
        Word(
          hanzi: '个',
          pinyin: 'gè',
          translationEn: 'general measure word',
          translationUz: 'umumiy o\'lchov so\'zi',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Number] + 个 + [Noun]',
          explanationEn: 'Using the general measure word.',
          explanationUz: 'Umumiy o\'lchov so\'zidan foydalanish.',
          exampleHanzi: '三个人',
          examplePinyin: 'Sān gè rén',
          exampleEn: 'Three people',
          exampleUz: 'Uchta odam',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "The Measure Word Ge" videosini ko\'ring',
      listening: '三个人',
      speaking: 'Say "Three people".',
      speakingTarget: '三个人',
    ),
    DayModel(
      dayNumber: 50,
      words: [
        Word(
          hanzi: '本',
          pinyin: 'běn',
          translationEn: 'measure word for books',
          translationUz: 'kitoblar uchun o\'lchov so\'zi',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Number] + 本 + 书',
          explanationEn: 'Using the measure word for books.',
          explanationUz: 'Kitoblar uchun o\'lchov so\'zidan foydalanish.',
          exampleHanzi: '五本书',
          examplePinyin: 'Wǔ běn shū',
          exampleEn: 'Five books',
          exampleUz: 'Beshta kitob',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Measure words for Books" videosini ko\'ring',
      listening: '五本书',
      speaking: 'Say "Five books".',
      speakingTarget: '五本书',
    ),

    // Days 51-55: Actions and Requests
    DayModel(
      dayNumber: 51,
      words: [
        Word(
          hanzi: '看',
          pinyin: 'kàn',
          translationEn: 'to look / see / read',
          translationUz: 'ko\'rmoq / o\'qimoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '看 + [Noun]',
          explanationEn: 'Describing various visual actions.',
          explanationUz: 'Turli xil vizual harakatlarni tasvirlash.',
          exampleHanzi: '看书 / 看电影',
          examplePinyin: 'Kàn shū / kàn diànyǐng',
          exampleEn: 'Read a book / Watch a movie',
          exampleUz: 'Kitob o\'qimoq / Kino ko\'rmoq',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle: 'Mandarin Corner kanalidan "Using Kan" videosini ko\'ring',
      listening: '看书，看电影',
      speaking: 'Say you are reading a book.',
      speakingTarget: '我在看书',
    ),
    DayModel(
      dayNumber: 52,
      words: [
        Word(
          hanzi: '听',
          pinyin: 'tīng',
          translationEn: 'to listen / hear',
          translationUz: 'eshitmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '听 + [Noun]',
          explanationEn: 'Describing the action of listening.',
          explanationUz: 'Eshitish harakatini tasvirlash.',
          exampleHanzi: '听音乐',
          examplePinyin: 'Tīng yīnyuè',
          exampleEn: 'Listen to music',
          exampleUz: 'Musiqa eshitmoq',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Listening Phrases" videosini ko\'ring',
      listening: '听音乐',
      speaking: 'Say you are listening to music.',
      speakingTarget: '我在听音乐',
    ),
    DayModel(
      dayNumber: 53,
      words: [
        Word(
          hanzi: '请',
          pinyin: 'qǐng',
          translationEn: 'please',
          translationUz: 'iltimos',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '请 + [Action]',
          explanationEn: 'Making polite requests.',
          explanationUz: 'Xushmuomalalik bilan so\'rov qilish.',
          exampleHanzi: '请坐',
          examplePinyin: 'Qǐng zuò',
          exampleEn: 'Please sit down',
          exampleUz: 'Iltimos, o\'tiring',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Politeness with Qing" videosini ko\'ring',
      listening: '请坐，请看',
      speaking: 'Politely ask someone to sit down.',
      speakingTarget: '请坐',
    ),
    DayModel(
      dayNumber: 54,
      words: [
        Word(
          hanzi: '给',
          pinyin: 'gěi',
          translationEn: 'to give / for',
          translationUz: 'bermoq / uchun',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '给 + Someone + Something',
          explanationEn: 'Describing the action of giving.',
          explanationUz: 'Berish harakatini tasvirlash.',
          exampleHanzi: '给你钱',
          examplePinyin: 'Gěi nǐ qián',
          exampleEn: 'Give you money',
          exampleUz: 'Sizga pul beryapman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Giving with Gei" videosini ko\'ring',
      listening: '给你钱',
      speaking: 'Say "I give you money".',
      speakingTarget: '给你钱',
    ),
    DayModel(
      dayNumber: 55,
      words: [
        Word(
          hanzi: '找',
          pinyin: 'zhǎo',
          translationEn: 'to find / look for',
          translationUz: 'izlamoq / topmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '找 + [Person/Noun]',
          explanationEn: 'Describing searching for someone or something.',
          explanationUz: 'Kimnidir yoki nimadir izlashni tasvirlash.',
          exampleHanzi: '我找医生',
          examplePinyin: 'Wǒ zhǎo yīshēng',
          exampleEn: 'I am looking for the doctor',
          exampleUz: 'Men shifokorni izlayapman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Finding with Zhao" videosini ko\'ring',
      listening: '我找医生',
      speaking: 'Say you are looking for the doctor.',
      speakingTarget: '我找医生',
    ),

    // Days 56-60: Capability and Permission
    DayModel(
      dayNumber: 56,
      words: [
        Word(
          hanzi: '会',
          pinyin: 'huì',
          translationEn: 'can / know how to',
          translationUz: 'bilmoq (qobiliyat)',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '我会 + [Action]',
          explanationEn: 'Expressing a learned skill.',
          explanationUz: 'O\'rgangan mahoratni ifodalash.',
          exampleHanzi: '我会说汉语',
          examplePinyin: 'Wǒ huì shuō Hànyǔ',
          exampleEn: 'I can speak Chinese',
          exampleUz: 'Men xitoycha gapira olaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle: 'Yoyo Chinese kanalidan "Can with Hui" videosini ko\'ring',
      listening: '我会说汉语',
      speaking: 'Say you can speak Chinese.',
      speakingTarget: '我会说汉语',
    ),
    DayModel(
      dayNumber: 57,
      words: [
        Word(
          hanzi: '能够',
          pinyin: 'nénggòu',
          translationEn: 'to be able to',
          translationUz: 'qodir bo\'lmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '能 + [Verb]',
          explanationEn: 'Expressing physical possibility.',
          explanationUz: 'Jismoniy imkoniyatni ifodalash.',
          exampleHanzi: '我能去',
          examplePinyin: 'Wǒ néng qù',
          exampleEn: 'I can go',
          exampleUz: 'Men bora olaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle: 'Mandarin Corner kanalidan "Neng vs Hui" videosini ko\'ring',
      listening: '我能去',
      speaking: 'Say you are able to go.',
      speakingTarget: '我能去',
    ),
    DayModel(
      dayNumber: 58,
      words: [
        Word(
          hanzi: '想',
          pinyin: 'xiǎng',
          translationEn: 'to want / think',
          translationUz: 'xohlamoq / o\'ylamoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '我想 + [Verb]',
          explanationEn: 'Expressing a desire.',
          explanationUz: 'Istakni ifodalash.',
          exampleHanzi: '我想喝水',
          examplePinyin: 'Wǒ xiǎng hē shuǐ',
          exampleEn: 'I want to drink water',
          exampleUz: 'Men suv ichishni xohlayman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Slow Chinese',
      videoTitle:
          'Slow Chinese kanalidan "Wanting with Xiang" videosini ko\'ring',
      listening: '我想喝水',
      speaking: 'Say you want to drink water.',
      speakingTarget: '我想喝水',
    ),
    DayModel(
      dayNumber: 59,
      words: [
        Word(
          hanzi: '应该',
          pinyin: 'yīnggāi',
          translationEn: 'should',
          translationUz: 'kerak / lozim',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '你应该 + [Verb]',
          explanationEn: 'Expressing advice or obligation.',
          explanationUz: 'Maslahat yoki majburiyatni ifodalash.',
          exampleHanzi: '你应该多喝水',
          examplePinyin: 'Nǐ yīnggāi duō hē shuǐ',
          exampleEn: 'You should drink more water',
          exampleUz: 'Siz ko\'proq suv ichishingiz kerak',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Yoyo Chinese',
      videoTitle:
          'Yoyo Chinese kanalidan "Should with Yinggai" videosini ko\'ring',
      listening: '你应该多喝水',
      speaking: 'Give advice using "should".',
      speakingTarget: '你应该多喝水',
    ),
    DayModel(
      dayNumber: 60,
      words: [
        Word(
          hanzi: '懂',
          pinyin: 'dǒng',
          translationEn: 'to understand',
          translationUz: 'tushunmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '懂了 / 不懂',
          explanationEn: 'Stating understanding.',
          explanationUz: 'Tushunishni bildirish.',
          exampleHanzi: '我懂了',
          examplePinyin: 'Wǒ dǒng le',
          exampleEn: 'I understand',
          exampleUz: 'Men tushundim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'Mandarin Corner',
      videoTitle:
          'Mandarin Corner kanalidan "Understanding with Dong" videosini ko\'ring',
      listening: '我懂了',
      speaking: 'Say you understand.',
      speakingTarget: '我懂了',
    ),

    // ==================== PHASE 3: HSK 3 (Days 61-90) ====================
    // Days 61-65: Advanced Comparisons and Complex Sentences
    // Days 61-65: Advanced Comparisons and Complex Sentences
    DayModel(
      dayNumber: 61,
      words: [
        Word(
          hanzi: '决定',
          pinyin: 'juédìng',
          translationEn: 'to decide',
          translationUz: 'qaror qilmoq',
        ),
        Word(
          hanzi: '选择',
          pinyin: 'xuǎnzé',
          translationEn: 'to choose',
          translationUz: 'tanlamoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '决定 + [Action]',
          explanationEn: 'Expressing a decision to do something.',
          explanationUz: 'Biror narsani qilishga qaror qilganlikni ifodalash.',
          exampleHanzi: '我决定去中国',
          examplePinyin: 'Wǒ juédìng qù Zhōngguó',
          exampleEn: 'I decided to go to China',
          exampleUz: 'Men Xitoyga borishga qaror qildim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Making Decisions" videosini ko\'ring',
      listening: '我决定去中国',
      speaking: 'Talk about your recent decisions.',
      speakingTarget: '我决定去中国',
    ),
    DayModel(
      dayNumber: 62,
      words: [
        Word(
          hanzi: '希望',
          pinyin: 'xīwàng',
          translationEn: 'to hope / wish',
          translationUz: 'umid qilmoq',
        ),
        Word(
          hanzi: '打算',
          pinyin: 'dǎsuàn',
          translationEn: 'to plan',
          translationUz: 'rejalashtirmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '希望 + [Clause]',
          explanationEn: 'Expressing hopes and wishes.',
          explanationUz: 'Umid va tilaklarni ifodalash.',
          exampleHanzi: '我希望明天是好天气',
          examplePinyin: 'Wǒ xīwàng míngtiān shì hǎo tiānqì',
          exampleEn: 'I hope the weather is good tomorrow',
          exampleUz: 'Ertaga ob-havo yaxshi bo\'lishiga umid qilaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Hopes and Wishes" videosini ko\'ring',
      listening: '我希望明天是好天气',
      speaking: 'Discuss your hopes and plans for the future.',
      speakingTarget: '我希望明天是好天气',
    ),
    DayModel(
      dayNumber: 63,
      words: [
        Word(
          hanzi: '感冒',
          pinyin: 'gǎnmào',
          translationEn: 'to have a cold',
          translationUz: 'shamollamoq',
        ),
        Word(
          hanzi: '发烧',
          pinyin: 'fāshāo',
          translationEn: 'to have a fever',
          translationUz: 'isitmasi chiqmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: 'Subject + 感冒/发烧 + 了',
          explanationEn: 'Stating health conditions.',
          explanationUz: 'Sog\'liqni saqlash shartlarini aytish.',
          exampleHanzi: '他发烧了',
          examplePinyin: 'Tā fāshāo le',
          exampleEn: 'He has a fever',
          exampleUz: 'Uning isitmasi bor',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Common Illnesses" videosini ko\'ring',
      listening: '他发烧了',
      speaking: 'Describe health issues.',
      speakingTarget: '他发烧了',
    ),
    DayModel(
      dayNumber: 64,
      words: [
        Word(
          hanzi: '明白',
          pinyin: 'míngbai',
          translationEn: 'to understand',
          translationUz: 'tushunmoq',
        ),
        Word(
          hanzi: '清楚',
          pinyin: 'qīngchu',
          translationEn: 'clear',
          translationUz: 'aniq / ravshan',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '听/看 + 清楚',
          explanationEn: 'Using clarity markers with sensory verbs.',
          explanationUz:
              'Sezgi fe\'llari bilan aniqlik ko\'rsatkichlarini ishlatish.',
          exampleHanzi: '你听清楚了吗？',
          examplePinyin: 'Nǐ tīng qīngchu le ma?',
          exampleEn: 'Did you hear clearly?',
          exampleUz: 'Aniq eshitdingizmi?',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Clarity and Understanding" videosini ko\'ring',
      listening: '你听清楚了吗？',
      speaking: 'Ask if someone understands or hears clearly.',
      speakingTarget: '你听清楚了吗',
    ),
    DayModel(
      dayNumber: 65,
      words: [
        Word(
          hanzi: '虽然',
          pinyin: 'suīrán',
          translationEn: 'although',
          translationUz: 'garchi',
        ),
        Word(
          hanzi: '但是',
          pinyin: 'dànshì',
          translationEn: 'but',
          translationUz: 'lekin',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '虽然... 还是...',
          explanationEn: 'Emphasizing contrast with "still".',
          explanationUz: '"Hali ham" bilan zidlikni ta\'kidlash.',
          exampleHanzi: '虽然很难，我还是想学',
          examplePinyin: 'Suīrán hěn nán, wǒ háishì xiǎng xué',
          exampleEn: 'Although it is hard, I still want to study',
          exampleUz: 'Garchi qiyin bo\'lsa ham, men baribir o\'rganmoqchiman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Contrast with Suiran" videosini ko\'ring',
      listening: '虽然很难，我还是想学',
      speaking: 'Express determination despite challenges.',
      speakingTarget: '虽然很难我还是想学',
    ),
    DayModel(
      dayNumber: 66,
      words: [
        Word(
          hanzi: '如果',
          pinyin: 'rúguǒ',
          translationEn: 'if',
          translationUz: 'agar',
        ),
        Word(
          hanzi: '那么',
          pinyin: 'nàme',
          translationEn: 'then',
          translationUz: 'unda / kiyin',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '如果... 那么...',
          explanationEn: 'Formal conditional structure.',
          explanationUz: 'Rasmiy shartli tuzilma.',
          exampleHanzi: '如果你不去，那么我也不去',
          examplePinyin: 'Rúguǒ nǐ bù qù, nàme wǒ yě bù qù',
          exampleEn: 'If you don\'t go, then I won\'t go either',
          exampleUz: 'Agar siz bormasangiz, u holda men ham bormayman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Conditionals with Ruguo" videosini ko\'ring',
      listening: '如果你不去，那么我也不去',
      speaking: 'Make formal conditional statements.',
      speakingTarget: '如果你不去那么我也不去',
    ),
    DayModel(
      dayNumber: 67,
      words: [
        Word(
          hanzi: '刚才',
          pinyin: 'gāngcái',
          translationEn: 'just now',
          translationUz: 'hozirgina',
        ),
        Word(
          hanzi: '之后',
          pinyin: 'zhīhòu',
          translationEn: 'afterwards',
          translationUz: 'keyinroq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Activity] + 之后',
          explanationEn: 'Expressing actions occurring after a point.',
          explanationUz:
              'Biror nuqtadan keyin sodir bo\'ladigan harakatlarni ifodalash.',
          exampleHanzi: '吃饭之后',
          examplePinyin: 'Chīfàn zhīhòu',
          exampleEn: 'After eating',
          exampleUz: 'Ovqatlangandan keyin',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Actions After a Point" videosini ko\'ring',
      listening: '吃饭之后',
      speaking: 'Describe your schedule using "afterwards".',
      speakingTarget: '吃饭之后',
    ),
    DayModel(
      dayNumber: 68,
      words: [
        Word(
          hanzi: '一边...一边...',
          pinyin: 'yìbiān...yìbiān...',
          translationEn: 'while / at the same time',
          translationUz: 'bir vaqtning o\'zida',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '一边 + Verb1 + 一边 + Verb2',
          explanationEn: 'Expressing simultaneous actions.',
          explanationUz:
              'Bir vaqtning o\'zida sodir bo\'layotgan harakatlarni ifodalash.',
          exampleHanzi: '他一边吃饭一边看电视',
          examplePinyin: 'Tā yìbiān chīfàn yìbiān kàn diànshì',
          exampleEn: 'He is eating while watching TV',
          exampleUz: 'U ovqat yey turib televizor ko\'ryapti',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Simultaneous Actions" videosini ko\'ring',
      listening: '他一边吃饭一边看电视',
      speaking: 'Describe two things you do at the same time.',
      speakingTarget: '他一边吃饭一边看电视',
    ),
    DayModel(
      dayNumber: 69,
      words: [
        Word(
          hanzi: '除了',
          pinyin: 'chúle',
          translationEn: 'besides / except',
          translationUz: 'dan tashqari',
        ),
        Word(
          hanzi: '以外',
          pinyin: 'yǐwài',
          translationEn: 'outside of',
          translationUz: 'tashqarisida',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '除了 A 以外, 还 B',
          explanationEn: 'Expressing "besides" or "in addition to".',
          explanationUz: '"Tashqari" yoki "qo\'shimcha ravishda" ni ifodalash.',
          exampleHanzi: '除了他以外，我也去',
          examplePinyin: 'Chúle tā yǐwài, wǒ yě qù',
          exampleEn: 'Besides him, I am also going',
          exampleUz: 'Undan tashqari, men ham boryapman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Exclusion with Chule" videosini ko\'ring',
      listening: '除了他以外，我也去',
      speaking: 'Use "besides/except" in your descriptions.',
      speakingTarget: '除了他以外我也去',
    ),
    DayModel(
      dayNumber: 70,
      words: [
        Word(
          hanzi: '越来越',
          pinyin: 'yuèláiyuè',
          translationEn: 'more and more',
          translationUz: 'borgan sari',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '越来越 + Adj',
          explanationEn: 'Stating continuous change.',
          explanationUz: 'Uzluksiz o\'zgarishni aytish.',
          exampleHanzi: '你越来越漂亮了',
          examplePinyin: 'Nǐ yuèláiyuè piàoliang le',
          exampleEn: 'You are getting more and more beautiful',
          exampleUz: 'Siz borgan sari chiroyli bo\'lib ketyapsiz',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Continuous Change" videosini ko\'ring',
      listening: '你越来越漂亮了',
      speaking: 'Give compliments or observations about changes.',
      speakingTarget: '你越来越漂亮了',
    ),
    DayModel(
      dayNumber: 71,
      words: [
        Word(
          hanzi: '满意',
          pinyin: 'mǎnyì',
          translationEn: 'satisfied',
          translationUz: 'mamnun',
        ),
        Word(
          hanzi: '舒服',
          pinyin: 'shūfu',
          translationEn: 'comfortable',
          translationUz: 'qulay / rohat',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '对... 感到满意',
          explanationEn: 'Expressing satisfaction with something.',
          explanationUz: 'Biror narsadan mamnunlikni ifodalash.',
          exampleHanzi: '我对这个不满意',
          examplePinyin: 'Wǒ duì zhège bù mǎnyì',
          exampleEn: 'I am not satisfied with this',
          exampleUz: 'Men bundan mamnun emasman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Expressing Satisfaction" videosini ko\'ring',
      listening: '我对这个不满意',
      speaking: 'Talk about your comfort and satisfaction.',
      speakingTarget: '我对这个不满意',
    ),
    DayModel(
      dayNumber: 72,
      words: [
        Word(
          hanzi: '紧张',
          pinyin: 'jǐnzhāng',
          translationEn: 'nervous',
          translationUz: 'hayajonli / asabiy',
        ),
        Word(
          hanzi: '害怕',
          pinyin: 'hàipà',
          translationEn: 'afraid',
          translationUz: 'qo\'rquv',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '感到 + Emotional State',
          explanationEn: 'Expressing feelings and emotions.',
          explanationUz: 'Hissiyotlar va tuyg\'ularni ifodalash.',
          exampleHanzi: '我很紧张',
          examplePinyin: 'Wǒ hěn jǐnzhāng',
          exampleEn: 'I am very nervous',
          exampleUz: 'Men juda hayajondaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Emotions and Feelings" videosini ko\'ring',
      listening: '我很紧张',
      speaking: 'Describe your emotional state in different situations.',
      speakingTarget: '我很紧张',
    ),
    DayModel(
      dayNumber: 73,
      words: [
        Word(
          hanzi: '难过',
          pinyin: 'nánguò',
          translationEn: 'sad',
          translationUz: 'xafa / g\'amgin',
        ),
        Word(
          hanzi: '开心',
          pinyin: 'kāixīn',
          translationEn: 'happy',
          translationUz: 'xursand',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '心情 + 很 + [Adj]',
          explanationEn: 'Describing one\'s mood.',
          explanationUz: 'Kayfiyatni tasvirlash.',
          exampleHanzi: '今天我心情很好',
          examplePinyin: 'Jīntiān wǒ xīnqíng hěn hǎo',
          exampleEn: 'I am in a good mood today',
          exampleUz: 'Bugun kayfiyatim juda yaxshi',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Mood and Atmosphere" videosini ko\'ring',
      listening: '今天我心情很好',
      speaking: 'Talk about your mood today.',
      speakingTarget: '今天我心情很好',
    ),
    DayModel(
      dayNumber: 74,
      words: [
        Word(
          hanzi: '有趣',
          pinyin: 'yǒuqù',
          translationEn: 'interesting',
          translationUz: 'qiziqarli',
        ),
        Word(
          hanzi: '无聊',
          pinyin: 'wúliáo',
          translationEn: 'boring',
          translationUz: 'zerikarli',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Activity] + 很 + 有趣/无聊',
          explanationEn: 'Evaluating activities.',
          explanationUz: 'Faoliyatlarni baholash.',
          exampleHanzi: '看电影很有趣',
          examplePinyin: 'Kàn diànyǐng hěn yǒuqù',
          exampleEn: 'Watching movies is interesting',
          exampleUz: 'Kino ko\'rish juda qiziqarli',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Evaluating Hobbies" videosini ko\'ring',
      listening: '看电影很有趣',
      speaking: 'Give your opinion on various hobbies.',
      speakingTarget: '看电影很有趣',
    ),
    DayModel(
      dayNumber: 75,
      words: [
        Word(
          hanzi: '奇怪',
          pinyin: 'qíguài',
          translationEn: 'strange / weird',
          translationUz: 'ajoyib / g\'alati',
        ),
        Word(
          hanzi: '特别',
          pinyin: 'tèbié',
          translationEn: 'special / especially',
          translationUz: 'maxsus / ayniqsa',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '特别 + [Adj]',
          explanationEn: 'Using intensive markers for emphasis.',
          explanationUz:
              'Urg\'u berish uchun intensiv ko\'rsatkichlardan foydalanish.',
          exampleHanzi: '他特别聪明',
          examplePinyin: 'Tā tèbié cōngming',
          exampleEn: 'He is especially smart',
          exampleUz: 'U ayniqsa aqlli',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Emphasis with Tebie" videosini ko\'ring',
      listening: '他特别聪明',
      speaking: 'Describe something special about your day.',
      speakingTarget: '他特别聪明',
    ),
    DayModel(
      dayNumber: 76,
      words: [
        Word(
          hanzi: '发现',
          pinyin: 'fāxiàn',
          translationEn: 'to discover / find out',
          translationUz: 'kashf qilmoq / bilib qolmoq',
        ),
        Word(
          hanzi: '出现',
          pinyin: 'chūxiàn',
          translationEn: 'to appear',
          translationUz: 'paydo bo\'lmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '我发现 + [Fact]',
          explanationEn: 'Reporting a discovery or realization.',
          explanationUz: 'Kashfiyot yoki anglash haqida xabar berish.',
          exampleHanzi: '我发现汉语很有趣',
          examplePinyin: 'Wǒ fāxiàn Hànyǔ hěn yǒuqù',
          exampleEn: 'I discovered that Chinese is very interesting',
          exampleUz: 'Xitoy tili juda qiziqarli ekanligini bildim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Discoveries and Realizations" videosini ko\'ring',
      listening: '我发现汉语很有趣',
      speaking: 'Talk about something you discovered recently.',
      speakingTarget: '我发现汉语很有趣',
    ),
    DayModel(
      dayNumber: 77,
      words: [
        Word(
          hanzi: '改变',
          pinyin: 'gǎibiàn',
          translationEn: 'to change',
          translationUz: 'o\'zgarmoq',
        ),
        Word(
          hanzi: '提高',
          pinyin: 'tígāo',
          translationEn: 'to improve / increase',
          translationUz: 'yaxshilamoq / oshirmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '提高 + [Skill/Level]',
          explanationEn: 'Expressing improvement or growth.',
          explanationUz: 'Yaxshilanish yoki o\'sishni ifodalash.',
          exampleHanzi: '我想提高汉语水平',
          examplePinyin: 'Wǒ xiǎng tígāo Hànyǔ shuǐpíng',
          exampleEn: 'I want to improve my Chinese level',
          exampleUz: 'Men xitoy tili darajamni oshirmoqchiman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Self-Improvement" videosini ko\'ring',
      listening: '我想提高汉语水平',
      speaking: 'Discuss how you plan to improve your skills.',
      speakingTarget: '我想提高汉语水平',
    ),
    DayModel(
      dayNumber: 78,
      words: [
        Word(
          hanzi: '机会',
          pinyin: 'jīhuì',
          translationEn: 'opportunity / chance',
          translationUz: 'imkoniyat',
        ),
        Word(
          hanzi: '准备',
          pinyin: 'zhǔnbèi',
          translationEn: 'to prepare',
          translationUz: 'tayyorlanmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '为... 做准备',
          explanationEn: 'Preparing for a specific event or goal.',
          explanationUz: 'Maxsus tadbir yoki maqsadga tayyorlanish.',
          exampleHanzi: '我为考试做准备',
          examplePinyin: 'Wǒ wèi kǎoshì zuò zhǔnbèi',
          exampleEn: 'I am preparing for the exam',
          exampleUz: 'Men imtihonga tayyorlanyapman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Opportunities and Preparation" videosini ko\'ring',
      listening: '我为考试做准备',
      speaking: 'Talk about what you are preparing for.',
      speakingTarget: '我为考试做准备',
    ),
    DayModel(
      dayNumber: 79,
      words: [
        Word(
          hanzi: '成功',
          pinyin: 'chénggōng',
          translationEn: 'success / to succeed',
          translationUz: 'muvaffaqiyat',
        ),
        Word(
          hanzi: '努力',
          pinyin: 'nǔlì',
          translationEn: 'hard-working / effort',
          translationUz: 'tirishqoq / harakat',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '努力 + [Action]',
          explanationEn: 'Doing something with great effort.',
          explanationUz: 'Biror narsani katta kuch bilan bajarish.',
          exampleHanzi: '我们要努力学习',
          examplePinyin: 'Wǒmen yào nǔlì xuéxí',
          exampleEn: 'We must study hard',
          exampleUz: 'Biz qattiq o\'qishimiz kerak',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Effort and Success" videosini ko\'ring',
      listening: '我们要努力学习',
      speaking: 'Describe your efforts and goals for success.',
      speakingTarget: '我们要努力学习',
    ),
    DayModel(
      dayNumber: 80,
      words: [
        Word(
          hanzi: '坚持',
          pinyin: 'jiānchí',
          translationEn: 'to persist / insist',
          translationUz: 'davom ettirmoq / qat\'iy turmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '坚持 + [Activity]',
          explanationEn: 'Expressing persistence and continuous effort.',
          explanationUz: 'Qat\'iyat va uzluksiz harakatni ifodalash.',
          exampleHanzi: '坚持学习很重要',
          examplePinyin: 'Jiānchí xuéxí hěn zhòngyào',
          exampleEn: 'Persistence in studying is very important',
          exampleUz: 'O\'qishda davom etish juda muhim',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Persistence and Habits" videosini ko\'ring',
      listening: '坚持学习很重要',
      speaking: 'Talk about something you have persisted in.',
      speakingTarget: '坚持学习很重要',
    ),
    DayModel(
      dayNumber: 81,
      words: [
        Word(
          hanzi: '明白',
          pinyin: 'míngbai',
          translationEn: 'to understand',
          translationUz: 'tushunmoq',
        ),
        Word(
          hanzi: '懂',
          pinyin: 'dǒng',
          translationEn: 'to understand / know',
          translationUz: 'tushunmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '听不懂 / 看不懂',
          explanationEn:
              'Expressing inability to understand via listening or reading.',
          explanationUz:
              'Eshitish yoki o\'qish orqali tushunmaslikni ifodalash.',
          exampleHanzi: '我不懂你的意思',
          examplePinyin: 'Wǒ bù dǒng nǐ de yìsi',
          exampleEn: 'I don\'t understand your meaning',
          exampleUz: 'Ma\'noingizni tushunmayapman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Understanding Checks" videosini ko\'ring',
      listening: '我不懂你的意思',
      speaking: 'Clarify your understanding of a topic.',
      speakingTarget: '我不懂你的意思',
    ),
    DayModel(
      dayNumber: 82,
      words: [
        Word(
          hanzi: '句子',
          pinyin: 'jùzi',
          translationEn: 'sentence',
          translationUz: 'gap (gapiruv)',
        ),
        Word(
          hanzi: '词语',
          pinyin: 'cíyǔ',
          translationEn: 'words / expressions',
          translationUz: 'so\'zlar / iboralar',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Measure Word] + 句子/词语',
          explanationEn:
              'Using appropriate measure words for linguistic units.',
          explanationUz:
              'Lingvistik birliklar uchun tegishli o\'lchov so\'zlarini ishlatish.',
          exampleHanzi: '这个句子很难',
          examplePinyin: 'Zhège jùzi hěn nán',
          exampleEn: 'This sentence is very difficult',
          exampleUz: 'Bu gap juda qiyin',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Linguistic Units" videosini ko\'ring',
      listening: '这个句子很难',
      speaking: 'Form complex sentences using new vocabulary.',
      speakingTarget: '这个句子很难',
    ),
    DayModel(
      dayNumber: 83,
      words: [
        Word(
          hanzi: '发音',
          pinyin: 'fāyīn',
          translationEn: 'pronunciation',
          translationUz: 'talaffuz',
        ),
        Word(
          hanzi: '语法',
          pinyin: 'yǔfǎ',
          translationEn: 'grammar',
          translationUz: 'grammatika',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '发音 + 很 + 准',
          explanationEn: 'Describing accurate pronunciation.',
          explanationUz: 'To\'g\'ri talaffuzni tasvirlash.',
          exampleHanzi: '你的发音很准',
          examplePinyin: 'Nǐ de fāyīn hěn zhǔn',
          exampleEn: 'Your pronunciation is very accurate',
          exampleUz: 'Talaffuzingiz juda to\'g\'ri',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Pronunciation and Grammar" videosini ko\'ring',
      listening: '你的发音很准',
      speaking: 'Practice your pronunciation.',
      speakingTarget: '你的发音很准',
    ),
    DayModel(
      dayNumber: 84,
      words: [
        Word(
          hanzi: '注意',
          pinyin: 'zhùyì',
          translationEn: 'to pay attention',
          translationUz: 'e\'tibor bermoq',
        ),
        Word(
          hanzi: '照顾',
          pinyin: 'zhàogù',
          translationEn: 'to take care of',
          translationUz: 'g\'amxo\'rlik qilmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '请注意 + [Warning/Notice]',
          explanationEn: 'Asking for attention or caution.',
          explanationUz: 'E\'tibor yoki ehtiyotkorlikni so\'rash.',
          exampleHanzi: '请注意安全',
          examplePinyin: 'Qǐng zhùyì ānquán',
          exampleEn: 'Please pay attention to safety',
          exampleUz: 'Iltimos, xavfsizlikka e\'tibor bering',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Paying Attention" videosini ko\'ring',
      listening: '请注意安全',
      speaking: 'Warn someone to pay attention to something.',
      speakingTarget: '请注意安全',
    ),
    DayModel(
      dayNumber: 85,
      words: [
        Word(
          hanzi: '相信',
          pinyin: 'xiāngxìn',
          translationEn: 'to believe / trust',
          translationUz: 'ishonmoq',
        ),
        Word(
          hanzi: '认为',
          pinyin: 'rènwéi',
          translationEn: 'to think / consider',
          translationUz: 'deb hisoblamoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '我相信 + [Statement]',
          explanationEn: 'Expressing trust and belief.',
          explanationUz: 'Ishonch va e\'tiqodni ifodalash.',
          exampleHanzi: '我相信你',
          examplePinyin: 'Wǒ xiāngxìn nǐ',
          exampleEn: 'I believe you',
          exampleUz: 'Sizga ishonaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Trust and Opinions" videosini ko\'ring',
      listening: '我相信你',
      speaking: 'Express your trust in someone.',
      speakingTarget: '我相信你',
    ),
    DayModel(
      dayNumber: 86,
      words: [
        Word(
          hanzi: '担心',
          pinyin: 'dānxīn',
          translationEn: 'to worry',
          translationUz: 'xavotirlanmoq',
        ),
        Word(
          hanzi: '放心',
          pinyin: 'fàngxīn',
          translationEn: 'to feel relieved',
          translationUz: 'ko\'ngli tinchimoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '别担心 / 请放心',
          explanationEn: 'Reassuring someone.',
          explanationUz: 'Kimnidir tinchlantirish.',
          exampleHanzi: '别担心，没问题',
          examplePinyin: 'Bié dānxīn, méi wèntí',
          exampleEn: 'Don\'t worry, no problem',
          exampleUz: 'Xavotir olmang, muammo yo\'q',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Worry and Relief" videosini ko\'ring',
      listening: '别担心，没问题',
      speaking: 'Reassure a friend using "don\'t worry".',
      speakingTarget: '别担心没问题',
    ),
    DayModel(
      dayNumber: 87,
      words: [
        Word(
          hanzi: '习惯',
          pinyin: 'xíguàn',
          translationEn: 'habit / to be used to',
          translationUz: 'odat / ko\'nikmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '习惯了 + [Activity]',
          explanationEn: 'Expressing adaptation to a habit or situation.',
          explanationUz: 'Odat yoki vaziyatga moslashishni ifodalash.',
          exampleHanzi: '我已经习惯了这里的生活',
          examplePinyin: 'Wǒ yǐjīng xíguàn le zhèlǐ de shēnghuó',
          exampleEn: 'I am already used to life here',
          exampleUz: 'Men bu yerdagi hayotga allaqachon o\'rganib qolganman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Life Habits" videosini ko\'ring',
      listening: '我已经习惯了这里的生活',
      speaking: 'Talk about things you are used to.',
      speakingTarget: '我已经习惯了这里的生活',
    ),
    DayModel(
      dayNumber: 88,
      words: [
        Word(
          hanzi: '了解',
          pinyin: 'liǎojiě',
          translationEn: 'to understand / know well',
          translationUz: 'yaxshi tushunmoq / bilmoq',
        ),
        Word(
          hanzi: '记得',
          pinyin: 'jìde',
          translationEn: 'to remember',
          translationUz: 'eslamoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '对... 很了解',
          explanationEn: 'Expressing deep knowledge about something.',
          explanationUz: 'Biror narsa haqida chuqur bilimni ifodalash.',
          exampleHanzi: '我对中国很了解',
          examplePinyin: 'Wǒ duì Zhōngguó hěn liǎojiě',
          exampleEn: 'I know China very well',
          exampleUz: 'Men Xitoyni juda yaxshi bilaman',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Memory and Knowledge" videosini ko\'ring',
      listening: '我对中国很了解',
      speaking: 'Talk about something you know well.',
      speakingTarget: '我对中国很了解',
    ),
    DayModel(
      dayNumber: 89,
      words: [
        Word(
          hanzi: '简单',
          pinyin: 'jiǎndān',
          translationEn: 'simple',
          translationUz: 'oddiy',
        ),
        Word(
          hanzi: '容易',
          pinyin: 'róngyì',
          translationEn: 'easy',
          translationUz: 'oson',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '[Activity] + 很有趣 / 很简单',
          explanationEn: 'Evaluating tasks and activities.',
          explanationUz: 'Vazifalar va harakatlarni baholash.',
          exampleHanzi: '这个问题很简单',
          examplePinyin: 'Zhège wèntí hěn jiǎndān',
          exampleEn: 'This question is very simple',
          exampleUz: 'Bu savol juda oddiy',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle:
          'HSK Tracker kanalidan "Evaluation of Tasks" videosini ko\'ring',
      listening: '这个问题很简单',
      speaking: 'Evaluate your learning process.',
      speakingTarget: '这个问题很简单',
    ),
    DayModel(
      dayNumber: 90,
      words: [
        Word(
          hanzi: '复习',
          pinyin: 'fùxí',
          translationEn: 'to review',
          translationUz: 'takrorlamoq',
        ),
        Word(
          hanzi: '准备',
          pinyin: 'zhǔnbèi',
          translationEn: 'to prepare',
          translationUz: 'tayyorlanmoq',
        ),
      ],
      grammarRules: [
        GrammarRule(
          formula: '复习 + [Content]',
          explanationEn: 'Reviewing learned material.',
          explanationUz: 'O\'rganilgan materialni takrorlash.',
          exampleHanzi: '我们要复习课文',
          examplePinyin: 'Wǒmen yào fùxí kèwén',
          exampleEn: 'We must review the text',
          exampleUz: 'Biz matnni takrorlashimiz kerak',
        ),
      ],
      videoUrl: 'https://www.youtube.com/watch?v=gCRnJYY_kJg',
      videoSource: 'HSK Tracker',
      videoTitle: 'HSK Tracker kanalidan "Final Review" videosini ko\'ring',
      listening: '我们要复习课文',
      speaking: 'Plan your final review session.',
      speakingTarget: '我们要复习课文',
    ),
  ];

  /// Get all 90 days
  List<DayModel> getAllDays() => List.unmodifiable(_allDays);

  /// Get a specific day by number (1-90)
  DayModel? getDay(int dayNumber) {
    if (dayNumber < 1 || dayNumber > 90) return null;
    return _allDays[dayNumber - 1];
  }

  /// Get days for a specific HSK level
  List<DayModel> getDaysByHSKLevel(int level) {
    return _allDays.where((day) => day.hskLevel == level).toList();
  }

  /// Get total number of days
  int get totalDays => _allDays.length;

  /// Get completed days count
  int getCompletedDaysCount() {
    return _allDays.where((day) => day.isCompleted).length;
  }

  /// Get completion percentage
  double getCompletionPercentage() {
    return (getCompletedDaysCount() / totalDays) * 100;
  }

  /// Get current day (first incomplete day)
  int getCurrentDay() {
    for (int i = 0; i < _allDays.length; i++) {
      if (!_allDays[i].isCompleted) {
        return i + 1;
      }
    }
    return 90; // All completed
  }

  /// Update completion status for a day
  void updateDayCompletion(int dayNumber, bool isCompleted) {
    if (dayNumber >= 1 && dayNumber <= 90) {
      _allDays[dayNumber - 1].isCompleted = isCompleted;
    }
  }
}
