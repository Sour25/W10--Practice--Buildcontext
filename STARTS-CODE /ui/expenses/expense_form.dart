import 'package:flutter/material.dart';
import '../../models/expense.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  static const defaultCategory = Category.food;
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  Category _selectedCategory = defaultCategory;
  DateTime? _selectedDate;
  final _formKey = GlobalKey<FormState>();

  IconData? get expenseIcon => null;

  @override
  void dispose() {
    super.dispose();

    _titleController.dispose();
    _priceController.dispose();
  }

  Future<void> _selectDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (pickedDate == null) return;
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void onCreate() {
    //  1 Build an expense
    String title = _titleController.text;
    double amount = double.tryParse(_priceController.text) ?? 0; // for now..
    // Category category = Category.food; // for now..

    // ignore: unused_local_variable
    Expense newExpense = Expense(
      title: title,
      amount: amount,
      date: _selectedDate!,
      category: _selectedCategory,
    );

    if (!_formKey.currentState!.validate() || _selectedDate == null) {
      return;
    }
    if (_selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please select a date')));
      return;
    }
    // TODO YOUR CODE HERE
    Navigator.pop(context, newExpense);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(label: Text("Title")),
              maxLength: 50,
            ),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _priceController,
                    decoration: InputDecoration(labelText: ("Amount")),
                    maxLength: 50,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a quantity';
                      }
                      final amount = double.tryParse(value);
                      if (amount == null) {
                        return 'Amount must be a number';
                      }
                      if (amount <= 0) {
                        return 'Amount must be greater than 0';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Row(
                  children: [
                    Text(
                      _selectedDate == null
                          ? 'No date selected'
                          : '${_selectedDate!.toLocal().toString().split(' ')[0]}',
                    ),
                    IconButton(
                      onPressed: _selectDate,
                      icon: Icon(Icons.date_range_rounded),
                    ),
                  ],
                ),
              ],
            ),
            // const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: DropdownButtonFormField<Category>(
                    initialValue: _selectedCategory,
                    items: Category.values.map((Categories) {
                      return DropdownMenuItem<Category>(
                        value: Categories,
                        child: Row(children: [Text(Categories.name)]),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedCategory = value;
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
                SizedBox(width: 10),
                ElevatedButton(onPressed: onCreate, child: Text("Create")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
