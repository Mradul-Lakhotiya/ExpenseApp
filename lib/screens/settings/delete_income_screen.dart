import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:expense_app/services/transaction_service.dart';
import 'package:expense_app/models/transaction.dart';

/// Delete Income Screen
/// Dedicated screen for selecting and deleting income transactions
/// Supports multi-selection with confirmation
class DeleteIncomeScreen extends StatefulWidget {
  const DeleteIncomeScreen({super.key});

  @override
  State<DeleteIncomeScreen> createState() => _DeleteIncomeScreenState();
}

class _DeleteIncomeScreenState extends State<DeleteIncomeScreen> {
  final Set<String> _selectedIds = {};
  final List<Transaction> _incomes = [];
  final _transactionService = TransactionService();
  bool _selectAll = false;

  @override
  void initState() {
    super.initState();
    _loadIncomes();
  }

  void _loadIncomes() {
    setState(() {
      // Load all income transactions from the service
      _incomes.clear();
      _incomes.addAll(
        _transactionService.getAllTransactions()
            .where((txn) => !txn.isExpense)
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date)),
      );
    });
  }

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
      _selectAll = _selectedIds.length == _incomes.length;
    });
  }

  void _toggleSelectAll() {
    setState(() {
      _selectAll = !_selectAll;
      if (_selectAll) {
        _selectedIds.addAll(_incomes.map((e) => e.id));
      } else {
        _selectedIds.clear();
      }
    });
  }

  Future<void> _deleteSelected() async {
    if (_selectedIds.isEmpty) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: Text(
          'Are you sure you want to delete ${_selectedIds.length} income source(s)?\n\nRecurring income will stop generating new entries.\nThis action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      // Delete from transaction service
      for (final id in _selectedIds) {
        _transactionService.deleteTransaction(id);
      }
      
      setState(() {
        _incomes.removeWhere((e) => _selectedIds.contains(e.id));
        _selectedIds.clear();
        _selectAll = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Income deleted successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delete Income'),
        actions: [
          TextButton(
            onPressed: _toggleSelectAll,
            child: Text(_selectAll ? 'Deselect All' : 'Select All'),
          ),
        ],
      ),
      body: _incomes.isEmpty
          ? Center(
              child: Text(
                'No income to delete',
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
                ),
              ),
            )
          : ListView.builder(
              itemCount: _incomes.length,
              itemBuilder: (context, index) {
                final income = _incomes[index];
                final isSelected = _selectedIds.contains(income.id);

                return ListTile(
                  leading: Checkbox(
                    value: isSelected,
                    onChanged: (_) => _toggleSelection(income.id),
                  ),
                  title: Text(income.title),
                  subtitle: Text(DateFormat.yMMMd().format(income.date)),
                  trailing: Text(
                    '\$${income.amount.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => _toggleSelection(income.id),
                );
              },
            ),
      bottomNavigationBar: _selectedIds.isNotEmpty
          ? Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: ElevatedButton(
                  onPressed: _deleteSelected,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text('Delete Selected (${_selectedIds.length})'),
                ),
              ),
            )
          : null,
    );
  }
}
