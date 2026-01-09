import 'package:flutter/material.dart';
import '../core/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 32),
              const CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  'https://media.licdn.com/dms/image/v2/D4D03AQFnIkPvThDtVg/profile-displayphoto-scale_200_200/B4DZuHsyJfIAAc-/0/1767508275683?e=1769644800&v=beta&t=aity7yxHtLmLxRQHoimTQGunC07b5miU7d-wf6XFtrA',
                ), // Mock image
              ),
              const SizedBox(height: 16),
              const Text('Hossam Abdelnabi', style: AppTextStyles.heading),
              const Text(
                'hossamfayed1010@gmail.com',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 32),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.shopping_bag_outlined),
                title: const Text('My Orders'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: const Text('Shipping Addresses'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.credit_card_outlined),
                title: const Text('Payment Methods'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text(
                  'Log Out',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
