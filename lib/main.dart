import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Kept from your state definition if needed later
  bool _isObscured = true; 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio Design',
      theme: ThemeData.dark(),
      home: Scaffold(
        body: Container(
          // Full-screen deep purple gradient background matching the UI template
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF130B24), // Dark plum
                Color(0xFF090514), // Deep obsidian
              ],
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 1. HEADER NAV BAR ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'PORTFOLIO',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.purpleAccent),
                    ),
                    Row(
                      children: [
                        _buildNavText('7902884444'),
                        const SizedBox(width: 20),
                        _buildNavText('shahaanashraf047@gmail.com'),
                        const SizedBox(width: 40),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 50),

                // --- 2. HERO SECTION ---
                const Text(
                  'Hello! I am Shahaan Ashraf',
                  style: TextStyle(color: Colors.purpleAccent, fontSize: 16),
                ),
                const SizedBox(height: 10),
                const Text(
                  "I'm a Computer Science student and a part time forex and crypto trader.",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 15),
                Text(
                  'Started with airdrops and testnets followed by trading.'
                  'I have a win rate of 60% with an avg profit of 20% of the income per month',
                  style: TextStyle(color: Colors.grey[400], fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 40),

                // --- 3. WORK EXPERIENCE / SERVICES CARDS ---
                const Text(
                  'Skills & Experience',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 20),
                _buildExperienceCard('CRYPTO AND FOREX TRADER', 'I have been doing trading for 2 years and i am doing account management too'),
                const SizedBox(height: 15),
                _buildExperienceCard('FREELANCING', 'I had an online shopping platform of gadgets,costumes and electronic devices.'),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- RESTORED MISSING HELPERS ---

  // Nav text widget builder
  Widget _buildNavText(String title) {
    return Text(
      title,
      style: const TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500),
    );
  }

  // Experience card widget builder
  Widget _buildExperienceCard(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF160E29),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.purple.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.currency_exchange, color: Colors.purpleAccent),
          ),
          const SizedBox(width: 16),
          Expanded( // Added Expanded to handle long text gracefully without overflowing
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 13, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}