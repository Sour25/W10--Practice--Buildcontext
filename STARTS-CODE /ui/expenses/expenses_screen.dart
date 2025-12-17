import 'package:flutter/material.dart';
import '../../models/expense.dart';
import 'expense_form.dart';
import 'expense_item.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() {
    return _ExpensesScreenState();
  }
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Expense> _expenses = [
    // Expense(
    //   title: 'Flutter Course',
    //   amount: 19.99,
    //   date: DateTime.now(),
    //   category: Category.work,
    // ),
    // Expense(
    //   title: 'Cinema',
    //   amount: 15.69,
    //   date: DateTime.now(),
    //   category: Category.leisure,
    // ),
  ];

  void onAddClicked(BuildContext context) async {
    final newExpense = await showModalBottomSheet<Expense>(
      isScrollControlled: false,
      context: context,
      builder: (c) => ExpenseForm(),
    );

    if (newExpense != null) {
      setState(() {
        _expenses.add(newExpense);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () => {onAddClicked(context)},
            icon: Icon(Icons.add),
          ),
        ],
        backgroundColor: Colors.blue[700],
        title: const Text('Ronan-The-Best Expenses App'),
      ),
      body: _expenses.isEmpty
          ? Center(child: Text('No expenses found start add some!'))
          : ListView.builder(
              itemCount: _expenses.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: ValueKey(_expenses[index]),
                  background: Container(color: Colors.blue),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    final removedExpense = _expenses[index];
                    setState(() {
                      _expenses.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: SnackBarAction(
                          label: 'UNDO',
                          onPressed: () {
                            setState(() {
                              _expenses.insert(index, removedExpense);
                            });
                          },
                        ),
                      ),
                    );
                  },
                  child: ExpenseItem(expense: _expenses[index]),
                );
              },
            ),
    );
  }
}
