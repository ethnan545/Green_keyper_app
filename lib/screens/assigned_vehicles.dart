import 'package:flutter/material.dart';
import 'checklisttime.dart'; // ✅ Import Checklist Page

class AssignedVehiclesPage extends StatelessWidget {
  const AssignedVehiclesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> vehicles = [
      "Nostalgia",
      "Ocean Whisper",
      "Silver Horizon",
      "Honda Civic (ABC 9832)",
      "Suzuki Cultus (BKX 2245)",
      "Suzuki Alto (MEP 4521)",
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(102), // ✅ AppBar height
        child: AppBar(
          backgroundColor: const Color(0xFF057B99), // ✅ Custom background
          elevation: 0,
          titleSpacing: 0,
          centerTitle: false,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
            onPressed: () => Navigator.pop(context),
          ),
          title: Row(
            children: [
              // ✅ Vehicle icon image
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Image.asset(
                  "assets/images/car.png", // replace with your asset
                  width: 36,
                  height: 36,
                ),
              ),
              const Text(
                "Assigned Vehicles",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          children: [
            // 🔹 Search Box with new layout
            Container(
              width: 401,
              height: 68,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300, width: 1),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search Vehicles",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 20),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 Vehicle List
            Expanded(
              child: ListView.builder(
                itemCount: vehicles.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 401,
                    height: 68,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: index == 1
                          ? const Color(0xFFE0F2F1) // highlight selected
                          : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: index == 1
                            ? const Color(0xFF057B99)
                            : Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    child: ListTile(
                      leading: Image.asset(
                        "assets/images/car.png", // ✅ replace with your image
                        width: 36,
                        height: 36,
                      ),
                      title: Text(
                        vehicles[index],
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 18,
                        color: Colors.black,
                      ),
                      onTap: () {
                        // ✅ Navigate to ChecklistTimePage
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChecklistTimePage(),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
