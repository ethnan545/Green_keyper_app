import 'package:flutter/material.dart';
import 'submission.dart'; // ✅ Keep the correct import

class ChecklistPage extends StatefulWidget {
  const ChecklistPage({super.key});

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  Set<int> completedSteps = {}; // ✅ Track multiple completed steps

  final List<String> checklistItems = [
    'Place Dock/Deck Mats at Nostalgia.',
    'Switch the Shore Power Dock Station Breakers right to "off."',
    'Remove the Shore Power Cord & store properly on the Shore Power Dock Station.',
    'Rotate all Three (3) Battery Selectors to "on" with the (1,1,2) Configuration.',
    'Store all Instrument/Stereo Covers properly on the top shelf of the Cabin.',
    'Switch "Air/Cooler Pump", "Cabin Air" and "Helm Air" Breakers left to "off."',
    'Rinse Nostalgia with fresh water.',
    'Switch "Air/Cooler Pump", "Cabin Air" and "Helm Air" Breakers left to "off."',
  ];

  @override
  Widget build(BuildContext context) {
    double progress = checklistItems.isEmpty
        ? 0
        : (completedSteps.length / checklistItems.length).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Column(
        children: [
          // ✅ Full-width Top Bar
          Container(
            width: double.infinity,
            height: 90,
            color: const Color(0xFF057B99),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.list_alt, color: Colors.white, size: 28),
                const SizedBox(width: 8),
                const Text(
                  "Checklist (8)",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          // ✅ Main Centered Content
          Expanded(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 800,
                ), // Limit width for web
                child: Column(
                  children: [
                    // Progress Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 8,
                                color: const Color(0xFF057B99),
                                backgroundColor: Colors.grey.shade300,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${(progress * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Scrollable Checklist
                    Expanded(
                      child: Scrollbar(
                        thumbVisibility: true,
                        thickness: 6,
                        radius: const Radius.circular(10),
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 16,
                          ),
                          itemCount: checklistItems.length,
                          itemBuilder: (context, index) {
                            bool isCompleted = completedSteps.contains(index);

                            return Container(
                              constraints: const BoxConstraints(maxWidth: 750),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Timeline Numbers
                                  Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            if (isCompleted) {
                                              completedSteps.remove(index);
                                            } else {
                                              completedSteps.add(index);
                                            }
                                          });
                                        },
                                        child: Container(
                                          width: 29,
                                          height: 29,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: isCompleted
                                                ? const Color(0xFF057B99)
                                                : Colors.white,
                                            border: Border.all(
                                              color: isCompleted
                                                  ? const Color(0xFF057B99)
                                                  : Colors.grey,
                                              width: 1,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              '${index + 1}',
                                              style: TextStyle(
                                                color: isCompleted
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      if (index != checklistItems.length - 1)
                                        Container(
                                          width: 2,
                                          height: 40,
                                          color: Colors.grey.shade300,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(width: 12),

                                  // Checklist Item Text + Checkbox + Flag
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 20,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Task Text
                                          Expanded(
                                            child: Text(
                                              checklistItems[index],
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.black87,
                                                height: 1.4,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),

                                          // Checkbox
                                          Checkbox(
                                            value: isCompleted,
                                            onChanged: (value) {
                                              setState(() {
                                                if (value == true) {
                                                  completedSteps.add(index);
                                                } else {
                                                  completedSteps.remove(index);
                                                }
                                              });
                                            },
                                            activeColor: const Color(
                                              0xFF057B99,
                                            ),
                                          ),

                                          // Flag Icon
                                          const Icon(
                                            Icons.flag_outlined,
                                            color: Colors.grey,
                                            size: 20,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    // Bottom Next Button
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 750),
                        child: SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () {
                              // ✅ Navigate to SubmissionPage
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SubmissionPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF057B99),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Next',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
