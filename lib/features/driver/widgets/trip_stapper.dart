import 'package:flutter/material.dart';

class TripStepper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final Color activeColor;

  const TripStepper({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        final stepNumber = index + 1;
        final isCompleted = stepNumber < currentStep;
        final isCurrent = stepNumber == currentStep;

        final circleColor = isCompleted
            ? Colors.white
            : isCurrent
            ? activeColor
            : const Color(0xff77849B);

        return Expanded(
          child: Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: circleColor,
                  border: isCompleted
                      ? Border.all(color: Colors.green, width: 2)
                      : null,
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(Icons.check, color: Colors.green, size: 15)
                      : Text(
                          '$stepNumber',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              if (index != totalSteps - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    color: isCompleted ? Colors.green : const Color(0xff77849B),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
