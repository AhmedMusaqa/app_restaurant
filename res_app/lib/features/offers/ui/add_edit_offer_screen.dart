import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:res_app/features/offers/data/models/offer_model.dart';

class AddEditOfferScreen extends StatefulWidget {
  final OfferModel? offer;
  const AddEditOfferScreen({super.key, this.offer});

  @override
  State<AddEditOfferScreen> createState() => _AddEditOfferScreenState();
}

class _AddEditOfferScreenState extends State<AddEditOfferScreen> {
  final _formKey = GlobalKey<FormState>();
  late DateTimeRange _dateRange;
  bool _isPercentage = true;

  @override
  void initState() {
    super.initState();
    _dateRange = DateTimeRange(
      start: widget.offer?.startDate ?? DateTime.now(),
      end: widget.offer?.endDate ?? DateTime.now().add(const Duration(days: 7)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.offer == null ? "New Offer" : "Edit Offer")),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(decoration: const InputDecoration(labelText: "Promo Code"), initialValue: widget.offer?.title),
            const SizedBox(height: 15),
            TextFormField(decoration: const InputDecoration(labelText: "Description"), initialValue: widget.offer?.description),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: TextFormField(decoration: const InputDecoration(labelText: "Discount Value"), keyboardType: TextInputType.number)),
                const SizedBox(width: 10),
                DropdownButton<bool>(
                  value: _isPercentage,
                  onChanged: (v) => setState(() => _isPercentage = v!),
                  items: const [DropdownMenuItem(value: true, child: Text("%")), DropdownMenuItem(value: false, child: Text("\$"))],
                )
              ],
            ),
            const SizedBox(height: 25),
            ListTile(
              tileColor: Colors.grey[100],
              title: const Text("Validity Period"),
              subtitle: Text("${DateFormat('yMMMd').format(_dateRange.start)} - ${DateFormat('yMMMd').format(_dateRange.end)}"),
              trailing: const Icon(Icons.date_range),
              onTap: () async {
                final picked = await showDateRangePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime(2030));
                if (picked != null) setState(() => _dateRange = picked);
              },
            ),
            const SizedBox(height: 40),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text("Save Offer")),
          ],
        ),
      ),
    );
  }
}