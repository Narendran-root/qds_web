import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyWebApp());
}

class MyWebApp extends StatelessWidget {
  const MyWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QDStwin - MVP',
      theme: ThemeData.light().copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.light().textTheme,
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.tealAccent,
        ),
      ),
      home: const SinglePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SinglePage extends StatelessWidget {
  const SinglePage({super.key});

  void _showLearnMoreDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Coming Soon"),
        content: const Text(
          "We're working on an AI-powered journaling engine using advanced LLM models. "
          "This will personalize your habit patterns, visualize your decision-making tree, "
          "and help you reflect on life through an intelligent lens. Stay tuned!",
        ),
        actions: [
          TextButton(
            child: const Text("Got it"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();

    return Scaffold(
      body: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const IntroSection(),
            const SizedBox(height: 60),
            const AboutSection(),
            const SizedBox(height: 60),
            FeatureSection(onLearnMorePressed: () => _showLearnMoreDialog(context)),
            const SizedBox(height: 60),
            const ContactSection(),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }
}

class IntroSection extends StatelessWidget {
  const IntroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'QDStwin',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Colors.tealAccent,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Reinvent your habits. Reflect on your decisions. \nBuild your best life — one day at a time.',
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.black12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'What is QDStwin?',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'QDStwin is an early-stage tool built to help users track daily habits, identify patterns in life decisions, '
            'and build a meaningful self-growth journey.\n\n'
            'With our MVP, we’re focusing on the core experience — giving you simple yet powerful habit logs, reflective insights, '
            'and a personalized growth plan that evolves with your life.',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}

class FeatureSection extends StatelessWidget {
  final VoidCallback onLearnMorePressed;

  const FeatureSection({super.key, required this.onLearnMorePressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Upcoming Features',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            '• Smart habit calendar with insight visualization\n'
            '• Journal your life with AI-powered reflections\n'
            '• Visual map of decisions and growth markers\n'
            '• Personalized suggestions for life alignment\n',
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onLearnMorePressed,
            child: const Text('Learn More'),
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.black12,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Get in Touch',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: messageController,
              decoration: const InputDecoration(
                labelText: 'Message',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Message sent!')),
                  );
                  nameController.clear();
                  emailController.clear();
                  messageController.clear();
                }
              },
              child: const Text('Send'),
            ),
          ],
        ),
      ),
    );
  }
}
