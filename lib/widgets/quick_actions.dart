import 'package:flutter/material.dart';
import 'package:patunganapp/screens/add_expense_screen.dart';
import 'package:patunganapp/screens/add_group_screen.dart';
import 'package:patunganapp/screens/settle_up_screen.dart';
import 'package:patunganapp/screens/join_group_screen.dart';
import 'package:patunganapp/services/data_service.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final dataService = DataService();
    final groups = dataService.userGroups;
    final expenses = dataService.recentExpenses;
    final hasBalance = dataService.getUserBalance() != 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            if (groups.isNotEmpty && expenses.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Most Used',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Primary action (most relevant)
        SizedBox(
          width: double.infinity,
          child: _buildPrimaryAction(context, groups, expenses, hasBalance),
        ),
        
        const SizedBox(height: 16),
        
        // Secondary actions
        Row(
          children: _buildSecondaryActions(context, groups, expenses, hasBalance),
        ),
        
        // Quick tip
        if (groups.isNotEmpty && expenses.isEmpty) ...[
          const SizedBox(height: 16),
          _buildQuickTip(
            context,
            '💡 Pro Tip: Add your first expense to see real-time balance updates!',
          ),
        ] else if (groups.isEmpty) ...[
          const SizedBox(height: 16),
          _buildQuickTip(
            context,
            '🚀 Start by creating your first group or joining a friend\'s group!',
          ),
        ],
      ],
    );
  }

  Widget _buildPrimaryAction(BuildContext context, List<dynamic> groups, List<dynamic> expenses, bool hasBalance) {
    if (groups.isEmpty) {
      return _buildActionCard(
        context,
        title: 'Create Your First Group',
        subtitle: 'Start splitting expenses with friends',
        icon: Icons.group_add_rounded,
        color: Theme.of(context).colorScheme.primary,
        isPrimary: true,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddGroupScreen()),
        ),
      );
    } else if (expenses.isEmpty) {
      return _buildActionCard(
        context,
        title: 'Add Your First Expense',
        subtitle: 'Split a bill with your group',
        icon: Icons.receipt_long_rounded,
        color: Theme.of(context).colorScheme.primary,
        isPrimary: true,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
        ),
      );
    } else {
      return _buildActionCard(
        context,
        title: 'Add Expense',
        subtitle: 'Most used action',
        icon: Icons.add_circle_outline_rounded,
        color: Theme.of(context).colorScheme.primary,
        isPrimary: true,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
        ),
      );
    }
  }

  List<Widget> _buildSecondaryActions(BuildContext context, List<dynamic> groups, List<dynamic> expenses, bool hasBalance) {
    List<Widget> actions = [];

    if (groups.isNotEmpty) {
      actions.add(
        Expanded(
          child: _buildActionCard(
            context,
            title: 'Join Group',
            subtitle: 'Got a code?',
            icon: Icons.group_rounded,
            color: Colors.orange,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const JoinGroupScreen()),
            ),
          ),
        ),
      );
      
      if (actions.isNotEmpty) actions.add(const SizedBox(width: 12));
      
      actions.add(
        Expanded(
          child: _buildActionCard(
            context,
            title: hasBalance ? 'Settle Up' : 'New Group',
            subtitle: hasBalance ? 'Pay back friends' : 'Another group',
            icon: hasBalance ? Icons.handshake_rounded : Icons.group_add_rounded,
            color: hasBalance ? Theme.of(context).colorScheme.tertiary : Theme.of(context).colorScheme.secondary,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => hasBalance ? const SettleUpScreen() : const AddGroupScreen(),
              ),
            ),
          ),
        ),
      );
    } else {
      actions.add(
        Expanded(
          child: _buildActionCard(
            context,
            title: 'Join Group',
            subtitle: 'Have a code?',
            icon: Icons.group_rounded,
            color: Colors.orange,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const JoinGroupScreen()),
            ),
          ),
        ),
      );
    }

    return actions;
  }

  Widget _buildQuickTip(BuildContext context, String tip) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.lightbulb_outline_rounded,
            color: Theme.of(context).colorScheme.secondary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              tip,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool isPrimary = false,
  }) {
    return Card(
      elevation: isPrimary ? 4 : 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: isPrimary ? BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                color.withValues(alpha: 0.1),
                color.withValues(alpha: 0.05),
              ],
            ),
          ) : null,
          child: Padding(
            padding: EdgeInsets.all(isPrimary ? 20 : 16),
            child: isPrimary
                ? Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              subtitle,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: color,
                        size: 16,
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}