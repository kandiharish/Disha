import 'package:flutter/material.dart';

class RoadmapScreen extends StatelessWidget {
  final String persona;
  const RoadmapScreen({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    final bool is12thGrade = persona == '12th Grade Student';
    final title = is12thGrade ? 'JEE Main & Advanced Roadmap' : 'Cloud Architect Roadmap';

    // Static data for the prototype
    final roadmapSteps = is12thGrade
        ? [
            {
              "time": "MONTH 1-3: FOUNDATION",
              "title": "Master Class 11 Syllabus",
              "description": "Build a strong conceptual foundation in Physics, Chemistry, and Maths.",
              "link": "NCERT Textbooks (Official Site)",
              "testimonial": null,
            },
            {
              "time": "MONTH 4-6: ADVANCED TOPICS",
              "title": "Cover Class 12 Syllabus",
              "description": "Focus on high-weightage topics and complex problem-solving.",
               "link": "Physics Wallah - JEE Series (YouTube)",
              "testimonial": null,
            },
            {
              "time": "MONTH 7-9: PRACTICE",
              "title": "Solve Previous Year Papers",
              "description": "Solve at least 10 years of past papers to understand exam patterns.",
               "link": null,
              "testimonial": {
                "name": "Anjali S.",
                "role": "IIT Delhi Student",
                "quote": "This was a game changer. I realized I was weak in Thermodynamics only after solving 2018's paper."
              }
            }
          ]
        : [
            {
              "time": "MONTH 1-2: CERTIFICATION",
              "title": "AWS Certified Solutions Architect",
              "description": "This is the industry-standard certification. Focus on core services like EC2, S3, VPC, and IAM.",
              "link": "A Cloud Guru - AWS Course",
              "testimonial": {
                "name": "Priya N.",
                "role": "Cloud Engineer @ Infosys",
                "quote": "Don't just watch videos, get hands-on with the AWS Free Tier. It made all the difference in my interview."
              }
            },
            {
              "time": "MONTH 3-4: HANDS-ON PROJECTS",
              "title": "Build a Serverless Application",
              "description": "Deploy a real-world project using Lambda, API Gateway, and DynamoDB.",
              "link": "FreeCodeCamp - Serverless Project",
              "testimonial": null
            }
          ];

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.picture_as_pdf_outlined)),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: roadmapSteps.length,
        itemBuilder: (context, index) {
          final step = roadmapSteps[index];
          return _RoadmapStepCard(
            time: step['time'] as String,
            title: step['title'] as String,
            description: step['description'] as String,
            link: step['link'] as String?,
            testimonial: step['testimonial'] as Map<String, String>?,
          );
        },
      ),
    );
  }
}

class _RoadmapStepCard extends StatelessWidget {
  final String time;
  final String title;
  final String description;
  final String? link;
  final Map<String, String>? testimonial;

  const _RoadmapStepCard({
    required this.time,
    required this.title,
    required this.description,
    this.link,
    this.testimonial,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(time, style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            Text(description, style: TextStyle(color: Colors.grey.shade700)),
            const Divider(height: 32),
            if (link != null)
              _buildLink(link!),
            if (testimonial != null)
              _buildTestimonial(testimonial!),
          ],
        ),
      ),
    );
  }

  Widget _buildLink(String text) {
    return InkWell(
      onTap: (){},
      child: Row(
        children: [
          const Icon(Icons.link, color: Colors.indigo, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.indigo, decoration: TextDecoration.underline))),
        ],
      ),
    );
  }

  Widget _buildTestimonial(Map<String, String> data) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey.shade300,
            child: Text(data['name']![0], style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${data['name']} - ${data['role']}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  '"${data['quote']}"',
                  style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic, color: Colors.grey.shade800),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
