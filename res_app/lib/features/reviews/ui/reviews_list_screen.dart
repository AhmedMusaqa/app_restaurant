import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/home/ui/widgets/custom_drawer.dart';
import '../logic/reviews_cubit.dart';
import 'package:res_app/features/reviews/data/models/review_model.dart';
import 'package:res_app/features/reviews/ui/review_card.dart';

class ReviewsListScreen extends StatelessWidget {
  const ReviewsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CustomDrawer(),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('آراء العملاء', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: BlocBuilder<ReviewsCubit, ReviewsState>(
          builder: (context, state) {
            if (state is ReviewsLoading) {
              return const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue));
            }

            // بيانات تجريبية (Dummy Data) للتصميم
            final dummyReviews = [
              ReviewModel(
                id: "101",
                customerName: "أحمد علي",
                rating: 5.0,
                comment: "الطعام كان رائعاً جداً! أفضل تجربة طعام إيطالي في المدينة.",
                date: DateTime.now().subtract(const Duration(days: 1)),
                ownerReply: "نسعد دوماً بخدمتك يا أحمد!",
              ),
              ReviewModel(
                id: "102",
                customerName: "سارة محمد",
                rating: 3.5,
                comment: "الأكل لذيذ لكن التوصيل تأخر قليلاً.",
                date: DateTime.now().subtract(const Duration(days: 3)),
              ),
            ];

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 110, 16, 16),
              itemCount: dummyReviews.length,
              itemBuilder: (context, index) => ReviewCard(review: dummyReviews[index]),
            );
          },
        ),
      ),
    );
  }
}