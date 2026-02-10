import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/app_colors.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _selectedFilter = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Filter Chips
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    isSelected: _selectedFilter == 'all',
                    onTap: () => setState(() => _selectedFilter = 'all'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Savings',
                    isSelected: _selectedFilter == 'savings',
                    onTap: () => setState(() => _selectedFilter = 'savings'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Loans',
                    isSelected: _selectedFilter == 'loans',
                    onTap: () => setState(() => _selectedFilter = 'loans'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Shares',
                    isSelected: _selectedFilter == 'shares',
                    onTap: () => setState(() => _selectedFilter = 'shares'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Repayments',
                    isSelected: _selectedFilter == 'repayments',
                    onTap: () => setState(() => _selectedFilter = 'repayments'),
                  ),
                ],
              ),
            ),
          ),

          // Transactions List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildDateHeader('Today'),
                _TransactionTile(
                  title: 'Monthly Savings',
                  subtitle: 'Regular Savings',
                  date: DateTime.now(),
                  amount: '₦10,000',
                  type: 'savings',
                  status: 'completed',
                ),
                _TransactionTile(
                  title: 'Share Purchase',
                  subtitle: '10 units @ ₦1,000',
                  date: DateTime.now(),
                  amount: '₦10,000',
                  type: 'shares',
                  status: 'completed',
                ),

                const SizedBox(height: 16),
                _buildDateHeader('Yesterday'),
                _TransactionTile(
                  title: 'Loan Repayment',
                  subtitle: 'February 2026 Payment',
                  date: DateTime.now().subtract(const Duration(days: 1)),
                  amount: '₦10,000',
                  type: 'repayment',
                  status: 'completed',
                ),

                const SizedBox(height: 16),
                _buildDateHeader('Last Week'),
                _TransactionTile(
                  title: 'Special Savings',
                  subtitle: 'Target Savings',
                  date: DateTime.now().subtract(const Duration(days: 5)),
                  amount: '₦5,000',
                  type: 'savings',
                  status: 'completed',
                ),
                _TransactionTile(
                  title: 'Dividend Payment',
                  subtitle: 'Annual Dividend',
                  date: DateTime.now().subtract(const Duration(days: 7)),
                  amount: '₦8,000',
                  type: 'dividend',
                  status: 'completed',
                ),

                const SizedBox(height: 16),
                _buildDateHeader('January 2026'),
                _TransactionTile(
                  title: 'Loan Disbursement',
                  subtitle: 'Personal Loan',
                  date: DateTime(2026, 1, 15),
                  amount: '₦100,000',
                  type: 'loan',
                  status: 'completed',
                ),
                _TransactionTile(
                  title: 'Monthly Savings',
                  subtitle: 'Regular Savings',
                  date: DateTime(2026, 1, 10),
                  amount: '₦10,000',
                  type: 'savings',
                  status: 'completed',
                ),
                _TransactionTile(
                  title: 'Share Purchase',
                  subtitle: '20 units @ ₦1,000',
                  date: DateTime(2026, 1, 5),
                  amount: '₦20,000',
                  type: 'shares',
                  status: 'completed',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateHeader(String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        date,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final DateTime date;
  final String amount;
  final String type;
  final String status;

  const _TransactionTile({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.amount,
    required this.type,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;

    switch (type) {
      case 'savings':
        icon = Icons.savings;
        color = AppColors.success;
        break;
      case 'loan':
        icon = Icons.account_balance_wallet;
        color = AppColors.error;
        break;
      case 'repayment':
        icon = Icons.payment;
        color = AppColors.info;
        break;
      case 'shares':
        icon = Icons.pie_chart;
        color = AppColors.info;
        break;
      case 'dividend':
        icon = Icons.trending_up;
        color = AppColors.success;
        break;
      default:
        icon = Icons.swap_horiz;
        color = AppColors.textSecondary;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd, yyyy • hh:mm a').format(date),
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: type == 'loan' || type == 'shares' || type == 'savings'
                      ? color
                      : AppColors.success,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status == 'completed' ? 'Completed' : 'Pending',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: status == 'completed' ? AppColors.success : AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
