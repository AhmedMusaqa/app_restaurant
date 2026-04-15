import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/core/routes/app_routes.dart';
import 'package:res_app/features/home/ui/widgets/custom_drawer.dart';
import '../logic/orders_cubit.dart';

class OrdersDashboardScreen extends StatefulWidget {
  const OrdersDashboardScreen({super.key});

  @override
  State<OrdersDashboardScreen> createState() => _OrdersDashboardScreenState();
}

class _OrdersDashboardScreenState extends State<OrdersDashboardScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersCubit>().fetchOrders();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        drawer: const CustomDrawer(),
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text('إدارة الطلبات', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: AppColors.primaryBlue,
            labelColor: AppColors.primaryBlue,
            unselectedLabelColor: Colors.white60,
            tabs: [
              Tab(text: 'جديد'),
              Tab(text: 'قيد التنفيذ'),
              Tab(text: 'جاهز'),
            ],
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
            ),
          ),
          child: const TabBarView(
            children: [
              _OrderList(status: "Pending"),
              _OrderList(status: "Preparing"),
              _OrderList(status: "Ready"),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  final String status;
  const _OrderList({required this.status});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        if (state is OrdersLoading) return const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue));
        if (state is OrdersLoaded) {
          final filteredOrders = state.activeOrders.where((o) => o.status == status).toList();
          
          if (filteredOrders.isEmpty) {
            return const Center(child: Text("لا توجد طلبات هنا", style: TextStyle(color: Colors.white60)));
          }

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 110, 16, 16),
            itemCount: filteredOrders.length,
            itemBuilder: (context, index) {
              final order = filteredOrders[index];
              return Card(
                color: AppColors.fieldBackground,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("#ORD-${order.id}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text(DateFormat('hh:mm a').format(order.orderDate), style: const TextStyle(color: Colors.white60, fontSize: 12)),
                        ],
                      ),
                      const Divider(color: Colors.white10),
                      Text("العميل: ${order.customerName}", style: const TextStyle(color: Colors.white)),
                      Text("الإجمالي: \$${order.totalPrice}", style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pushNamed(context, AppRoutes.orderDetails, arguments: order),
                              child: const Text("التفاصيل"),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue),
                              onPressed: () {
                                String next = status == "Pending" ? "Preparing" : "Ready";
                                context.read<OrdersCubit>().updateOrderStatus(order.id, next);
                              },
                              child: Text(status == "Pending" ? "قبول" : "التالي", style: const TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}