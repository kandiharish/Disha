import 'package:flutter/material.dart';
import 'onboarding_screen.dart'; // The next step in the journey

class PersonaScreen extends StatelessWidget {
  const PersonaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Tell us about yourself',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'This helps us personalize your journey.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black54),
            ),
            const SizedBox(height: 32),
            _PersonaCard(
              icon: Icons.school_outlined,
              title: '12th Grade Student',
              subtitle: 'Get advice on degrees & entrance exams.',
              color: Colors.indigo.shade100,
              iconColor: Colors.indigo,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const OnboardingScreen(persona: '12th Grade Student')));
              },
            ),
            const SizedBox(height: 16),
            _PersonaCard(
              icon: Icons.menu_book_outlined,
              title: 'University Student',
              subtitle: 'Find career paths & skill roadmaps.',
              color: Colors.purple.shade100,
              iconColor: Colors.purple,
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const OnboardingScreen(persona: 'University Student')));
              },
            ),
            const SizedBox(height: 16),
             _PersonaCard(
              icon: Icons.work_outline,
              title: 'Working Professional',
              subtitle: 'Upskill or switch your career.',
              color: Colors.green.shade100,
              iconColor: Colors.green,
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => const OnboardingScreen(persona: 'Working Professional')));
              },
            ),
          ],
        ),
      ),
    );
  }
}

// A reusable widget for the persona cards to keep the code clean
class _PersonaCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _PersonaCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color,
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}
