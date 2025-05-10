import 'package:quroosh_menu/controller/helper/core_export.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animated_dialog_updated/flutter_animated_dialog.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/material.dart';
//import 'package:share_plus/share_plus.dart';

import '../../../model/t_keys.g.dart';


class DialogShareDatabase extends StatefulWidget {
  @override
  _FileListScreenState createState() => _FileListScreenState();
}

class _FileListScreenState extends State<DialogShareDatabase> {
  List<FileSystemEntity> fileList = [];

  @override
  void initState() {
    super.initState();
    _loadFiles();
  }

  void _loadFiles() async {
    final externalStorageDir = await getExternalStorageDirectory();
    final backupFolderPath = path.join(externalStorageDir!.path, 'backupDatabase');
    Directory directory = Directory(backupFolderPath); // Replace with your desired directory path
    List<FileSystemEntity> files = directory.listSync();
    setState(() {
      fileList = files;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery
        .of(context)
        .size;
    bool isOrientation = MediaQuery
        .of(context)
        .orientation == Orientation.landscape;
    return SizedBox(
      height: isOrientation?size.height*0.45:size.height*0.55,
      width: isOrientation?size.width*0.45:size.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(flex: 1,
              child: Container(
                decoration: BoxDecoration(
                    color: AppColors.purpleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    )
                ),
                width: isOrientation?size.width*0.45:size.width,
                child: ARText(title:LocaleKeys.Choose_database_version.tr(),
                  size: PSize.medium,
                  fontColor: AppColors.white,
                ),
              )),
          Expanded(flex: 4,
              child: Container(
                  decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(25),
                        bottomLeft: Radius.circular(25),
                      )
                  ),
                  width: isOrientation?size.width*0.45:size.width,
                  child:ListView.builder(
                    itemCount: fileList.length,
                    itemBuilder: (context, index) {
                      FileSystemEntity file = fileList[index];
                      return InkWell(
                        onTap: (){
                          takePdf(file);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(color: Colors.black)
                              )
                          ),
                          child: ListTile(
                            title: ARText(title:file.path.split('/').last,size: PSize.small,fontColor: AppColors.black,),
                          ),
                        ),
                      );
                    },
                  ))),

        ],
      ),
    );
  }
  void takePdf(FileSystemEntity? file) async {
 //   Share.shareFiles([file!.path], text:file!.path.split('/').last);
  }
}

dialogShareDatabase(BuildContext context) {
  bool isOrientation = MediaQuery.of(context).orientation == Orientation.landscape;
  return isOrientation?showAnimatedDialog(
    context: context,
    barrierDismissible: true,
    builder: (BuildContext context) {
      return Dialog(
          shape: const RoundedRectangleBorder(borderRadius:
          BorderRadius.all(Radius.circular(25.0))),
          child: DialogShareDatabase());},
    animationType: DialogTransitionType.slideFromBottom,
    curve: Curves.fastOutSlowIn,
    duration: Duration(milliseconds: 500),
  ):showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
              top: Radius.circular(100.0))),
      context: context,
      isScrollControlled: true,
      builder: (context) =>
          SingleChildScrollView(
            child: DialogShareDatabase(),
          )
  );
}