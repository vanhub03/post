import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class StartLoadingWidget extends StatelessWidget {
  const StartLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double maxWidth = context.width - AppProperties.contentMargin * 3;
    double minWidth = maxWidth / 4;
    return ShimmerLoading(
      shimmerChildBuilder: (context, idx) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: double.infinity,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppProperties.circleRadius)),
                color: Colors.white,
              ),
            ),
            const Space(),
            Container(
              width: MathUtils.getRandomNumber(
                min: minWidth.floor(),
                max: maxWidth.floor(),
              ).toDouble(),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
            const Space(),
            Container(
              width: MathUtils.getRandomNumber(
                min: minWidth.floor(),
                max: maxWidth.floor(),
              ).toDouble(),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
            const Space(),
            Container(
              width: MathUtils.getRandomNumber(
                min: minWidth.floor(),
                max: maxWidth.floor(),
              ).toDouble(),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }
}
