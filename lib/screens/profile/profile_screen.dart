import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/styles/app_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        children: [
          Text("Profile", style: AppStyles.headLineStyle1.copyWith(fontSize: 35)),
          const SizedBox(height: 20),
          Flex(
            direction: Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 40),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "John Doe",
                    style: AppStyles.headLineStyle1.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 4),
                  const Text("john.doe@email.com"),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
          const _ProfileOption(
            icon: Icons.confirmation_number_outlined,
            title: "My Tickets",
          ),
          const _ProfileOption(
            icon: Icons.history,
            title: "Booking History",
          ),
          const _ProfileOption(
            icon: Icons.credit_card,
            title: "Payment Methods",
          ),
          const _ProfileOption(
            icon: Icons.notifications_outlined,
            title: "Notifications",
          ),
          const _ProfileOption(
            icon: Icons.settings_outlined,
            title: "Settings",
          ),
          const _ProfileOption(
            icon: Icons.help_outline,
            title: "Help & Support",
          ),
          const SizedBox(height: 10),
          const _ProfileOption(
            icon: Icons.logout,
            title: "Log Out",
            color: Color(0xFFF37B67),
          ),
        ],
      ),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? color;

  const _ProfileOption({
    required this.icon,
    required this.title,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final optionColor = color ?? AppStyles.profileTextColor;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: optionColor),
        title: Text(title, style: TextStyle(color: optionColor, fontSize: 16)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          // TODO: navigate to the relevant screen
        },
      ),
    );
  }
}