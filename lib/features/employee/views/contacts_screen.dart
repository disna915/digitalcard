import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../controller/employee_controller.dart';

class ContactsScreen extends StatefulWidget {
  ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final EmployeeController controller = Get.put(EmployeeController());
  @override
  void initState() {
 controller.getContacts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      /// APP BAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: const Text(
          "Contacts",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      /// BACKGROUND
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF667eea),
              Color(0xFF764ba2),
            ],
          ),
        ),
        child: SafeArea(
          child: GetBuilder<EmployeeController>(
            builder: (controller) {
              if (controller.contactsResponseModel == null) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              }

              if (controller.contactsResponseModel!.isEmpty) {
                return const Center(
                  child: Text(
                    "No contacts available",
                    style: TextStyle(color: Colors.white70),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
                itemCount: controller.contactsResponseModel!.length,
                itemBuilder: (context, index) {
                  final contact = controller.contactsResponseModel![index];
                  return _GlassContactCard(
                    name: contact.fullName,
                    role: contact.designation,
                    email: contact.email,
                    phone: contact.phone,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

/// 🧊 GLASS CONTACT CARD
class _GlassContactCard extends StatelessWidget {
  final String? name;
  final String? role;
  final String? email;
  final String? phone;

  const _GlassContactCard({
    this.name,
    this.role,
    this.email,
    this.phone,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: Colors.white.withOpacity(0.35),
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// NAME
                Text(
                  name ?? "-",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                if (role != null && role!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    role!,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.75),
                      fontSize: 13,
                    ),
                  ),
                ],

                const SizedBox(height: 14),

                /// EMAIL (CLICKABLE)
                if (email != null && email!.isNotEmpty)
                  _ActionRow(
                    icon: Icons.email_outlined,
                    value: email!,
                    onTap: () => _launchEmail(email!),
                  ),

                /// PHONE (CLICKABLE)
                if (phone != null && phone!.isNotEmpty)
                  _ActionRow(
                    icon: Icons.phone_outlined,
                    value: phone!,
                    onTap: () => _launchPhone(phone!),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔘 ICON + TEXT (CLICKABLE)
class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String value;
  final VoidCallback onTap;

  const _ActionRow({
    required this.icon,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: Colors.white),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 📞 PHONE LAUNCH
Future<void> _launchPhone(String phone) async {
  final Uri uri = Uri.parse("tel:$phone");
  if (!await launchUrl(uri)) {
    Get.snackbar("Error", "Could not open phone app",
        colorText: Colors.white);
  }
}

/// 📧 EMAIL LAUNCH
Future<void> _launchEmail(String email) async {
  final Uri uri = Uri.parse("mailto:$email");
  if (!await launchUrl(uri)) {
    Get.snackbar("Error", "Could not open email app",
        colorText: Colors.white);
  }
}
