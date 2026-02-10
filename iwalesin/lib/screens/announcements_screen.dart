import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/app_colors.dart';

class AnnouncementsScreen extends StatelessWidget {
  const AnnouncementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Announcements'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _AnnouncementCard(
            title: 'Annual General Meeting',
            content: 'Dear members, our Annual General Meeting (AGM) will be held on March 15, 2026, at 10:00 AM. All members are expected to attend. Agenda includes financial reports, election of new executives, and discussion of new policies.',
            date: DateTime(2026, 2, 8),
            isImportant: true,
          ),
          _AnnouncementCard(
            title: 'New Loan Interest Rate',
            content: 'Effective from March 1, 2026, the interest rate on all new loans will be adjusted to 8% per annum. Existing loans will maintain their current rates.',
            date: DateTime(2026, 2, 5),
            isImportant: true,
          ),
          _AnnouncementCard(
            title: 'Dividend Payment Update',
            content: 'Dividend payments for the year 2025 have been processed and credited to all eligible members. Check your transaction history for details.',
            date: DateTime(2026, 1, 30),
            isImportant: false,
          ),
          _AnnouncementCard(
            title: 'Office Closure Notice',
            content: 'Our office will be closed on February 14, 2026, for a public holiday. Normal operations will resume on February 15, 2026.',
            date: DateTime(2026, 1, 25),
            isImportant: false,
          ),
          _AnnouncementCard(
            title: 'New Savings Product',
            content: 'We are excited to introduce our new Target Savings product with competitive interest rates. Visit our office or contact us for more information.',
            date: DateTime(2026, 1, 20),
            isImportant: false,
          ),
          _AnnouncementCard(
            title: 'Share Price Update',
            content: 'The price per share remains at ₦1,000. Members are encouraged to increase their shareholding to maximize dividend earnings.',
            date: DateTime(2026, 1, 15),
            isImportant: false,
          ),
          _AnnouncementCard(
            title: 'End of Year Report',
            content: 'We are pleased to announce that our cooperative recorded a 25% growth in 2025. Thank you all for your continued support and participation.',
            date: DateTime(2026, 1, 5),
            isImportant: false,
          ),
        ],
      ),
    );
  }
}

class _AnnouncementCard extends StatelessWidget {
  final String title;
  final String content;
  final DateTime date;
  final bool isImportant;

  const _AnnouncementCard({
    required this.title,
    required this.content,
    required this.date,
    required this.isImportant,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isImportant 
            ? Border.all(color: AppColors.error, width: 2)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isImportant 
                  ? AppColors.error.withOpacity(0.1)
                  : AppColors.primary.withOpacity(0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                if (isImportant) ...[
                  const Icon(
                    Icons.priority_high,
                    color: AppColors.error,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isImportant ? AppColors.error : AppColors.textPrimary,
                    ),
                  ),
                ),
                if (isImportant)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'IMPORTANT',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  content,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      DateFormat('MMMM dd, yyyy').format(date),
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
