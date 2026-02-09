
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/booking_model.dart';
import '../../widgets/booking_card.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder data
    final List<BookingModel> activeBookings = [
      BookingModel(
        bookingId: '1',
        userId: '1',
        serviceId: '1',
        serviceName: 'Deep Cleaning',
        preferredDate: Timestamp.now(),
        preferredTime: 'Morning (8AM-12PM)',
        address: '123 Main St, Anytown, USA',
        phoneNumber: '123-456-7890',
        status: 'Pending',
        totalPrice: 100.0,
        createdAt: Timestamp.now(),
        updatedAt: Timestamp.now(),
      ),
    ];

    final List<BookingModel> pastBookings = [
      BookingModel(
        bookingId: '2',
        userId: '1',
        serviceId: '2',
        serviceName: 'Regular Cleaning',
        preferredDate: Timestamp.fromMillisecondsSinceEpoch(
            Timestamp.now().millisecondsSinceEpoch - 1000 * 60 * 60 * 24 * 7),
        preferredTime: 'Afternoon (12PM-5PM)',
        address: '456 Oak Ave, Anytown, USA',
        phoneNumber: '123-456-7890',
        status: 'Completed',
        totalPrice: 50.0,
        createdAt: Timestamp.fromMillisecondsSinceEpoch(
            Timestamp.now().millisecondsSinceEpoch - 1000 * 60 * 60 * 24 * 7),
        updatedAt: Timestamp.now(),
      ),
    ];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Bookings'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Active'),
              Tab(text: 'History'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Active Bookings
            ListView.builder(
              itemCount: activeBookings.length,
              itemBuilder: (context, index) {
                return BookingCard(booking: activeBookings[index]);
              },
            ),
            // History Bookings
            ListView.builder(
              itemCount: pastBookings.length,
              itemBuilder: (context, index) {
                return BookingCard(booking: pastBookings[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
