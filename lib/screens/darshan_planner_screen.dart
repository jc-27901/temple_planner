import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/temple_model.dart';
import '../providers/planner_provider.dart';
import '../providers/settings_provider.dart';

class DarshanPlannerScreen extends StatefulWidget {
  final Temple temple;

  const DarshanPlannerScreen({super.key, required this.temple});

  @override
  State<DarshanPlannerScreen> createState() => _DarshanPlannerScreenState();
}

class _DarshanPlannerScreenState extends State<DarshanPlannerScreen> {
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _generatedPlan;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Plan Visit"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Consumer2<PlannerProvider, SettingsProvider>(
          builder: (context, plannerProvider, settingsProvider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text("Planning for: ${widget.temple.name}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                
                // Date Picker
                ListTile(
                  title: Text(_selectedDate == null ? "Select Date" : DateFormat('yMMMd').format(_selectedDate!)),
                  trailing: const Icon(Icons.calendar_today),
                  tileColor: Colors.grey.shade100,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  onTap: _pickDate,
                ),
                const SizedBox(height: 10),
                
                // Time Picker
                ListTile(
                  title: Text(_selectedTime == null ? "Select Time" : _selectedTime!.format(context)),
                  trailing: const Icon(Icons.access_time),
                  tileColor: Colors.grey.shade100,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  onTap: _pickTime,
                ),
                const SizedBox(height: 20),
                
                ElevatedButton(
                  onPressed: (_selectedDate != null && _selectedTime != null)
                      ? () => _generatePlan(plannerProvider, settingsProvider)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text("Generate Plan"),
                ),
                
                if (_generatedPlan != null) ...[
                  const SizedBox(height: 24),
                  const Divider(),
                  const Text("Your Plan:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Text(_generatedPlan!, style: const TextStyle(fontSize: 16)),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: _shareOnWhatsApp,
                    icon: const Icon(Icons.share),
                    label: const Text("Share on WhatsApp"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _generatePlan(PlannerProvider planner, SettingsProvider settings) {
    if (_selectedDate == null || _selectedTime == null) return;
    
    final plan = planner.generatePlan(
      widget.temple,
      _selectedDate!,
      _selectedTime!,
      settings.isSeniorMode,
    );
    
    setState(() {
      _generatedPlan = plan;
    });
  }

  Future<void> _shareOnWhatsApp() async {
    if (_generatedPlan == null) return;
    
    final String text = Uri.encodeComponent("Creating a plan for ${widget.temple.name}:\n\n$_generatedPlan");
    final Uri url = Uri.parse("https://wa.me/?text=$text");
    
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not launch WhatsApp")),
      );
    }
  }
}
