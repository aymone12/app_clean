
import 'package:flutter/material.dart';

import '../../models/booking_model.dart';
import '../../utils/colors.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;

  const BookingCard({super.key, required this.booking});

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return AppColors.accent;
      case 'Accepted':
        return AppColors.primary;
      case 'Completed':
        return AppColors.success;
      case 'Rejected':
        return AppColors.error;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  booking.serviceName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Chip(
                  label: Text(booking.status),
                  backgroundColor: _getStatusColor(booking.status),
                  labelStyle: const TextStyle(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Date: ${booking.preferredDate.toDate().toLocal().toString().split(' ')[0]}',
            ),
            const SizedBox(height: 4),
            Text('Time: ${booking.preferredTime}'),
            const SizedBox(height: 4),
            Text(
              'Address: ${booking.address}',
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            if (booking.status == 'Pending')
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                child: const Text('Cancel Booking'),
              ),
            if (booking.status == 'Completed')
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('View Invoice'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Rebook'),
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }
}
