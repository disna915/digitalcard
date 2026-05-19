import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/color.dart';
import '../../../widgets/button_widget.dart';
import '../controller/template_controller.dart';

class TemplateScreen extends StatefulWidget {
  const TemplateScreen({super.key});

  @override
  State<TemplateScreen> createState() => _TemplateScreenState();
}

class _TemplateScreenState extends State<TemplateScreen> {
  final TemplateController templateController =
  Get.put(TemplateController());

  /// 🎨 COLOR PALETTES (MATCHED TO REFERENCE)
  final List<List<String>> bgGradients = [
    ["#667eea", "#764ba2"], // reference
    ["#5f72bd", "#9b23ea"],
    ["#4facfe", "#00f2fe"],
    ["#6a11cb", "#2575fc"],
    ["#8360c3", "#2ebf91"],
  ];

  final List<String> cardColors = [
    "#1E1E2C",
    "#2C2F4A",
    "#324A59",
    "#37474F",
    "#263238",
  ];

  final List<String> textColors = [
    "#FFFFFF",
    "#EDE7F6",
    "#E3F2FD",
    "#F5F5F5",
    "#FFF3E0",
  ];

  final List<String> fonts = [
    "Arial",
    "Roboto",
    "Poppins",
    "Montserrat",
    "Georgia",
    "Times New Roman",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      /// 🌈 GRADIENT APP BAR
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF667eea),
                Color(0xFF764ba2),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            title: const Text(
              "Customize Card",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
          ),
        ),
      ),

      body: Column(
        children: [
          /// ================= CARD PREVIEW =================
          Container(
            height: 260,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _hexToColor(templateController.bgColor),
                  _hexToColor(templateController.bgColor)
                      .withOpacity(0.85),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(child: _cardPreview()),
          ),

          /// ================= CONTROLS =================
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionTitle("Background Gradient"),
                    gradientRow(bgGradients,
                        templateController.bgColor, (c) {
                          templateController.bgColor = c;
                          setState(() {});
                        }),

                    const SizedBox(height: 22),

                    sectionTitle("Card Color"),
                    colorRow(cardColors,
                        templateController.cardColor, (c) {
                          templateController.cardColor = c;
                          setState(() {});
                        }),

                    const SizedBox(height: 22),

                    sectionTitle("Text Color"),
                    colorRow(textColors,
                        templateController.textColor, (c) {
                          templateController.textColor = c;
                          setState(() {});
                        }),

                    const SizedBox(height: 26),

                    sectionTitle("Font Family"),
                    DropdownButtonFormField<String>(
                      value: fonts.contains(
                          templateController.fontFamily)
                          ? templateController.fontFamily
                          : fonts.first,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFFF5F7FA),
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items: fonts
                          .map(
                            (font) => DropdownMenuItem(
                          value: font,
                          child: Text(font),
                        ),
                      )
                          .toList(),
                      onChanged: (value) {
                        templateController.fontFamily = value!;
                        setState(() {});
                      },
                    ),

                    const SizedBox(height: 28),

                    sliderSection(
                      title: "Border Radius",
                      value: templateController.borderRadius,
                      min: 0,
                      max: 40,
                      onChanged: (v) {
                        templateController.borderRadius = v;
                        setState(() {});
                      },
                    ),

                    sliderSection(
                      title: "Name Font Size",
                      value: templateController.nameSize,
                      min: 16,
                      max: 40,
                      onChanged: (v) {
                        templateController.nameSize = v;
                        setState(() {});
                      },
                    ),

                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      /// ================= BUTTON =================
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        child: RoundedButton(
          title: "Add Template",
          onTap: () {
            templateController.addTemplates();
          },
        ),
      ),
    );
  }

  /// ================= CARD UI =================
  Widget _cardPreview() {
    return ClipRRect(
      borderRadius:
      BorderRadius.circular(templateController.borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          width: 320,
          height: 180,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _hexToColor(templateController.cardColor)
                .withOpacity(0.92),
            borderRadius:
            BorderRadius.circular(templateController.borderRadius),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 14,
                offset: Offset(0, 6),
              )
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage:
                NetworkImage(templateController.profileImage),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      templateController.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize:
                        templateController.nameSize,
                        fontWeight: FontWeight.bold,
                        color: _hexToColor(
                            templateController.textColor),
                        fontFamily:
                        templateController.fontFamily,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      templateController.designation,
                      style: TextStyle(
                        fontSize: 14,
                        color: _hexToColor(
                            templateController.textColor),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      templateController.phone,
                      style: TextStyle(
                        fontSize: 12,
                        color: _hexToColor(
                            templateController.textColor),
                      ),
                    ),
                    Text(
                      templateController.email,
                      style: TextStyle(
                        fontSize: 12,
                        color: _hexToColor(
                            templateController.textColor),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= HELPERS =================

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget colorRow(
      List<String> colors,
      String selected,
      Function(String) onSelect,
      ) {

    return Wrap(
      spacing: 14,
      children: colors.map((c) {
        final isSelected = c == selected;
        return GestureDetector(
          onTap: () => onSelect(c),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF667eea)
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: _hexToColor(c),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget gradientRow(
      List<List<String>> gradients,
      String selected,
      Function(String) onSelect,
      ) {
    return Wrap(
      spacing: 14,
      children: gradients.map((g) {
        final isSelected = g.first == selected;
        return GestureDetector(
          onTap: () => onSelect(g.first),
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: g.map(_hexToColor).toList(),
              ),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF667eea)
                    : Colors.transparent,
                width: 2,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget sliderSection({
    required String title,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          "$title (${value.toInt()})",
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          activeColor: const Color(0xFF667eea),
          inactiveColor:
          const Color(0xFF667eea).withOpacity(0.25),
          onChanged: onChanged,
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Color _hexToColor(String hex) {
    return Color(int.parse("0xFF${hex.substring(1)}"));
  }
}
