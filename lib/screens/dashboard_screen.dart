import 'package:flutter/material.dart';
import 'roadmap_screen.dart'; // The final step

class DashboardScreen extends StatelessWidget {
  final String persona;
  final String userName;

  const DashboardScreen({super.key, required this.persona, required this.userName});

  @override
  Widget build(BuildContext context) {
    // Determine content based on persona
    final is12thGrade = persona == '12th Grade Student';
    final primaryRecommendation = is12thGrade ? 'B.Tech - Computer Science' : 'Cloud Solutions Architect';
    final matchPercentage = is12thGrade ? '95% Match' : '92% Match';
    final recommendationReason = is12thGrade
        ? 'Your strong performance in PCM and interest in problem-solving make this a great fit.'
        : 'Your background in Computer Science and interest in systems design align perfectly with this high-demand role.';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome, $userName!', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(
                'Here is your personalized ${is12thGrade ? "educational" : "career"} path.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black54),
              ),
              const SizedBox(height: 32),
              
              // Primary Recommendation Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3)),
                  color: Theme.of(context).primaryColor.withOpacity(0.05),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(primaryRecommendation, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(matchPercentage, style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 16),
                    Text(recommendationReason, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),

              const SizedBox(height: 32),
              Text("Your Core Strengths", style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              const Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  _StrengthChip(label: 'Analytical Reasoning', color: Colors.green),
                  _StrengthChip(label: 'Problem Solving', color: Colors.blue),
                  _StrengthChip(label: 'Systems Thinking', color: Colors.purple),
                ],
              ),

              const SizedBox(height: 32),
               Text("Live Market Data", style: Theme.of(context).textTheme.titleLarge),
               const SizedBox(height: 16),
               Container(
                 padding: const EdgeInsets.all(16),
                 decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey.shade100,
                 ),
                 child: Row(
                   children: [
                      Text("⚡", style: TextStyle(fontSize: 24)),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          is12thGrade 
                          ? "22% projected growth for CS graduates in India in the next 5 years."
                          : "12,400+ new Cloud jobs posted on LinkedIn India this month.",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.black87)
                        ),
                      )
                   ],
                 ),
               ),
              
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => RoadmapScreen(persona: persona)),
                  );
                },
                child: Text('Explore ${is12thGrade ? "Exam" : "Skill"} Roadmap'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StrengthChip extends StatelessWidget {
  final String label;
  final Color color;
  const _StrengthChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: color.shade100,
      labelStyle: TextStyle(color: color.shade900, fontWeight: FontWeight.w500),
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}
