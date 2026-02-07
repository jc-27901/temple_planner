import 'package:flutter/material.dart';
import '../models/temple_model.dart';
import 'package:intl/intl.dart';

class PlannerProvider with ChangeNotifier {
  
  String generatePlan(Temple temple, DateTime visitDate, TimeOfDay visitTime, bool isSeniorMode) {
    final String dayName = DateFormat('EEEE').format(visitDate);
    final bool isBestDay = temple.bestDays.contains(dayName);
    
    String crowdLevel = "Unknown";
    final int hour = visitTime.hour;
    
    if (hour < 12) {
      crowdLevel = temple.crowdPattern.morning;
    } else if (hour < 17) {
      crowdLevel = temple.crowdPattern.afternoon;
    } else {
      crowdLevel = temple.crowdPattern.evening;
    }

    final StringBuffer buffer = StringBuffer();
    buffer.writeln("Darshan Plan for ${temple.name}");
    buffer.writeln("Date: ${DateFormat('yMMMd').format(visitDate)} ($dayName)");
    buffer.writeln("Time: ${formatTime(visitTime)}");
    
    buffer.writeln("\n📊 Crowd Forecast: $crowdLevel");
    
    if (isBestDay) {
      buffer.writeln("✅ Good News: $dayName is listed as one of the best days to visit!");
    } else {
      buffer.writeln("ℹ️ Note: $dayName might be crowded. Consider visiting on ${temple.bestDays.join(', ')}.");
    }

    if (isSeniorMode) {
       buffer.writeln("\n👴 Senior Citizen Support:");
       if (temple.seniorSupport.wheelchair) buffer.writeln("- Wheelchair available");
       if (temple.seniorSupport.priorityDarshan) buffer.writeln("- Priority Darshan available");
       if (!temple.seniorSupport.wheelchair && !temple.seniorSupport.priorityDarshan) buffer.writeln("- No specific senior facilities listed.");
    }

    buffer.writeln("\n📝 Rules:");
    if (!temple.rules.mobileAllowed) buffer.writeln("- No Mobiles Allowed");
    if (!temple.rules.cameraAllowed) buffer.writeln("- No Cameras Allowed");
    buffer.writeln("- Dress Code: ${temple.rules.dressCode}");

    return buffer.toString();
  }
  
  // Hack to format time without context
  String formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    final format = DateFormat.jm(); // 6:00 AM
    return format.format(dt);
  }
}


