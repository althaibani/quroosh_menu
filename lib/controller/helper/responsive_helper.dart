import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

const int largeScreenSize = 1366;
const int mediumScreenSize = 768;
const int smallScreenSize = 360;
const int customScreenSize = 1100;

class ResponsiveHelper extends StatelessWidget {
  const ResponsiveHelper({
    Key? key,
    required this.tabletScreen,
    required this.mobileScreen,
  });

  final Widget tabletScreen;
  final Widget mobileScreen;

  static bool isSmallScreen(BuildContext context) =>
      MediaQuery.of(context).size.width < mediumScreenSize;

  static bool isMediumScreen(BuildContext context) =>
      MediaQuery.of(context).size.width >= smallScreenSize &&
          MediaQuery.of(context).size.width < mediumScreenSize;

  static bool isCustomScreen(BuildContext context) =>
      MediaQuery.of(context).size.width >= mediumScreenSize &&
          MediaQuery.of(context).size.width < customScreenSize;

  static bool isLargeScreen(BuildContext context) =>
      MediaQuery.of(context).size.width >= customScreenSize;

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
        builder: (context, sizingInformation) {
      // Check the sizing information here and return your UI

      if (sizingInformation.deviceScreenType == DeviceScreenType.tablet) {
        return tabletScreen;
      }
      if (sizingInformation.deviceScreenType == DeviceScreenType.desktop) {
        return tabletScreen;
      }
      return mobileScreen;
    },
  );
  }
}