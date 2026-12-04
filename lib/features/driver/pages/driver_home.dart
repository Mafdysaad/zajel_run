import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zajel_run/core/router/approutes.dart';

import 'package:zajel_run/features/driver/widgets/trip_card.dart';

import 'package:zajel_run/l10n/app_localizations.dart';

import 'package:zajel_run/features/passenger/homepage/widgets/customappbar.dart';

import 'package:zajel_run/core/widgets/background.dart';

class DriverHome extends StatefulWidget {
  const DriverHome({super.key});

  @override
  State<DriverHome> createState() => _DriverHomeState();
}

class _DriverHomeState extends State<DriverHome> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Background(
      height: 950,
      appbarflex: 2,
      bodyflex: 3,
      overlayChild: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 30,
            children: [
              Customappbar(),
              TripCard(
                title: "Today",
                time: '10:00 - 11:15 AM',
                route: '(104) Bukit Panjang - Bukit Gombak',
                ridersBoarded: 2,
                totalRiders: 14,
                currentStep: 2,
                totalSteps: 7,
                status: 'Today',
                onTap: () {
                  context.push(Approutes.kTripDetailsPage);
                },
              ),
              TripCard(
                title: "ONGOING",
                time: '10:00 - 11:15 AM',
                route: '(104) Bukit Panjang - Bukit Gombak',
                ridersBoarded: 2,
                totalRiders: 14,
                currentStep: 2,
                totalSteps: 7,
                status: 'ONGOING',
                onTap: () {
                  // Navigate to trip details
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
