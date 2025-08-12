import 'package:flutter/material.dart';
import 'package:patunganapp/services/data_service.dart';

class SettleUpScreen extends StatefulWidget {
  const SettleUpScreen({super.key});

  @override
  State<SettleUpScreen> createState() => _SettleUpScreenState();
}

class _SettleUpScreenState extends State<SettleUpScreen> {
  final DataService _dataService = DataService();

  @override
  Widget build(BuildContext context) {
    final userGroups = _dataService.userGroups;
    final currentUserId = _dataService.currentUserId;

    // Calculate debts and credits
    final List<DebtInfo> debts = [];
    final List<CreditInfo> credits = [];

    for (final group in userGroups) {
      final balance = group.balances[currentUserId] ?? 0.0;
      
      if (balance < 0) {
        // User owes money
        for (final memberId in group.members) {
          if (memberId != currentUserId) {
            final memberBalance = group.balances[memberId] ?? 0.0;
            if (memberBalance > 0) {
              final user = _dataService.getUserById(memberId);
              if (user != null) {
                debts.add(DebtInfo(
                  user: user,
                  group: group,
                  amount: balance.abs().clamp(0, memberBalance),
                ));
              }
            }
          }
        }
      } else if (balance > 0) {
        // User is owed money
        for (final memberId in group.members) {
          if (memberId != currentUserId) {
            final memberBalance = group.balances[memberId] ?? 0.0;
            if (memberBalance < 0) {
              final user = _dataService.getUserById(memberId);
              if (user != null) {
                credits.add(CreditInfo(
                  user: user,
                  group: group,
                  amount: balance.clamp(0, memberBalance.abs()),
                ));
              }
            }
          }
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settle Up'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall Balance Card
            _buildOverallBalanceCard(context),
            
            if (debts.isNotEmpty) ...[
              const SizedBox(height: 32),
              Text(
                'You Owe',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 16),
              ...debts.map((debt) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildDebtCard(context, debt),
              )),
            ],

            if (credits.isNotEmpty) ...[
              const SizedBox(height: 32),
              Text(
                'You\'re Owed',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 16),
              ...credits.map((credit) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildCreditCard(context, credit),
              )),
            ],

            if (debts.isEmpty && credits.isEmpty)
              _buildAllSettledCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallBalanceCard(BuildContext context) {
    final balance = _dataService.getUserBalance();
    final isPositive = balance >= 0;

    return Card(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              isPositive 
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.tertiary,
              isPositive 
                  ? Theme.of(context).colorScheme.secondary.withValues(alpha: 0.7)
                  : Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              'Overall Balance',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  balance == 0 
                      ? 'All Settled! ✅'
                      : isPositive 
                          ? '+\$${balance.abs().toStringAsFixed(2)}'
                          : '-\$${balance.abs().toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (balance != 0) ...[
                  const SizedBox(width: 8),
                  Icon(
                    isPositive ? Icons.trending_up_rounded : Icons.trending_down_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ],
              ],
            ),
            if (balance != 0) ...[
              const SizedBox(height: 8),
              Text(
                isPositive ? 'You\'re owed money' : 'You owe money',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDebtCard(BuildContext context, DebtInfo debt) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(debt.user.avatarUrl),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    debt.user.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    debt.group.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${debt.amount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.tertiary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                TextButton(
                  onPressed: () => _settleDebt(context, debt),
                  child: const Text('Settle'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreditCard(BuildContext context, CreditInfo credit) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(credit.user.avatarUrl),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    credit.user.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    credit.group.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '\$${credit.amount.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                TextButton(
                  onPressed: () => _remindUser(context, credit),
                  child: const Text('Remind'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAllSettledCard(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle_rounded,
                size: 64,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'All Settled Up! 🎉',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'You don\'t owe anyone, and no one owes you. Perfect balance!',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _settleDebt(BuildContext context, DebtInfo debt) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settle Payment'),
        content: Text(
          'Mark payment of \$${debt.amount.toStringAsFixed(2)} to ${debt.user.name} as settled?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Payment to ${debt.user.name} marked as settled! ✅'),
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                ),
              );
            },
            child: const Text('Settle'),
          ),
        ],
      ),
    );
  }

  void _remindUser(BuildContext context, CreditInfo credit) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder sent to ${credit.user.name}! 📱'),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
    );
  }
}

class DebtInfo {
  final dynamic user;
  final dynamic group;
  final double amount;

  DebtInfo({required this.user, required this.group, required this.amount});
}

class CreditInfo {
  final dynamic user;
  final dynamic group;
  final double amount;

  CreditInfo({required this.user, required this.group, required this.amount});
}