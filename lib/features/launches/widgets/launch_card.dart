import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LaunchCard extends StatelessWidget {
  final String dateTime;
  final String missionName;
  final String siteName;

  const LaunchCard({
    super.key,
    required this.dateTime,
    required this.missionName,
    required this.siteName,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime parsedDate = DateTime.parse(dateTime);

    final String formattedDate = DateFormat('dd/MM/yyyy').format(parsedDate);
    final String formattedTime = DateFormat('h:mm a').format(parsedDate);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color.fromRGBO(28, 28, 28, 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                formattedDate,
                style: const TextStyle(
                  color: Color.fromRGBO(186, 252, 84, 1),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                formattedTime,
                style: const TextStyle(
                  color: Color.fromRGBO(197, 197, 197, 1),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(width: 21),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  missionName,
                  style: const TextStyle(
                    color: Color.fromRGBO(255, 255, 255, 1),
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  siteName,
                  style: const TextStyle(
                    color: Color.fromRGBO(165, 165, 165, 1),
                    fontSize: 16,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
