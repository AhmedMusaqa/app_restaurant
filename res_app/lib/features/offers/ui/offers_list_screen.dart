import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../logic/offers_cubit.dart';
import 'package:res_app/features/offers/data/models/offer_model.dart';
import 'add_edit_offer_screen.dart';

class OffersListScreen extends StatelessWidget {
  const OffersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offers & Discounts')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEditOfferScreen())),
        label: const Text("Add Offer"),
        icon: const Icon(Icons.add),
      ),
      body: BlocBuilder<OffersCubit, OffersState>(
        builder: (context, state) {
          if (state is OffersLoading) return const Center(child: CircularProgressIndicator());

          // Dummy data for UI structure
          final offers = [
            OfferModel(
              id: "1", title: "WEEKEND20", description: "20% off on all orders",
              discountValue: 20, isPercentage: true,
              startDate: DateTime.now(), endDate: DateTime.now().add(const Duration(days: 2)),
            )
          ];

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: offers.length,
            itemBuilder: (context, index) => _OfferCard(offer: offers[index]),
          );
        },
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final OfferModel offer;
  const _OfferCard({required this.offer});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(offer.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.deepOrange)),
                Switch(value: offer.isActive, onChanged: (val) {}),
              ],
            ),
            Text(offer.description),
            const Divider(),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 14),
                const SizedBox(width: 8),
                Text("${DateFormat('yMd').format(offer.startDate)} - ${DateFormat('yMd').format(offer.endDate)}"),
                const Spacer(),
                IconButton(icon: const Icon(Icons.edit), onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => AddEditOfferScreen(offer: offer)));
                }),
              ],
            )
          ],
        ),
      ),
    );
  }
}