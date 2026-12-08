import 'package:flutter/material.dart';
import '../../../../application/app_colors.dart';
import 'legal_section.dart';

class LegalDocumentView extends StatelessWidget {
  final String title;
  final List<LegalSection> sections;

  const LegalDocumentView({
    super.key,
    required this.title,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: SafeArea(
        child: SelectionArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            children: [
              Text(
                "Last updated: December 8, 2026",
                style: textTheme.bodySmall?.copyWith(color: AppColors.themeColor),

              ),
              const SizedBox(height: 24),
              ...sections,
              const Divider(height: 20),
              Text(
                "Contact Us",
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "MD. Hasibol Hoda Inu\n"
                "Email: hasinulhuda@gmail.com\n"
                "Phone: +8801778778385\n"
                "Bangladesh",
                style: textTheme.bodyMedium?.copyWith(height: 1.6, color: AppColors.themeColor),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}