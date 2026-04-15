import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:res_app/core/constants/app_colors.dart';
import 'package:res_app/features/reviews/data/models/review_model.dart';
import 'package:res_app/features/reviews/ui/reply_review_screen.dart';

class ReviewCard extends StatelessWidget {
  final ReviewModel review;
  const ReviewCard({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.fieldBackground,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primaryBlue.withOpacity(0.2),
                  child: Text(review.customerName[0], style: const TextStyle(color: AppColors.primaryBlue)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(review.customerName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text(DateFormat('yMMMd').format(review.date), style: const TextStyle(fontSize: 12, color: Colors.white60)),
                    ],
                  ),
                ),
                _buildRatingStars(review.rating),
              ],
            ),
            const SizedBox(height: 12),
            Text(review.comment, style: const TextStyle(color: Colors.white70, height: 1.4)),
            
            if (review.ownerReply != null) ...[
              const SizedBox(height: 15),
              Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("ردك:", style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold, fontSize: 12)),
                    const SizedBox(height: 4),
                    Text(review.ownerReply!, style: const TextStyle(color: Colors.white60, fontSize: 13, fontStyle: FontStyle.italic)),
                  ],
                ),
              ),
            ] else
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ReplyReviewScreen(review: review))
                  ),
                  icon: const Icon(Icons.reply, size: 18, color: AppColors.primaryBlue),
                  label: const Text("رد على التقييم", style: TextStyle(color: AppColors.primaryBlue)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRatingStars(double rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }
}