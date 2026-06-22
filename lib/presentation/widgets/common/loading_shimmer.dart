import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerLoadingCard extends StatelessWidget {
  final bool isDarkMode;

  const ShimmerLoadingCard({Key? key, required this.isDarkMode})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: isDarkMode ? Color(0xFF2A2A2A) : Color(0xFFE0E0E0),
      highlightColor: isDarkMode ? Color(0xFF3A3A3A) : Color(0xFFF5F5F5),
      child: Card(
        margin: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDarkMode ? Color(0xFF2A2A2A) : Color(0xFFE0E0E0),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 16,
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? Color(0xFF2A2A2A)
                            : Color(0xFFE0E0E0),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 80,
                      height: 14,
                      decoration: BoxDecoration(
                        color: isDarkMode
                            ? Color(0xFF2A2A2A)
                            : Color(0xFFE0E0E0),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 60,
                          height: 16,
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? Color(0xFF2A2A2A)
                                : Color(0xFFE0E0E0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isDarkMode
                                ? Color(0xFF2A2A2A)
                                : Color(0xFFE0E0E0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShimmerLoadingList extends StatelessWidget {
  final int itemCount;
  final bool isDarkMode;
  final bool isGrid;

  const ShimmerLoadingList({
    Key? key,
    this.itemCount = 6,
    required this.isDarkMode,
    this.isGrid = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isGrid) {
      return GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.65,
        ),
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return ShimmerLoadingCard(isDarkMode: isDarkMode);
        },
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: ShimmerLoadingCard(isDarkMode: isDarkMode),
        );
      },
    );
  }
}

class ShimmerLoadingLinear extends StatelessWidget {
  final bool isDarkMode;
  final double height;
  final double width;
  final EdgeInsets padding;

  const ShimmerLoadingLinear({
    Key? key,
    required this.isDarkMode,
    this.height = 16,
    this.width = double.infinity,
    this.padding = EdgeInsets.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: isDarkMode ? Color(0xFF2A2A2A) : Color(0xFFE0E0E0),
      highlightColor: isDarkMode ? Color(0xFF3A3A3A) : Color(0xFFF5F5F5),
      child: Padding(
        padding: padding,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: isDarkMode ? Color(0xFF2A2A2A) : Color(0xFFE0E0E0),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
