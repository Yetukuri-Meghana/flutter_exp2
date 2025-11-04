import 'package:flutter/material.dart';

void main() {
  runApp(const TranslatorApp());
}

class TranslatorApp extends StatelessWidget {
  const TranslatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Language Translator",
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Language Translator',
            style: TextStyle(letterSpacing: 3),
          ),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
        ),
        body: ListView(
          children: const [
            TranslationItem(
              fromLang: "English",
              toLang: "Spanish",
              sampleText: "Hello → Hola",
              image: 'assets/images/english.png',
            ),
            TranslationItem(
              fromLang: "Hindi",
              toLang: "English",
              sampleText: "नमस्ते → Hello",
              image: 'assets/images/hindi.png',
            ),
            TranslationItem(
              fromLang: "French",
              toLang: "English",
              sampleText: "Bonjour → Good Morning",
              image: 'assets/images/french.png',
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Custom List Item Widget
class TranslationItem extends StatelessWidget {
  final String fromLang;
  final String toLang;
  final String sampleText;
  final String image;

  const TranslationItem({
    super.key,
    required this.fromLang,
    required this.toLang,
    required this.sampleText,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            image,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(
          "$fromLang → $toLang",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(sampleText),
        trailing: const Icon(Icons.g_translate, color: Colors.blue, size: 32),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Translating from $fromLang to $toLang")),
          );
        },
      ),
    );
  }
}
