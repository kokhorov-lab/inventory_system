// widgets/add_stock_sheet.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/inventory_cubit.dart';
import '../models/product_model.dart';

class AddStockSheet extends StatefulWidget {
  final Product product;
  const AddStockSheet({super.key, required this.product});

  @override
  State<AddStockSheet> createState() => _AddStockSheetState();
}

class _AddStockSheetState extends State<AddStockSheet> {
  final _qtyCtrl = TextEditingController(text: '1');
  bool _isAdding = true;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final qty = int.tryParse(_qtyCtrl.text) ?? 0;
    if (qty <= 0) return;

    final delta = _isAdding ? qty : -qty;
    context.read<InventoryCubit>().adjustStock(
          productId: widget.product.id,
          quantityDelta: delta,
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Adjust Stock: ${widget.product.name} (Current: ${widget.product.stockQuantity})',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('Add Stock (+)'), icon: Icon(Icons.add)),
              ButtonSegment(value: false, label: Text('Remove (-)'), icon: Icon(Icons.remove)),
            ],
            selected: {_isAdding},
            onSelectionChanged: (val) => setState(() => _isAdding = val.first),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _qtyCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Quantity',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _submit,
            child: Text(_isAdding ? 'Confirm Restock' : 'Confirm Deduction'),
          ),
        ],
      ),
    );
  }
}