import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:quroosh_menu/root/root_management.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:flutter/material.dart';


class myProgress extends StatefulWidget {
  _myProgress  createState() => _myProgress();
}

class _myProgress  extends State<myProgress> {

  final cash_in_hand = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    bool isorientation = MediaQuery.of(context).orientation == Orientation.landscape;

    return SizedBox(
      height:Provider.of<DatabaseSyncController>(context, listen: true).done?size.height*0.4:size.height*0.3,
      width:size.width*0.85,
    child:Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
      Text(
        Provider.of<DatabaseSyncController>(context, listen: true).done?LocaleKeys.Synced.tr():Provider.of<DatabaseSyncController>(context, listen: true).loading,
        style:
        TextStyle(fontFamily: "Almarai",
            color: Colors.black,
            fontSize: size
                .height * 0.03),),
    SizedBox(
    height:size.height*0.2,
      width:size.width*0.8,
      child: _getLinearGauge(size),),
        Provider.of<DatabaseSyncController>(context, listen: true).done?InkWell(onTap: () {
          Navigator.pop(context);
        }, child: Container(
          width: isorientation ? size
              .width * 0.3 : size
              .width * 0.37,
          height: size
              .height * 0.052,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter, colors: [
                Colors.blue, Colors.blue],
              ),
              borderRadius: BorderRadius.circular(10)
          ),
          child: Text(
            LocaleKeys.ok.tr(),
            style:
            TextStyle(fontFamily: "Almarai",
                color: Colors.white,
                fontSize: size
                    .height * 0.02),),)):Container()
    ],)
    );
  }


  Widget _getRadialGauge() {
    return SfRadialGauge(
        title: GaugeTitle(
            text: Provider.of<DatabaseSyncController>(context, listen: true).downloadProgress==100.0?LocaleKeys.Synced.tr():LocaleKeys.loading.tr(),
            textStyle:
            const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
        axes: <RadialAxis>[
          RadialAxis(minimum: 0, maximum: 100, ranges: <GaugeRange>[
            GaugeRange(
                startValue: 0,
                endValue: 20,
                color: Colors.blue,
                startWidth: 10,
                endWidth: 10),
            GaugeRange(
                startValue: 20,
                endValue: 40,
                color: Colors.blue,
                startWidth: 10,
                endWidth: 10),
            GaugeRange(
                startValue: 40,
                endValue: 60,
                color:Colors.blue,
                startWidth: 10,
                endWidth: 10),
            GaugeRange(
                startValue: 60,
                endValue: 80,
                color: Colors.blue,
                startWidth: 10,
                endWidth: 10),
            GaugeRange(
                startValue: 80,
                endValue: 100,
                color: Colors.red,
                startWidth: 10,
                endWidth: 10)
          ], pointers: <GaugePointer>[
            NeedlePointer(value: Provider.of<DatabaseSyncController>(context, listen: true).downloadProgress)
          ], annotations: <GaugeAnnotation>[
            GaugeAnnotation(
                widget: Container(
                    child:  Text(Provider.of<DatabaseSyncController>(context, listen: true).downloadProgress.toStringAsFixed(2),
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.bold))),
                angle: 90,
                positionFactor: 0.5)
          ])
        ]);
  }

  Widget _getLinearGauge(size) {
    return  SfLinearGauge(
          minimum: 0.0,
          maximum: 100.0,
        barPointers: <LinearBarPointer>[
          LinearBarPointer(
            color: Colors.red,
              value: Provider.of<DatabaseSyncController>(context, listen: true).downloadProgress,
              thickness:size.height*0.02,
            )
          ],
          orientation: LinearGaugeOrientation.horizontal,
          majorTickStyle: LinearTickStyle(length: 10),
          axisLabelStyle: TextStyle(fontSize: size.height*0.02, color: Colors.black),
          axisTrackStyle: LinearAxisTrackStyle(
              color: Colors.cyan,
              edgeStyle: LinearEdgeStyle.bothCurve,
              thickness:size.height*0.02,
              borderColor: Colors.grey),
        minorTickStyle:const LinearTickStyle(

        ));
  }

}

showProgress(BuildContext context) {
  return showAnimatedDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(10.0))),
          child:myProgress());
    },
    animationType: DialogTransitionType.slideFromLeftFade,
    curve: Curves.fastOutSlowIn,
    duration: const Duration(milliseconds: 300),
  );
}
showProgress3(BuildContext context,Key key) {
  return showDialog(
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      context: context,
      builder: (_) {
        return  Progress2(key: key,);
      }
  );
}
showProgress2() {
  BuildContext? context=rootNavigatorKey.currentContext;
  return showDialog(
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      context: context!,
      builder: (_) {
        return  Progress2();
      }
  );
}
class Progress2 extends StatefulWidget {
  const Progress2({Key? key}) : super(key: key);

  progress2  createState() => progress2();
}

class progress2  extends State<Progress2> with SingleTickerProviderStateMixin{
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: Duration(seconds: 2));
    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
    _animationController.repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 3,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Transform.rotate(
                angle: _animation.value * 2 * 3.14,
                child: CircularProgressIndicator(
                  strokeWidth: 10,
                  valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
