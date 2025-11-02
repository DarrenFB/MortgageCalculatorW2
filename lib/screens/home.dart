import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double _currentSliderPrimaryValue = 0.2;
  int _selectedTerm = 30;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 230, 190),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 90,
                      height: 40,
                      child: Image.asset(
                        "assets/mortage_calculator.png",
                        width: 90,
                        height: 40,
                      ),
                    ),
                    const Icon(Icons.dark_mode),
                  ],
                ),
              ),

              // ===== Home Price =====
              LabeledValueBox(
                label: "Home Price",
                icon: Image.asset("assets/dollar.png", width: 25, height: 25),
                value: "150,000",
              ),
              ValueSliderSection(
                value: _currentSliderPrimaryValue,
                onChanged: (v) {
                  setState(() => _currentSliderPrimaryValue = v);
                },
              ),
              const SizedBox(height: 30),

              // ===== Down Payment =====
              LabeledValueBox(
                label: "Down Payment",
                icon: Image.asset("assets/dollar.png", width: 25, height: 25),
                value: "18,000",
              ),
              ValueSliderSection(
                value: _currentSliderPrimaryValue,
                onChanged: (v) {
                  setState(() => _currentSliderPrimaryValue = v);
                },
              ),
              const SizedBox(height: 30),

              // ===== Interest Rate =====
              LabeledValueBox(
                label: "Interest Rate",
                icon: Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xff8d7959),
                    border: Border.all(color: const Color(0xffddbd8a), width: 1),
                  ),
                  child: const Center(
                    child: Text("%", style: TextStyle(color: Colors.white)),
                  ),
                ),
                value: "7.5",
              ),
              const SizedBox(height: 20),

              // ===== Loan Term =====
              LoanTermSelector(
                terms: const [30, 20, 15, 10],
                selectedTerm: _selectedTerm,
                onSelected: (term) {
                  setState(() => _selectedTerm = term);
                },
              ),
              const SizedBox(height: 20),

              // ===== Start Date & Button =====
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Start Date",
                  style: TextStyle(
                    color: Color(0xFF8d7959),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8d7959),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text('Calculate'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//
// ────────────────────────────────────────────────
// ────────────── REUSABLE WIDGETS ───────────────
// ────────────────────────────────────────────────
//

// ===== Widget 1: LabeledValueBox =====
class LabeledValueBox extends StatelessWidget {
  final String label;
  final Widget icon;
  final String value;

  const LabeledValueBox({
    super.key,
    required this.label,
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF8d7959),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          Container(
            height: 50,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFddbd8a),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: icon,
                ),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color.fromARGB(255, 87, 75, 55),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Widget 2: ValueSliderSection =====
class ValueSliderSection extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;
  final String minLabel;
  final String maxLabel;

  const ValueSliderSection({
    super.key,
    required this.value,
    required this.onChanged,
    this.minLabel = "\$0",
    this.maxLabel = "\$999,999",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(value: value, onChanged: onChanged),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                minLabel,
                style: const TextStyle(
                  color: Color(0xFF8d7959),
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                maxLabel,
                style: const TextStyle(
                  color: Color(0xFF8d7959),
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ===== Widget 3: LoanTermSelector =====
class LoanTermSelector extends StatelessWidget {
  final List<int> terms;
  final int selectedTerm;
  final ValueChanged<int> onSelected;

  const LoanTermSelector({
    super.key,
    required this.terms,
    required this.selectedTerm,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Loan Term",
                style: TextStyle(
                  color: Color(0xFF8d7959),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Years",
                style: TextStyle(
                  color: Color(0xFF8d7959),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: terms.map((term) {
              final bool isSelected = term == selectedTerm;
              return GestureDetector(
                onTap: () => onSelected(term),
                child: Container(
                  width: 45,
                  height: 30,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF8d7959)
                        : const Color(0xFFddbd8a),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Center(
                    child: Text(
                      term.toString(),
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF8d7959),
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}