import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:ticket_app/base/widgets/app_column_text_layout.dart';
import 'package:ticket_app/base/widgets/ticket_view.dart';
import 'package:ticket_app/screens/search/widgets/app_ticket_tabs.dart';
import 'package:ticket_app/screens/ticket/widgets/ticket_positioned_circle.dart';

import '../../base/res/media.dart';
import '../../base/res/styles/app_styles.dart';
import '../../base/utils/app_json.dart';
import '../../base/widgets/app_layout_builder_widget.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  late int ticketIndex = 0;
  bool _isBookingFlow = false;
  bool _isBooked = false;

  @override
  void didChangeDependencies() {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    if (arguments is Map && arguments['index'] is int) {
      ticketIndex = arguments['index'] as int;
      _isBookingFlow = true;
    }

    super.didChangeDependencies();
  }

  Future<void> _confirmBooking(Map<String, dynamic> ticket) async {
    final from = ticket['from'] as Map<String, dynamic>;
    final to = ticket['to'] as Map<String, dynamic>;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm booking'),
        content: Text(
          'Book a mock ticket from ${from['name']} to ${to['name']} on '
          '${ticket['date']}? No payment will be taken.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm booking'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() {
      _isBooked = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booking confirmed: ${from['name']} to ${to['name']}.'),
      ),
    );
  }

  Widget _buildBookingFlow() {
    final ticket = ticketList[ticketIndex];
    final from = ticket['from'] as Map<String, dynamic>;
    final to = ticket['to'] as Map<String, dynamic>;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),
        TicketView(ticket: ticket, wholeScreen: true),
        const SizedBox(height: 24),
        Text('Flight details', style: AppStyles.headLineStyle2),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${from['name']} (${from['code']}) to '
                '${to['name']} (${to['code']})',
                style: AppStyles.headLineStyle3,
              ),
              const SizedBox(height: 12),
              Text('Date: ${ticket['date']}'),
              Text('Departure: ${ticket['departure_time']}'),
              Text('Flight time: ${ticket['flying_time']}'),
              Text('Flight number: ${ticket['number']}'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: _isBooked ? null : () => _confirmBooking(ticket),
          icon: Icon(_isBooked ? Icons.check : Icons.airplane_ticket),
          label: Text(_isBooked ? 'Ticket booked' : 'Book this ticket'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: _isBookingFlow
          ? AppBar(
              title: const Text('Book a ticket'),
              backgroundColor: AppStyles.bgColor,
            )
          : null,
      body: _isBookingFlow
          ? _buildBookingFlow()
          : Stack(
              children: [
                ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  children: [
                    const SizedBox(height: 40),
                    Text("Tickets", style: AppStyles.headLineStyle1),
                    const SizedBox(height: 15),
                    const AppTicketTabs(
                      firstTab: "Upcoming",
                      secondTab: "Previous",
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.only(left: 16),
                      child: TicketView(ticket: ticketList[0], isColor: true),
                    ),
                    const SizedBox(height: 1),
                    Container(
                      width: size.width * 0.85,
                      margin: const EdgeInsets.only(left: 16, right: 16),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        color: AppStyles.ticketColor,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(21),
                          bottomRight: Radius.circular(21),
                        ),
                      ),
                      child: Column(
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppColumnTextLayout(
                                topText: "Flutter DB",
                                bottomText: "Passenger",
                                alignment: CrossAxisAlignment.start,
                                isColor: true,
                              ),
                              AppColumnTextLayout(
                                topText: "5221 36869",
                                bottomText: "Passport",
                                alignment: CrossAxisAlignment.end,
                                isColor: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const AppLayoutBuilderWidget(
                            randomDivider: 15,
                            isColor: true,
                          ),
                          const SizedBox(height: 20),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppColumnTextLayout(
                                topText: "2345 9384632",
                                bottomText: "Number of E-tickets",
                                alignment: CrossAxisAlignment.start,
                                isColor: true,
                              ),
                              AppColumnTextLayout(
                                topText: "B345S2",
                                bottomText: "Booking code",
                                alignment: CrossAxisAlignment.end,
                                isColor: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const AppLayoutBuilderWidget(
                            randomDivider: 15,
                            isColor: true,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Image.asset(AppMedia.visaCard, scale: 11),
                                      Text(
                                        " *** 2462",
                                        style: AppStyles.headLineStyle3,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    "Payment method",
                                    style: AppStyles.headLineStyle4,
                                  ),
                                ],
                              ),
                              const AppColumnTextLayout(
                                topText: "\$249.99",
                                bottomText: "Price",
                                alignment: CrossAxisAlignment.end,
                                isColor: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 1),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: AppStyles.ticketColor,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(21),
                          bottomRight: Radius.circular(21),
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: BarcodeWidget(
                            data: 'https://putrablastdk.com.my',
                            barcode: Barcode.code128(),
                            drawText: false,
                            color: AppStyles.textColor,
                            width: double.infinity,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.only(left: 16),
                      child: TicketView(ticket: ticketList[ticketIndex]),
                    ),
                  ],
                ),
                TicketPositionedCircle(pos: true),
                TicketPositionedCircle(pos: null),
              ],
            ),
    );
  }
}
