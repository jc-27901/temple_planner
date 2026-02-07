import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/temple_model.dart';
import 'darshan_planner_screen.dart';

class TempleDetailScreen extends StatelessWidget {
  final Temple temple;

  const TempleDetailScreen({super.key, required this.temple});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(temple.name, style: const TextStyle(shadows: [Shadow(color: Colors.black, blurRadius: 4)])),
              background: Hero(
                tag: temple.id,
                child: CachedNetworkImage(
                  imageUrl: temple.images.isNotEmpty ? temple.images.first : '',
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(color: Colors.grey),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle("Location"),
                    Text(temple.location, style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 16),
                    
                    _buildSectionTitle("Description"),
                    Text(temple.description, style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 16),
                    
                    _buildSectionTitle("Timings"),
                    Text(temple.openTime, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                     const SizedBox(height: 16),
                     
                     _buildSectionTitle("Best Days"),
                     Wrap(
                       spacing: 8,
                       children: temple.bestDays.map((day) => Chip(label: Text(day))).toList(),
                     ),
                     const SizedBox(height: 16),
                     
                     _buildSectionTitle("Senior Citizen Support"),
                     if (temple.seniorSupport.wheelchair) const Row(children: [Icon(Icons.wheelchair_pickup), SizedBox(width: 8), Text("Wheelchair Available")]),
                     if (temple.seniorSupport.priorityDarshan) const Row(children: [Icon(Icons.accessibility_new), SizedBox(width: 8), Text("Priority Darshan")]),
                     const SizedBox(height: 16),
                     
                     // Ad Placeholder
                     Container(
                       height: 80,
                       color: Colors.grey.shade200,
                       alignment: Alignment.center,
                       child: const Text("Ad Placeholder"),
                     ),
                     const SizedBox(height: 20),
                     
                     SizedBox(
                       width: double.infinity,
                       child: ElevatedButton.icon(
                         onPressed: () {
                           Navigator.push(
                             context,
                             MaterialPageRoute(builder: (_) => DarshanPlannerScreen(temple: temple)),
                           );
                         },
                         icon: const Icon(Icons.calendar_month),
                         label: const Text("Plan My Visit"),
                         style: ElevatedButton.styleFrom(
                           padding: const EdgeInsets.symmetric(vertical: 16),
                           textStyle: const TextStyle(fontSize: 18),
                         ),
                       ),
                     ).animate().fadeIn().scale(),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepOrange),
      ),
    );
  }
}
