import 'package:flutter/material.dart';
import 'package:zajel_run/core/const/colors/colors_app.dart';
import 'package:zajel_run/features/driver/widgets/boardingCodeBanner.dart';
import 'package:zajel_run/features/driver/widgets/custom_card.dart';
import 'package:zajel_run/features/driver/widgets/routeStopsTimelineWidget.dart';
import 'package:zajel_run/features/driver/widgets/slideActionPill.dart';
import 'package:zajel_run/features/driver/widgets/status_row_widget.dart';
import 'package:zajel_run/features/driver/widgets/stopItemModel.dart';
import 'package:zajel_run/l10n/app_localizations.dart';

import 'package:zajel_run/features/passenger/ticket/widgets/header.dart';

class TripDetailsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      extendBody: true,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 95,
              color: Color(ColorsApp.appBarColor),
              child: Header(
                title: "Trip Datiles",

                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 15,
                          ),
                          child: CustomCard(
                            children: [
                              SizedBox(
                                height: 200,
                                child: Image.asset(
                                  'assets/images/map.png',
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: Text(
                                  '(104) Bukit Panjang - Bukit Gombak',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff303642),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: StatsRowWidget(
                                  items: [
                                    StatItemData(
                                      icon: Icons.route_outlined,
                                      label: '41.04 km',
                                    ),
                                    StatItemData(
                                      icon: Icons.schedule_outlined,
                                      label: '1h 15m',
                                    ),
                                    StatItemData(
                                      icon: Icons.groups_outlined,
                                      label: '12 Riders',
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: TripSlideControllerWidget(),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                child: BoardingCodeBanner(code: "123"),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: RouteStopsTimelineWidget(
                                  stops: [
                                    const StopItemModel(
                                      id: '1',
                                      orderNumber: 1,
                                      timeLabel: '10:00 AM',
                                      title: 'Opp Pasir Ris Stn Exit A / Town Pk (Bus Stop #77179)',
                                      ridersCount: 6,
                                      isExpandedByDefault: true,
                                      imageUrl: 'https://images.unsplash.com/photo-1506744038136-46273834b3fb',
                                    ),
                                    const StopItemModel(
                                      id: '2',
                                      orderNumber: 2,
                                      timeLabel: '10:15 AM',
                                      title:
                                          'Senja LRT Station (Bus Stop 44549)',
                                      ridersCount: 6,
                                      imageUrl: 'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df',
                                    ),
                                    const StopItemModel(
                                      id: '2',
                                      orderNumber: 2,
                                      timeLabel: '10:15 AM',
                                      title:
                                          'Senja LRT Station (Bus Stop 44549)',
                                      ridersCount: 0,
                                      imageUrl: 'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
