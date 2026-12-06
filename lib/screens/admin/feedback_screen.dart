import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const Color _accent = Color(0xFF8C5A2B);
const Color _text = Color(0xFF5C4632);
const String _feedbackEmail = 'ksmiertka@gmail.com';
const String _feedbackSubject = 'Feedback odnośnie aplikacji nihongolab';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final body = _controller.text.trim();
    if (body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Napisz najpierw swoją wiadomość')),
      );
      return;
    }

    final uri = Uri.parse(
      'mailto:$_feedbackEmail'
      '?subject=${Uri.encodeQueryComponent(_feedbackSubject)}'
      '&body=${Uri.encodeQueryComponent(body)}',
    );

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nie znaleziono aplikacji e-mail na urządzeniu'),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nie udało się otworzyć e-maila')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF4),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFBF4),
        foregroundColor: _accent,
        title: const Text('Wyślij feedback'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E2C6),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Text(
                  'Masz pomysł na nową funkcję albo coś działa nie tak? '
                  'Napisz do nas — wiadomość otworzy się w Twojej aplikacji '
                  'e-mail z gotowym tytułem.',
                  style: TextStyle(
                    color: _text,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _controller,
                maxLines: 10,
                minLines: 6,
                decoration: InputDecoration(
                  labelText: 'Twoja wiadomość',
                  hintText: 'Napisz, co chciałbyś zmienić albo dodać…',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _send,
                icon: const Icon(Icons.mail_outline_rounded),
                label: const Text('Otwórz e-mail i wyślij'),
                style: FilledButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
