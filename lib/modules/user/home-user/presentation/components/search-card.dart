import 'package:flutter/material.dart';

import '../../data/models/search-user-model.dart';

class HallResultCard extends StatelessWidget {
  final Hall hall;

  const HallResultCard({Key? key, required this.hall}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة الصالة
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: hall.hallImage.isNotEmpty
                  ? Image.network(
                hall.hallImage,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    Container(
                      width: 120,
                      height: 120,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.image_not_supported, size: 40),
                    ),
              )
                  : Container(
                width: 120,
                height: 120,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image, size: 40),
              ),
            ),
            const SizedBox(width: 16),
            // المعلومات النصية
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hall.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A237E), // أزرق كحلي
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _infoChip(Icons.people, 'Capacity: ${hall.capacity}'),
                      _infoChip(Icons.location_on, hall.location),
                      _infoChip(Icons.call, hall.contact),
                      _infoChip(Icons.category, hall.type),
                      _infoChip(Icons.star, 'Rate: ${hall.rate ?? "N/A"}'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // الفعاليات
                  Text(
                    'Events: ${hall.events.join(", ")}',
                    style: const TextStyle(color: Colors.black87),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Chip(
      avatar: Icon(icon, size: 16, color: Colors.white),
      label: Text(text,
          style: const TextStyle(color: Colors.white, fontSize: 12)),
      backgroundColor: const Color(0xFF3949AB), // أزرق مائل إلى البنفسجي
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}
