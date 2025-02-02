import 'dart:convert';
import 'package:crypto/crypto.dart';
import '../../model/database/database_helper.dart';
import '../../model/database/database_model/api_keys.dart';
import '../../model/database/database_model/pos_settings.dart';
import '../../model/database/database_model/settings.dart';
import '../../model/database/database_model/users.dart';
import '../app_information_controller/app_data_controller.dart';
import '../synchronization_controller/database_sync_controller.dart';



class UserLoginController{

  final DatabaseHelper _databaseHelper= DatabaseHelper();
  Future<int> getUserData({
      required String company,
    required String user,
    required String pass,
    required bool first,
    required AppDataController appDataController,
    required DatabaseSyncController databaseSyncController})async {
    int responseType = 1;
    try {
      if(!first){
        responseType=await getUserLogin(user,pass,appDataController,databaseSyncController);
      }else{
        if(company!=""){
          await databaseSyncController.postAuthorizeRequest(
              company: company,
              user: user,
              password: pass,
              appDataController: appDataController
          ).then((value) async{
            if(value==1){
              await getUserLogin(user,pass,appDataController,databaseSyncController,first:true);
            }
            responseType = value;
          });
        }else{
          responseType = 5;
        }
      }
    } catch (e) {
      responseType = 5;
      print("$e getUserData");
    }
    return responseType;
  }

   Future<int> getUserLogin(user,pass,AppDataController appDataController,DatabaseSyncController databaseSyncController,{bool first=false})async {
     int responseType = 1;
     try {
       final sha256Hash = sha256.convert(utf8.encode(pass.toString()));
       List<Users> list = await _databaseHelper.retrieveUsersFromDb('SELECT * FROM sma_users WHERE username = "$user" and password = "$sha256Hash" ');
       if (list.isNotEmpty) {
         if(first){
          await insertApikey(databaseSyncController,list.last.id.toString());
          databaseSyncController.postProductRequest(userId: list.last.id.toString(),key:databaseSyncController.apiKey.toString(),warehouseCode: databaseSyncController.warehouseCode.toString() );
          print("postProductRequest");
         }
         appDataController.loginUser(list.last.id);
         databaseSyncController.restController();
       } else {
         responseType = 5;
       }
     } catch (e) {
       throw Exception('${e.toString()}');
     }
     return responseType;
   }
  insertApikey(DatabaseSyncController databaseSyncController,id)async{
     print("object");
     ApiKeys apiKeys = ApiKeys(user_id: id,
         key: databaseSyncController.apiKey,
         reference: "${databaseSyncController.warehouseCode}",
         level: 1,
         date_created: 1,
         ip_addresses: "",
         is_private_key: 1,
         ignore_limits: 1);
     await _databaseHelper.insertToTableDB("sma_api_keys", apiKeys.toMap());

   }
  Future<bool> verifyDataUpload()async{
    List salesList = await _databaseHelper.retrieveSalesFromDb('SELECT id FROM sma_sales where api=0');
    List customerList = await _databaseHelper.retrieveCompaniesFromDb('SELECT id FROM sma_companies where api=0 and group_name="customer" ');
    print("${salesList.length} salesList");
    print("${customerList.length} customerList");
    if(customerList.isNotEmpty || salesList.isNotEmpty){
      return true;
    }else{
      return false;
    }
  }
  Future<bool> getSettingPassword(password,{bool returned=false,bool cart=false})async{
    List<PosSettings> posSettingsList=[];
    if(cart){
      posSettingsList=await _databaseHelper.retrievePosSettingsFromDb('SELECT DeleteFromBaskerPinCode FROM sma_pos_settings');
      if(posSettingsList.isEmpty){
        return true;
      }else  if(posSettingsList.last.DeleteFromBaskerPinCode==password){
        return true;
      }else  if(posSettingsList.last.DeleteFromBaskerPinCode==null){
        return true;
      }else{
        return false;
      }
    }else if(returned){
      posSettingsList=await _databaseHelper.retrievePosSettingsFromDb('SELECT pin_code FROM sma_pos_settings');
      if(posSettingsList.isEmpty){
        return true;
      }else  if(posSettingsList.last.pin_code==password){
        return true;
      }else  if(posSettingsList.last.pin_code==null){
        return true;
      }else{
        return false;
      }
    }else{
      posSettingsList=await _databaseHelper.retrievePosSettingsFromDb('SELECT slip_pin_code FROM sma_pos_settings');
      if(posSettingsList.isEmpty){
        return true;
      }else  if(posSettingsList.last.slip_pin_code==password){
        return true;
      }else  if(posSettingsList.last.slip_pin_code==null){
        return true;
      }else{
        return false;
      }
    }
  }

}
