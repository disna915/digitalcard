import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../features/employee/model/organisation_tree_response_model.dart';

class OrgProfileCard extends StatelessWidget {
  final OrgUser user;
  final bool highlight;

  const OrgProfileCard({
    super.key,
    required this.user,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 190,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: highlight
            ? const LinearGradient(
          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
        )
            : null,
        color: highlight ? null : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            backgroundImage: user.profilePhotoUrl?.isNotEmpty == true
                ? NetworkImage(user.profilePhotoUrl!)
                : null,
            child: user.profilePhotoUrl?.isEmpty != false
                ? Text(
              user.fullName[0],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF667eea),
              ),
            )
                : null,
          ),
          const SizedBox(height: 10),
          Text(
            user.fullName,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: highlight ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            user.designation,
            style: TextStyle(
              fontSize: 12,
              color: highlight ? Colors.white70 : Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            user.email,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: highlight ? Colors.white70 : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
