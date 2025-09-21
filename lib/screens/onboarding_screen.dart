import 'package:flutter/material.dart';
import 'dashboard_screen.dart'; // The final destination

class OnboardingScreen extends StatefulWidget {
  final String persona;
  const OnboardingScreen({super.key, required this.persona});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  String _userName = '';

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      // Last step: Show analyzing screen and navigate
      _showAnalyzingAndNavigate();
    }
  }
  
  void _previousPage() {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
  }

  void _showAnalyzingAndNavigate() {
    // Show a loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Dialog(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 24),
              Text(
                'Synthesizing Your Profile...',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );

    // After a delay, close the dialog and navigate to the dashboard
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.of(context).pop(); // Close the dialog
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => DashboardScreen(persona: widget.persona, userName: _userName.isNotEmpty ? _userName : 'User')),
      );
    });
  }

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
          children: [
            // Step Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPage >= index
                        ? Theme.of(context).primaryColor
                        : Colors.grey.shade300,
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(), // Disable swiping
                onPageChanged: (page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: [
                  _buildStep(
                    title: "What's your name?",
                    subtitle: "Let's start with your name.",
                    child: TextField(
                      onChanged: (value) => _userName = value,
                      decoration: const InputDecoration(
                        hintText: "e.g., Akash Sharma",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  _buildStep(
                    title: "Upload Documents",
                    subtitle: "Share marksheets or your resume for a deeper analysis.",
                    child: _buildFileUploadBox(),
                  ),
                  _buildStep(
                    title: "Record a 60s Intro",
                    subtitle: "Tell us about your goals and aspirations.",
                    child: _buildVideoBox(),
                  ),
                  _buildStep(
                    title: "Ready to Go!",
                    subtitle: "You're all set. Let's start the analysis.",
                    child: const Center(child: Icon(Icons.check_circle_outline, color: Colors.green, size: 80)),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: _nextPage,
              child: Text(_currentPage == 3 ? 'Start Analysis' : 'Next'),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStep({required String title, required String subtitle, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(subtitle, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black54)),
        const SizedBox(height: 32),
        child,
      ],
    );
  }

  Widget _buildFileUploadBox() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, style: BorderStyle.dashed, width: 2),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_upload_outlined, color: Colors.grey, size: 48),
            SizedBox(height: 8),
            Text('Tap to upload a file'),
          ],
        ),
      ),
    );
  }
    Widget _buildVideoBox() {
    return Container(
      height: 150,
       decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.videocam_outlined, color: Colors.white, size: 48),
            SizedBox(height: 8),
            Text('Camera Preview', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
