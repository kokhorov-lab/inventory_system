// widgets/edit_price_dialog.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_sys/cubit/inventory_cubit.dart';
import 'package:inventory_sys/models/product_model.dart';

class EditPriceDialog extends StatefulWidget {
  final Product product;
  const EditPriceDialog({super.key, required this.product});

  @override
  State<EditPriceDialog> createState() => _EditPriceDialogState();
}

class _EditPriceDialogState extends State<EditPriceDialog> {
  late final TextEditingController _costCtrl;
  late final TextEditingController _sellCtrl;

  @override
  void initState() {
    super.initState();
    _costCtrl = TextEditingController(text: widget.product.costPrice.toStringAsFixed(2));
    _sellCtrl = TextEditingController(text: widget.product.sellingPrice.toStringAsFixed(2));
  }

  @override
  void dispose() {
    _costCtrl.dispose();
    _sellCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final cost = double.tryParse(_costCtrl.text) ?? widget.product.costPrice;
    final sell = double.tryParse(_sellCtrl.text) ?? widget.product.sellingPrice;

    context.read<InventoryCubit>().updatePrice(
          productId: widget.product.id,
          newCostPrice: cost,
          newSellingPrice: sell,
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit Price: ${widget.product.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _costCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Cost Price (\$)'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _sellCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: 'Selling Price (\$)'),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(onPressed: _save, child: const Text('Update')),
      ],
    );
  }
}