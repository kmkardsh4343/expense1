import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'add_expense_screen.dart';

class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  // Initial dummy data - 3 expense items
  final List<Expense> _expenses = [
    Expense(id: '1', title: 'Groceries', amount: 45.50, date: DateTime.now()),
    Expense(
      id: '2',
      title: 'Transportation',
      amount: 25.00,
      date: DateTime.now(),
    ),
    Expense(
      id: '3',
      title: 'Entertainment',
      amount: 15.99,
      date: DateTime.now(),
    ),
  ];

  void _navigateToAddExpense() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
    );

    if (result != null && result is Expense) {
      setState(() {
        _expenses.add(result);
      });
    }
  }

  void _navigateToEditExpense(Expense expense, int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddExpenseScreen(expense: expense),
      ),
    );

    if (result != null && result is Expense) {
      setState(() {
        _expenses[index] = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _expenses.length,
        itemBuilder: (context, index) {
          final expense = _expenses[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12.0),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              title: Text(
                expense.title,
                style: const TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                '\$${expense.amount.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 16.0, color: Colors.green),
              ),
              trailing: const Icon(Icons.edit, color: Colors.blue),
              onTap: () => _navigateToEditExpense(expense, index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
