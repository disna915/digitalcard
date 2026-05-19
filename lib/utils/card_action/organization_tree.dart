import 'package:flutter/material.dart';
import '../../features/employee/model/organisation_tree_response_model.dart';
import 'connector_widgets.dart';
import 'organization_card.dart';

class OrganizationTreeView extends StatelessWidget {
  final List<OrgTreeNode> roots;

  const OrganizationTreeView({super.key, required this.roots});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: roots.map((root) => _buildNode(root)).toList(),
      ),
    );
  }

  Widget _buildNode(OrgTreeNode node) {
    return Column(
      children: [
        /// 👤 PROFILE CARD
        OrgProfileCard(
          user: node.user,
          highlight: node.directReports.isNotEmpty,
        ),

        if (node.directReports.isNotEmpty) ...[
          const SizedBox(height: 12),

          /// 🔹 Vertical line down from parent
          const VerticalConnector(height: 24),

          const SizedBox(height: 8),

          /// 🔹 Horizontal connector joining children
          LayoutBuilder(
            builder: (context, constraints) {
              return HorizontalConnector(
                width: node.directReports.length == 1
                    ? 0
                    : (node.directReports.length * 220).toDouble(),
              );
            },
          ),

          const SizedBox(height: 8),

          /// 👶 CHILDREN
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: node.directReports.map((child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    children: [
                      const VerticalConnector(height: 20),
                      _buildNode(child),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],

        const SizedBox(height: 24),
      ],
    );
  }
}
