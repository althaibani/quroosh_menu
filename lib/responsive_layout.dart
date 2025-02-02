import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  //  kckkco8gg0g0gw80wco4os4k0s0okwskg4scokgc
  final Widget mobileBody;
  final Widget tabletBody;
  const ResponsiveLayout(
      {Key? key,  required this.mobileBody, required this.tabletBody}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
    return LayoutBuilder(
      builder: (context, constraints) {
        if (!isOrientation) {
          return mobileBody;
        } else {
          return tabletBody;
        }
      },
    );
  }
}
