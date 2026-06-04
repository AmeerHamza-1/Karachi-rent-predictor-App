// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class PredictorScreen extends StatefulWidget {
//   const PredictorScreen({super.key});
//   @override
//   State<PredictorScreen> createState() => _PredictorScreenState();
// }

// class _PredictorScreenState extends State<PredictorScreen> {
//   // ⚠️ Your PC IP address — change if needed

//   // Dropdown values
//   List<String> areas = [];
//   String? selectedArea;
//   String selectedType = "Apartment";
//   int selectedBeds = 2;
//   int selectedBaths = 1;

//   // Size input
//   final sizeCtrl = TextEditingController();
//   late

//   // Result
//   String predictedRent = "";
//   bool isLoading = false;
//   bool areasLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchAreas();
//   }

//   // Fetch areas from API

//   // Call predict API
//   Future<void> predictRent() async {
//     if (sizeCtrl.text.isEmpty) {
//       showError("Please enter the size in square feet.");
//       return;
//     }
//     if (selectedBaths > selectedBeds) {
//       showError("Bathrooms cannot be more than bedrooms.");
//       return;
//     }

//     setState(() {
//       isLoading = true;
//       predictedRent = "";
//     });

//     try {
//       final response = await http.post(
//         Uri.parse("$baseUrl/predict"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "area": selectedArea,
//           "type": selectedType,
//           "bedrooms": selectedBeds,
//           "bathrooms": selectedBaths,
//           "size_sqft": int.parse(sizeCtrl.text),
//         }),
//       );

//       final data = jsonDecode(response.body);
//       setState(() => predictedRent = data["rent_display"]);
//     } catch (e) {
//       showError("Something went wrong. Please try again.");
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   void showError(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(msg),
//         backgroundColor: Colors.red.shade700,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
// Widget sectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8, top: 4),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontWeight: FontWeight.w600,
//           fontSize: 14,
//           color: Color(0xFF1B5E20),
//         ),
//       ),
//     );
//   }

//   Widget card(Widget child) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       margin: const EdgeInsets.only(bottom: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }

//   Widget counterRow(String label, int value, VoidCallback dec, VoidCallback inc) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(label, style: const TextStyle(fontSize: 15)),
//         Row(
//           children: [
//             IconButton(
//               onPressed: dec,
//               icon: const Icon(Icons.remove_circle_outline),
//               color: const Color(0xFF1B5E20),
//             ),
//             Text(
//               "$value",
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             IconButton(
//               onPressed: inc,
//               icon: const Icon(Icons.add_circle_outline),
//               color: const Color(0xFF1B5E20),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   // ─── BUILD ────────────────────────────────────────────────────

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF1F8E9),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1B5E20),
//         title: const Text(
//           '🏠 Karachi Rent Predictor',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//       ),
//       body: areasLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   // Header info
//                   card(
//                     Row(
//                       children: [
//                         const Icon(Icons.info_outline, color: Color(0xFF1B5E20)),
//                         const SizedBox(width: 10),
//                         const Expanded(
//                           child: Text(
//                             "Fill in the details below to predict the monthly rent using our ML model.",
//                             style: TextStyle(fontSize: 13, color: Colors.black54),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Area Dropdown
//                   sectionTitle("📍 Area"),
//                   card(
//                     DropdownButtonHideUnderline(
//                       child: DropdownButton<String>(
//                         value: selectedArea,
//                         isExpanded: true,
//                         icon: const Icon(Icons.keyboard_arrow_down,
//                             color: Color(0xFF1B5E20)),
//                         items: areas.map((area) {
//                           return DropdownMenuItem(
//                             value: area,
//                             child: Text(area),
//                           );
//                         }).toList(),
//                         onChanged: (val) =>
//                             setState(() => selectedArea = val),
//                       ),
//                     ),
//                   ),

//                   // Property Type
//                   sectionTitle("🏢 Property Type"),
//                   card(
//                     Row(
//                       children: ["Apartment", "House"].map((type) {
//                         final selected = selectedType == type;
//                         return Expanded(
//                           child: GestureDetector(
//                             onTap: () => setState(() => selectedType = type),
//                             child: Container(
//                               margin: const EdgeInsets.symmetric(horizontal: 4),
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               decoration: BoxDecoration(
//                                 color: selected
//                                     ? const Color(0xFF1B5E20)
//                                     : Colors.grey.shade100,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: Text(
//                                 type == "Apartment" ? "🏢 Apartment" : "🏠 House",
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   color: selected ? Colors.white : Colors.black87,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),

//                   // Bedrooms & Bathrooms
//                   sectionTitle("🛏️ Bedrooms & Bathrooms"),
//                   card(
//                     Column(
//                       children: [
//                         counterRow(
//                           "🛏️ Bedrooms",
//                           selectedBeds,
//                           () { if (selectedBeds > 1) setState(() => selectedBeds--); },
//                           () { if (selectedBeds < 6) setState(() => selectedBeds++); },
//                         ),
//                         const Divider(),
//                         counterRow(
//                           "🚿 Bathrooms",
//                           selectedBaths,
//                           () { if (selectedBaths > 1) setState(() => selectedBaths--); },
//                           () { if (selectedBaths < 6) setState(() => selectedBaths++); },
//                         ),
//                       ],
//                     ),
//                   ),

//                   // Size
//                   sectionTitle("📐 Size (Square Feet)"),
//                   card(
//                     TextField(
//                       controller: sizeCtrl,
//                       keyboardType: TextInputType.number,
//                       decoration: const InputDecoration(
//                         hintText: "e.g. 1000",
//                         border: InputBorder.none,
//                         prefixIcon: Icon(Icons.straighten,
//                             color: Color(0xFF1B5E20)),
//                       ),
//                     ),
//                   ),

//                   // Predict Button
//                   SizedBox(
//                     width: double.infinity,
//                     height: 56,
//                     child: ElevatedButton(
//                       onPressed: isLoading ? null : predictRent,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF1B5E20),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                       ),
//                       child: isLoading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text(
//                               "🔮 Predict Monthly Rent",
//                               style: TextStyle(
//                                 fontSize: 18,
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Result Card
//                   if (predictedRent.isNotEmpty)
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(28),
//                       decoration: BoxDecoration(
//                         gradient: const LinearGradient(
//                           colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         borderRadius: BorderRadius.circular(24),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.green.shade200,
//                             blurRadius: 16,
//                             offset: const Offset(0, 8),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         children: [
//                           const Text(
//                             "🏠 Estimated Monthly Rent",
//                             style: TextStyle(
//                               color: Colors.white70,
//                               fontSize: 14,
//                             ),
//                           ),
//                           const SizedBox(height: 12),
//                           Text(
//                             predictedRent,
//                             style: const TextStyle(
//                               color: Colors.white,
//                               fontSize: 36,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             "$selectedArea • $selectedType • ${selectedBeds}bed ${selectedBaths}bath",
//                             style: const TextStyle(
//                               color: Colors.white60,
//                               fontSize: 13,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:karachi_rent_predictor/model/rent_prediction.dart';
import 'package:karachi_rent_predictor/provider/rent_provider.dart';
import 'package:provider/provider.dart';

class PredictorScreen extends StatefulWidget {
  const PredictorScreen({super.key});

  @override
  State<PredictorScreen> createState() => _PredictorScreenState();
}

class _PredictorScreenState extends State<PredictorScreen> {
  final TextEditingController sizeCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load areas when screen opens
    Future.microtask(() => context.read<RentProvider>().loadAreas());
  }

  @override
  void dispose() {
    sizeCtrl.dispose();
    super.dispose();
  }

  void onPredictPressed(RentProvider provider) {
    if (sizeCtrl.text.isEmpty) {
      showSnack("Please enter the size in square feet.", Colors.red);
      return;
    }
    final size = int.tryParse(sizeCtrl.text);
    if (size == null || size <= 0 || size < 100 || size > 10000) {
      showSnack("Please enter a valid size.", Colors.red);
      return;
    }
    provider.predictRent(size);
  }

  void showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ─── UI Helpers ───────────────────────────────────────

  Widget sectionTitle(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 4),
    child: Text(
      title,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 14,
        color: Color(0xFF1B5E20),
      ),
    ),
  );

  Widget card(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.06),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: child,
  );

  Widget counterRow(
    String label,
    int value,
    VoidCallback dec,
    VoidCallback inc,
  ) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(fontSize: 15)),
      Row(
        children: [
          IconButton(
            onPressed: dec,
            icon: const Icon(Icons.remove_circle_outline),
            color: const Color(0xFF1B5E20),
          ),
          Text(
            "$value",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: inc,
            icon: const Icon(Icons.add_circle_outline),
            color: const Color(0xFF1B5E20),
          ),
        ],
      ),
    ],
  );

  //stats card
  Widget _buildStatsCard(RentProvider provider) {
    if (provider.stats == null) return const SizedBox();
    final stats = provider.stats!;

    return card(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "🤖 ML Model Performance",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Accuracy Circle
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "${stats.accuracyPercent}%",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                      const Text(
                        "Accuracy",
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Error Box
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "±PKR ${(stats.avgErrorPkr / 1000).toStringAsFixed(1)}k",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const Text(
                        "Avg Error",
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Records Box
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "${stats.totalRecords}",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const Text(
                        "Records",
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Build ────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        title: const Text(
          '🏠 Karachi Rent Predictor',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Consumer<RentProvider>(
        builder: (context, provider, _) {
          // Show loading while fetching areas
          if (provider.state == RentState.loadingAreas) {
            return const Center(child: CircularProgressIndicator());
          }

          // Show error if areas failed to load
          if (provider.state == RentState.error && provider.areas.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.wifi_off, size: 60, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text(
                    "Cannot connect to API",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text("Make sure karachi_app.py is running"),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => provider.loadAreas(),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Info card
                card(
                  const Row(
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF1B5E20)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Fill in the details to predict monthly rent using our ML model.",
                          style: TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ),
                    ],
                  ),
                ),

                //model stats card
                _buildStatsCard(provider),

                // Area Dropdown
                sectionTitle("📍 Area"),
                card(
                  DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: provider.selectedArea.isEmpty
                          ? null
                          : provider.selectedArea,
                      isExpanded: true,
                      icon: const Icon(
                        Icons.keyboard_arrow_down,
                        color: Color(0xFF1B5E20),
                      ),
                      items: provider.areas.map((area) {
                        return DropdownMenuItem(value: area, child: Text(area));
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) provider.setArea(val);
                      },
                    ),
                  ),
                ),

                // Property Type
                sectionTitle("🏢 Property Type"),
                card(
                  Row(
                    children: ["Apartment", "House"].map((type) {
                      final selected = provider.selectedType == type;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => provider.setType(type),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFF1B5E20)
                                  : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              type == "Apartment" ? "🏢 Apartment" : "🏠 House",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: selected ? Colors.white : Colors.black87,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Bedrooms & Bathrooms
                sectionTitle("🛏️ Bedrooms & Bathrooms"),
                card(
                  Column(
                    children: [
                      counterRow(
                        "🛏️ Bedrooms",
                        provider.bedrooms,
                        () => provider.decrementBedrooms(),
                        () => provider.incrementBedrooms(),
                      ),
                      const Divider(),
                      counterRow(
                        "🚿 Bathrooms",
                        provider.bathrooms,
                        () => provider.decrementBathrooms(),
                        () => provider.incrementBathrooms(),
                      ),
                    ],
                  ),
                ),

                // Size input
                sectionTitle("📐 Size (Square Feet)"),
                card(
                  TextField(
                    controller: sizeCtrl,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => provider.resetPrediction(),
                    decoration: const InputDecoration(
                      hintText: "e.g. 1000",
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.straighten,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                  ),
                ),

                // Predict Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: provider.state == RentState.loadingPrediction
                        ? null
                        : () => onPredictPressed(provider),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B5E20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: provider.state == RentState.loadingPrediction
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "🔮 Predict Monthly Rent",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 24),

                // Result Card
                if (provider.state == RentState.success &&
                    provider.prediction != null)
                  _buildResultCard(provider.prediction!),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultCard(RentPrediction prediction) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.green.shade200,
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "🏠 Estimated Monthly Rent",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Text(
            prediction.rentDisplay,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "${prediction.area} • ${prediction.type} • "
            "${prediction.bedrooms}bed ${prediction.bathrooms}bath • "
            "${prediction.sizeSqft} sqft",
            style: const TextStyle(color: Colors.white60, fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
