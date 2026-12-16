import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ticket_app/base/utils/app_routes.dart';
import 'package:ticket_app/screens/home/all_tickets.dart';
import 'package:ticket_app/screens/search/search_screen.dart';
import 'package:ticket_app/screens/ticket/ticket_screen.dart';

void main() {
  testWidgets('find tickets leads to flight details and mock booking', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: const SearchScreen(),
        routes: {
          AppRoutes.allTickets: (_) => const AllTickets(),
          AppRoutes.ticketScreen: (_) => const TicketScreen(),
        },
      ),
    );

    await tester.ensureVisible(find.text('Find Tickets'));
    await tester.tap(find.text('Find Tickets'));
    await tester.pumpAndSettle();

    expect(find.text('All Tickets'), findsOneWidget);
    await tester.tap(find.text('NYC'));
    await tester.pumpAndSettle();

    expect(find.text('Book a ticket'), findsOneWidget);
    expect(find.text('Flight details'), findsOneWidget);
    expect(find.text('Book this ticket'), findsOneWidget);
    await tester.tap(find.text('Book this ticket'));
    await tester.pumpAndSettle();

    expect(find.text('Confirm booking'), findsNWidgets(2));
    expect(find.textContaining('No payment will be taken.'), findsOneWidget);
    await tester.tap(find.text('Confirm booking').last);
    await tester.pumpAndSettle();

    expect(find.text('Ticket booked'), findsOneWidget);
    expect(find.text('Booking confirmed: New-York to London.'), findsOneWidget);
  });
}
