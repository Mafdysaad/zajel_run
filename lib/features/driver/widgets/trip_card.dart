import 'package:flutter/material.dart';
import 'package:zajel_run/features/driver/widgets/trip_stapper.dart';

class TripCard extends StatelessWidget {
  final String title;
  final String time;
  final String route;
  final int ridersBoarded;
  final int totalRiders;
  final int currentStep;
  final int totalSteps;
  final String status;
  final String? imageUrl;
  final Color? activeColor;
  final VoidCallback? onTap;

  const TripCard({
    super.key,
    required this.time,
    required this.route,
    required this.ridersBoarded,
    required this.totalRiders,
    this.currentStep = 2,
    this.totalSteps = 3,
    this.status = 'ONGOING',
    this.imageUrl,
    this.activeColor,
    this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = activeColor ?? Theme.of(context).colorScheme.primary;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              // Progress Stepper
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: TripStepper(
                  currentStep: currentStep,
                  totalSteps: totalSteps,
                  activeColor: primaryColor,
                ),
              ),

              // Trip Image
              SizedBox(
                height: 170,
                width: double.infinity,
                child: imageUrl == null
                    ? Container(
                        color: const Color(0xffEDF0F9),
                        child: const Icon(
                          Icons.image_outlined,
                          size: 38,
                          color: Color(0xff343A4A),
                        ),
                      )
                    : Image.network(
                        imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return Container(
                            color: const Color(0xffEDF0F9),
                            child: const Icon(Icons.image_outlined, size: 38),
                          );
                        },
                      ),
              ),

              // Trip Information
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          time,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffDCE1E9),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            status,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xff414958),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      route,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff303642),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        Icon(
                          Icons.people_outline,
                          size: 15,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$ridersBoarded/$totalRiders Riders Boarded',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
