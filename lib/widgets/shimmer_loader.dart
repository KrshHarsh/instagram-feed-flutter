// lib/widgets/shimmer_loader.dart

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class _Box extends StatelessWidget {
  final double? w;
  final double h;
  final double r;
  const _Box({this.w, required this.h, this.r = 4});

  @override
  Widget build(BuildContext context) => Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(r),
        ),
      );
}

class ShimmerPostCard extends StatelessWidget {
  const ShimmerPostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFEEEEEE),
      highlightColor: const Color(0xFFF8F8F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Row(children: [
              _Box(w: 38, h: 38, r: 19),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                _Box(w: 110, h: 11),
                SizedBox(height: 5),
                _Box(w: 75, h: 9),
              ]),
              const Spacer(),
              _Box(w: 20, h: 4, r: 2),
            ]),
          ),
          _Box(w: double.infinity, h: 300, r: 0),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: Row(children: const [
              _Box(w: 26, h: 26, r: 13),
              SizedBox(width: 14),
              _Box(w: 26, h: 26, r: 13),
              SizedBox(width: 14),
              _Box(w: 26, h: 26, r: 13),
              Spacer(),
              _Box(w: 26, h: 26, r: 13),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              _Box(w: 95, h: 11),
              SizedBox(height: 6),
              _Box(w: double.infinity, h: 11),
              SizedBox(height: 4),
              _Box(w: 180, h: 11),
              SizedBox(height: 6),
              _Box(w: 130, h: 9),
            ]),
          ),
          const Divider(height: 0, thickness: 0.3, color: Color(0xFFDBDBDB)),
        ],
      ),
    );
  }
}

class ShimmerStoriesTray extends StatelessWidget {
  const ShimmerStoriesTray({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFEEEEEE),
      highlightColor: const Color(0xFFF8F8F8),
      child: SizedBox(
        height: 106,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          itemCount: 8,
          itemBuilder: (_, __) => Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Column(children: const [
              _Box(w: 64, h: 64, r: 32),
              SizedBox(height: 6),
              _Box(w: 52, h: 9),
            ]),
          ),
        ),
      ),
    );
  }
}
