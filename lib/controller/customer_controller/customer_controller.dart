import 'package:quroosh_menu/view/screen/customer_screen/widget/customer_list_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../model/database/database_helper.dart';
import '../../model/database/database_model/companies.dart';
import '../helper/number_converter.dart';



class CustomerController with ChangeNotifier {
  final DatabaseHelper _databaseHelper=DatabaseHelper();

  TextEditingController nameController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController companyEmailAddressController = TextEditingController();
  TextEditingController companyVatNoController = TextEditingController();
  TextEditingController companyAddressController = TextEditingController();
  TextEditingController companyStateController = TextEditingController();
  TextEditingController companyPostalCodeController = TextEditingController();
  TextEditingController companyCountryController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  TextEditingController companyPhoneNumberController = TextEditingController();
  TextEditingController companyCrNoController = TextEditingController();

  TextEditingController customerFilterController = TextEditingController();
  List<Companies> customerList = [];
  List<Companies> _customerList = [];
  Companies customerValue=Companies();
  Widget child=CustomerListScreen(showAppBar: true,);
  getAllCustomer()async{
    customerList=await _databaseHelper.retrieveCompaniesFromDb('SELECT * FROM sma_companies where group_name ="customer" AND hide_in_pos=0');
    _customerList=customerList;
    notifyListeners();
  }
  setCustomerData(Companies customer){
    nameController.text = customer.name.toString()!=""&&customer.name.toString()!="null"?customer.name.toString():customer.company.toString();
    companyNameController.text = customer.company.toString();
    companyEmailAddressController.text = customer.email.toString();
    companyVatNoController.text = customer.vat_no.toString();
    companyAddressController.text = customer.address.toString();
    companyStateController.text = customer.state.toString();
    companyPostalCodeController.text = customer.postal_code.toString();
    companyCountryController.text = customer.country.toString();
    companyPhoneNumberController.text = customer.phone.toString();
    codeController.text = customer.code.toString();
    companyCrNoController.text = customer.cr_no.toString();
    notifyListeners();
  }
  restData(){
     nameController.text = "";
     companyNameController.text = "";
     companyEmailAddressController.text = "";
     companyVatNoController.text = "";
     companyAddressController.text = "";
     companyStateController.text = "";
     companyPostalCodeController.text = "";
     companyCountryController.text = "";
     companyPhoneNumberController.text = "";
     companyCrNoController.text = "";
     codeController.text = "";
     customerValue=Companies();
    notifyListeners();
  }

  addCustomerToDb()async{
    customerValue.name = nameController.text;
    customerValue.company = companyNameController.text!=""?companyNameController.text:nameController.text;
    customerValue.email = companyEmailAddressController.text;
    customerValue.vat_no = companyVatNoController.text;
    customerValue.address = companyAddressController.text;
    customerValue.state = companyStateController.text;
    customerValue.postal_code = companyPostalCodeController.text;
    customerValue.country = companyCountryController.text;
    customerValue.phone = companyPhoneNumberController.text;
    customerValue.cr_no = companyCrNoController.text;
    customerValue.code = codeController.text;
    customerValue.hide_in_pos=0;
    customerValue.group_name = "customer";
    if(customerValue.id==null){
      customerValue.api=0;
      int ase=await _databaseHelper.insertToTableDB("sma_companies", customerValue.toMap());
      print("$ase ase");
    }else{
      customerValue.updated=0;
      await _databaseHelper.updateTableData("sma_companies", customerValue.toMap(), 'id = ?',[customerValue.id]);
    }
    notifyListeners();
  }
  void customerFilter(String enteredKeyword) {
    List<Companies> results = [];
    if (enteredKeyword.isEmpty) {
      results = _customerList;
    } else {
      results = _customerList.where((item) => item.company.toString().toLowerCase().contains(enteredKeyword
          .toString().toLowerCase())).isNotEmpty?_customerList.where((item) => item.company.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList():_customerList.where((item) => item.name.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).isNotEmpty?_customerList.where((item) => item.name.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList():_customerList.where((item) => item.id.toString().toLowerCase().
      contains(enteredKeyword.toString().toLowerCase())).toList();
    }
    customerList = results;
    notifyListeners();
  }
  setCustomerWidget(Widget widget){
    child=widget;
    notifyListeners();
  }
  setCustomerCode(){
    codeController.text=NumberConverter.genUuid();
    notifyListeners();
  }
  Future<bool> nameFound() async {
    String company=companyNameController.text!=""?companyNameController.text:nameController.text;
    List companies = await _databaseHelper.retrieveCompaniesFromDb("SELECT id FROM sma_companies where company='$company' ");
    if(companies.isNotEmpty){
      if(companies.first.id.toString()==customerValue.id.toString()){
        companies.length=0;
      }
    }
    if(companies.isNotEmpty){
      return true;
    }else{
      return false;
    }
  }
}