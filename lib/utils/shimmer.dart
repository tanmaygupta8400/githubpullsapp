import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerScreen extends StatefulWidget {
  const ShimmerScreen({Key? key}) : super(key: key);

  @override
  State<ShimmerScreen> createState() => _ShimmerScreenState();
}

class _ShimmerScreenState extends State<ShimmerScreen> {


  Widget shimmerCards(BuildContext context){
    return Column(
      children: [
        Container(
          margin:  EdgeInsets.symmetric(horizontal: 10),
          padding:  EdgeInsets.all(MediaQuery.of(context).size.height *0.085),
          decoration: BoxDecoration(
            borderRadius:
            BorderRadius.all(Radius.circular(8)),
            color: Colors.black,
          ),
        ),
        SizedBox(
          height: 8,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade400,
      highlightColor: Colors.grey.shade100,
      enabled: true,
      child: SingleChildScrollView(
        // physics: NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            SizedBox(
              height: 8,
            ),
            shimmerCards(context),
            shimmerCards(context),
            shimmerCards(context),
            shimmerCards(context),
            shimmerCards(context),


          ],
        ),
      ),
    );
  }
}
