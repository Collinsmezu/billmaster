import 'package:flutter/material.dart';

class MoreServicesScreen extends StatelessWidget {
  const MoreServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    final List<Map<String, dynamic>> services = [
      {"icon": Icons.phone_android, "label": "Airtime"},
      {"icon": Icons.bar_chart, "label": "Data"},
      {"icon": Icons.lightbulb_outline, "label": "Electricity"},
      {"icon": Icons.flight, "label": "Flight"},
      {"icon": Icons.wifi, "label": "Internet"},
      {"icon": Icons.sim_card, "label": "E-Sim"},
      {"icon": Icons.card_giftcard, "label": "Gift Card"},
      {"icon": Icons.directions_bus, "label": "Transport"},
      {"icon": Icons.subscriptions, "label": "Cable TV"},
      {"icon": Icons.security, "label": "Insurance"},
      {"icon": Icons.school, "label": "Education"},
      {"icon": Icons.water_drop, "label": "Water"},
      {"icon": Icons.more_horiz, "label": "Others"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("More Services"),
        centerTitle: true,
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: services.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final service = services[index];
            return Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  // TODO: handle navigation for each service
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(service["icon"], size: 28, color: colorScheme.primary),
                    const SizedBox(height: 8),
                    Text(
                      service["label"],
                      style: textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
