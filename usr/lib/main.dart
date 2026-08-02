import 'package:flutter/material.dart';

void main() {
  runApp(const PkkApp());
}

class PkkApp extends StatelessWidget {
  const PkkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kewirausahaan SMK 11',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainMenuScreen(),
      },
    );
  }
}

class Topic {
  final String id;
  final String title;
  final String description;
  final String content;
  final IconData icon;
  final List<Map<String, Object>> quiz;

  const Topic({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.icon,
    required this.quiz,
  });
}

const List<Topic> topics = [
  Topic(
    id: '1',
    title: 'Sikap & Perilaku Wirausahawan',
    description: 'Mengenal karakteristik dan mindset seorang pengusaha sukses.',
    content: '''
Wirausahawan adalah seseorang yang berani mengambil risiko untuk membuka usaha dalam berbagai kesempatan. 

Karakteristik Wirausahawan:
1. Percaya Diri: Keyakinan pada kemampuan diri.
2. Berorientasi pada Tugas dan Hasil: Fokus pada pencapaian dan prestasi.
3. Pengambil Risiko: Berani mengambil risiko yang terukur.
4. Kepemimpinan: Mampu memimpin dan terbuka terhadap kritik.
5. Keorisinilan: Kreatif, inovatif, dan fleksibel.
6. Berorientasi ke Masa Depan: Memiliki visi jangka panjang.

Kreativitas adalah kemampuan untuk menciptakan sesuatu yang baru. Inovasi adalah proses menerapkan kreativitas dalam praktik untuk menghasilkan nilai baru.
''',
    icon: Icons.person_outline,
    quiz: [
      {
        'question': 'Manakah yang BUKAN merupakan karakteristik wirausahawan?',
        'options': ['Percaya diri', 'Takut mengambil risiko', 'Kepemimpinan', 'Kreatif'],
        'answer': 1,
      },
      {
        'question': 'Kemampuan menciptakan sesuatu yang baru disebut...',
        'options': ['Inovasi', 'Kreativitas', 'Produktivitas', 'Fleksibilitas'],
        'answer': 1,
      }
    ]
  ),
  Topic(
    id: '2',
    title: 'Peluang Usaha',
    description: 'Menganalisis peluang usaha barang dan jasa di sekitar kita.',
    content: '''
Peluang usaha adalah sebuah kesempatan yang ada dan bisa dimanfaatkan untuk mendapatkan keuntungan.

Ciri-ciri Peluang Usaha yang Baik:
1. Orisinil dan tidak meniru.
2. Mengantisipasi perubahan, persaingan, dan kebutuhan pasar.
3. Sesuai dengan minat wirausahawan.
4. Tingkat kelayakan usaha teruji.
5. Ada keyakinan untuk mewujudkannya.

Sumber Peluang Usaha:
- Dari diri sendiri (hobi, keahlian, pengetahuan).
- Dari lingkungan (usaha orang tua, lingkungan rumah).
- Dari perubahan yang terjadi (perubahan gaya hidup, peraturan, musim).
- Dari konsumen (keluhan, saran, harapan konsumen).
''',
    icon: Icons.lightbulb_outline,
    quiz: [
      {
        'question': 'Salah satu sumber peluang usaha dari diri sendiri adalah...',
        'options': ['Keluhan konsumen', 'Peraturan pemerintah', 'Hobi pribadi', 'Kondisi lingkungan'],
        'answer': 2,
      }
    ]
  ),
  Topic(
    id: '3',
    title: 'Hak Atas Kekayaan Intelektual',
    description: 'Memahami HAKI (Hak Cipta, Merek, Paten) untuk produk.',
    content: '''
Hak Atas Kekayaan Intelektual (HAKI) adalah hak eksklusif yang diberikan suatu hukum atau peraturan kepada seseorang atau sekelompok orang atas karya ciptanya.

Tujuan HAKI:
1. Antisipasi pelanggaran HAKI orang lain.
2. Meningkatkan daya saing dan pangsa pasar.
3. Sebagai bahan pertimbangan dalam strategi bisnis.

Macam-macam HAKI:
- Hak Cipta: Hak eksklusif pencipta di bidang ilmu pengetahuan, seni, dan sastra.
- Hak Kekayaan Industri: Meliputi Hak Paten, Hak Merek, Desain Industri, Desain Tata Letak Sirkuit Terpadu, Rahasia Dagang.
''',
    icon: Icons.gavel,
    quiz: [
      {
        'question': 'Hak eksklusif pencipta di bidang ilmu pengetahuan, seni, dan sastra disebut...',
        'options': ['Hak Paten', 'Hak Merek', 'Hak Cipta', 'Desain Industri'],
        'answer': 2,
      }
    ]
  ),
  Topic(
    id: '4',
    title: 'Desain & Kemasan Produk',
    description: 'Konsep desain, prototipe, dan pentingnya kemasan.',
    content: '''
Desain produk adalah proses menciptakan produk baru yang akan dijual oleh perusahaan untuk pelanggannya.
Prototipe adalah bentuk awal atau standar ukuran dari sebuah entitas.

Fungsi Kemasan:
1. Melindungi produk dari kerusakan (Fungsi Protektif).
2. Memudahkan pengiriman dan penyimpanan.
3. Memberikan informasi produk (label).
4. Menarik minat pembeli (Fungsi Promosional).

Jenis Kemasan:
- Primer: Langsung bersentuhan dengan produk.
- Sekunder: Melindungi kemasan primer.
- Tersier: Untuk distribusi dan transportasi.
''',
    icon: Icons.inventory_2_outlined,
    quiz: [
      {
        'question': 'Kemasan yang langsung bersentuhan dengan produk disebut kemasan...',
        'options': ['Tersier', 'Sekunder', 'Primer', 'Distribusi'],
        'answer': 2,
      }
    ]
  ),
];

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kewirausahaan SMK Kls 11'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double maxWidth = constraints.maxWidth > 800 ? 800 : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: maxWidth,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: topics.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 24.0, top: 8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Produk Kreatif & Kewirausahaan',
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Pilih materi untuk mulai belajar.',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black54),
                            ),
                          ],
                        ),
                      );
                    }
                    
                    final topic = topics[index - 1];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 16.0),
                      elevation: 2,
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TopicDetailScreen(topic: topic),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context).colorScheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  topic.icon, 
                                  size: 32, 
                                  color: Theme.of(context).colorScheme.primary
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      topic.title,
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      topic.description,
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black54),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TopicDetailScreen extends StatelessWidget {
  final Topic topic;

  const TopicDetailScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double maxWidth = constraints.maxWidth > 800 ? 800 : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: maxWidth,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(topic.icon, size: 40, color: Theme.of(context).colorScheme.primary),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              topic.title,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                        ),
                        child: Text(
                          topic.content,
                          style: const TextStyle(fontSize: 16, height: 1.6),
                        ),
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => QuizScreen(topic: topic),
                              ),
                            );
                          },
                          icon: const Icon(Icons.quiz),
                          label: const Text('Mulai Kuis Latihan', style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  final Topic topic;

  const QuizScreen({super.key, required this.topic});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedAnswerIndex;
  bool _isAnswerChecked = false;
  int _score = 0;

  void _checkAnswer() {
    if (_selectedAnswerIndex == null) return;

    setState(() {
      _isAnswerChecked = true;
      if (_selectedAnswerIndex == widget.topic.quiz[_currentQuestionIndex]['answer'] as int) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.topic.quiz.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _isAnswerChecked = false;
      });
    } else {
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Hasil Kuis'),
        content: Text('Anda menjawab benar $_score dari ${widget.topic.quiz.length} pertanyaan.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Close quiz screen
            },
            child: const Text('Selesai'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.topic.quiz[_currentQuestionIndex];
    final options = question['options'] as List<String>;
    final correctAnswerIndex = question['answer'] as int;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kuis Latihan'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double maxWidth = constraints.maxWidth > 800 ? 800 : constraints.maxWidth;
            return Center(
              child: SizedBox(
                width: maxWidth,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Pertanyaan ${_currentQuestionIndex + 1} dari ${widget.topic.quiz.length}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        question['question'] as String,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 32),
                      ...List.generate(options.length, (index) {
                        bool isCorrect = _isAnswerChecked && index == correctAnswerIndex;
                        bool isSelectedIncorrect = _isAnswerChecked && _selectedAnswerIndex == index && index != correctAnswerIndex;
                        
                        Color backgroundColor = Theme.of(context).colorScheme.surface;
                        Color borderColor = Theme.of(context).colorScheme.outlineVariant;
                        
                        if (isCorrect) {
                          backgroundColor = Colors.green.shade100;
                          borderColor = Colors.green;
                        } else if (isSelectedIncorrect) {
                          backgroundColor = Colors.red.shade100;
                          borderColor = Colors.red;
                        } else if (_selectedAnswerIndex == index) {
                          backgroundColor = Theme.of(context).colorScheme.primaryContainer;
                          borderColor = Theme.of(context).colorScheme.primary;
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: InkWell(
                            onTap: _isAnswerChecked ? null : () {
                              setState(() {
                                _selectedAnswerIndex = index;
                              });
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: backgroundColor,
                                border: Border.all(color: borderColor, width: 2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      options[index],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: _selectedAnswerIndex == index ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                  if (isCorrect) const Icon(Icons.check_circle, color: Colors.green),
                                  if (isSelectedIncorrect) const Icon(Icons.cancel, color: Colors.red),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      const Spacer(),
                      SizedBox(
                        height: 50,
                        child: FilledButton(
                          onPressed: _selectedAnswerIndex == null ? null : (_isAnswerChecked ? _nextQuestion : _checkAnswer),
                          child: Text(_isAnswerChecked ? (_currentQuestionIndex < widget.topic.quiz.length - 1 ? 'Pertanyaan Selanjutnya' : 'Lihat Hasil') : 'Cek Jawaban', style: const TextStyle(fontSize: 16)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}
