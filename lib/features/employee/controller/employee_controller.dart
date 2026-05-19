import 'dart:developer';
import 'dart:io';

import 'package:digital_signature/features/employee/model/collect_ocr_response_model.dart';
import 'package:digital_signature/features/employee/model/fill_a_form_response_model.dart';
import 'package:digital_signature/features/employee/model/organisation_tree_response_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../constants/app_strings.dart';
import '../../../utils/auth_services.dart';
import '../../../utils/services/http_services/expections.dart';
import '../../../utils/services/local_storage/flutter_secure_storage.dart';
import '../model/contacts_response_model.dart';
import '../model/my_card_response_model.dart';
import '../model/send_mail_response_model.dart';
import '../repo/employee_repo.dart';
import '../views/fill_the_form.dart';
import 'package:http/http.dart' as http;
class EmployeeController extends GetxController{


  MyCardResponseModel? myCardResponseModel;

  List<OrgTreeNode> organizationTree = [];
  SendMailResponseModel? sendMailResponseModel;
  List<ContactsResponseModel>? contactsResponseModel;
  CollectOcrResponseModel? collectOcrResponseModel;
  FillAFormResponseModel? fillAFormResponseModel;
  final TextEditingController fullNameCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController companyCtrl = TextEditingController();
  final TextEditingController designationCtrl = TextEditingController();
  var isDownloading = false.obs;
  var statusText = "Ready to download".obs;
  String downloadUrl(String userId) =>
      "https://pseudoovally-abatable-margit.ngrok-free.dev/api/Card/public/card/$userId/download";

  /// Call this AFTER OCR success
  void fillFromOcr() {
    if (collectOcrResponseModel == null) return;

    fullNameCtrl.text = collectOcrResponseModel?.fullName ?? '';
    phoneCtrl.text = collectOcrResponseModel?.phone ?? '';
    emailCtrl.text = collectOcrResponseModel?.email ?? '';
    companyCtrl.text = collectOcrResponseModel?.company ?? '';
    designationCtrl.text = collectOcrResponseModel?.designation ?? '';
    getContacts();


    update();
  }
  submitContacts(bool isFromScreen){
    if(isFromScreen==true){
      fillAFormController(fullNameCtrl.text,
          emailCtrl.text,
          phoneCtrl.text,
          companyCtrl.text,
          designationCtrl.text,"");
      getContacts();
      update();
    }

    if(collectOcrResponseModel!=null){
      fillAFormController(fullNameCtrl.text,
          emailCtrl.text,
          phoneCtrl.text,
          companyCtrl.text,
          designationCtrl.text,"");
      getContacts();
      Get.back();
    }
    update();
  }

  File? selectedImage;
  final ImagePicker _picker = ImagePicker();


  @override
  void onInit() {
    super.onInit();
    fullNameCtrl.clear();
    phoneCtrl.clear();
    emailCtrl.clear();
    companyCtrl.clear();
    designationCtrl.clear();
    getMyCardController();
    getOrganizationTree();
    getContacts();
  }
  Future<void> getMyCardController() async {
    EasyLoading.show();
    try {
      myCardResponseModel = await  EmployeeRepo.getMyCardDetails();
      print("myCardResponseModel${myCardResponseModel!.toJson()}");
      update();
    } on AppException catch (_) {
      // handle error
    } finally {
      EasyLoading.dismiss();
    }
    update();
  }



  Future<void> getOrganizationTree() async {
  EasyLoading.show();
  try {
  organizationTree = await EmployeeRepo.getOrganizationRepo();
  update();
  } catch (e) {
  debugPrint("Org Tree Error: $e");
  } finally {
  EasyLoading.dismiss();
  }
  }


  Future<void> sendMailController(String userId,String mailId) async {
    EasyLoading.show();
    try {
      Get.snackbar("Send SMS", "Sucessfuly send the SMS to the registered Email");
      sendMailResponseModel = await  EmployeeRepo.sendMailRepo(userId, mailId);
      print("sendMailResponseModel${sendMailResponseModel!.toJson()}");

      update();
    } on AppException catch (_) {
      // handle error
    } finally {
      EasyLoading.dismiss();
    }
    update();
  }
  Future<void> getContacts() async {
    EasyLoading.show();
    try {
      contactsResponseModel = await  EmployeeRepo.getContacts();
      print("contactsResponseModel${contactsResponseModel!}");
      update();
    } on AppException catch (_) {
      // handle error
    } finally {
      EasyLoading.dismiss();
    }
    update();
  }
  /// Camera
  Future<void> pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (image != null) {
      selectedImage = File(image.path);
      collectOcrController();
      update();
    }
  }

  /// Gallery
  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      selectedImage = File(image.path);
      collectOcrController();
      update();
    }
  }

  /// Clear image (optional)
  void clearImage() {
    selectedImage = null;
    collectOcrResponseModel = null;

    fullNameCtrl.clear();
    phoneCtrl.clear();
    emailCtrl.clear();
    companyCtrl.clear();
    designationCtrl.clear();
    update();
  }



  /// Pick image + call OCR
  Future<void> collectOcrController() async {
    if (selectedImage == null) {
      Get.snackbar(
        "No Image",
        "Please select an image first",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      EasyLoading.show(status: "Uploading...");

      collectOcrResponseModel = await EmployeeRepo.collectOcr(
        imagePath: selectedImage!.path,
      );
      fillFromOcr();
      print("collectOcrResponseModel${collectOcrResponseModel!.toJson()}");
      Get.to(() =>  FillFormScreen());

      EasyLoading.dismiss();

      Get.snackbar(
        "OCR Success",
        "Contact scanned successfully",
        snackPosition: SnackPosition.BOTTOM,
      );

      print("OCR RESPONSE => ${collectOcrResponseModel!.toJson()}");

      update();

    } on AppException catch (e) {
      EasyLoading.dismiss();
      Get.snackbar(
        "Error",
        e.message ?? "Something went wrong",
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      EasyLoading.dismiss();
      Get.snackbar(
        "Error",
        "Unexpected error occurred",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
  Future<void> fillAFormController(
      String fullName,
      String email,
      String phone,
      String company,
      String  designation,
      String  notes,
      ) async {
    EasyLoading.show();
    try {
      Get.snackbar("Send Contacts", "Sucessfuly send the contacts");
      fillAFormResponseModel = await  EmployeeRepo.fillAForm(fullName, email, phone, company, designation, notes);
      print("fillAFormResponseModel${fillAFormResponseModel!.toJson()}");


      update();
    } on AppException catch (_) {
      // handle error
    } finally {
      EasyLoading.dismiss();
    }
    update();
  }

  Future<void> saveContactFromApi(String userId) async {
    try {
      isDownloading.value = true;

      final response = await http.get(Uri.parse(downloadUrl(userId)));

      if (response.statusCode == 200) {
        final vCard = response.body.trim();

        if (!await FlutterContacts.requestPermission()) {
          Get.snackbar("Permission", "Contacts permission denied");
          return;
        }

        final Contact contact = Contact.fromVCard(vCard);
        await contact.insert();

        Get.snackbar(
          "Success",
          "Contact saved successfully",
          snackPosition: SnackPosition.BOTTOM,
        );

        /// ✅ OPEN CONTACTS APP
        await launchUrl(Uri.parse("content://contacts/people"));
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isDownloading.value = false;
    }
  }

  logout() async {
    EasyLoading.show(status: 'Logging out...');

    try {
      // Clear stored tokens
      await PersistentStorage.write(accessToken, null);
      await PersistentStorage.write('refresh_token', null);

      // Clear user type
      await PersistentStorage.write(userTypeKey, null);

      // Set logged in false
      await PersistentStorage.write(isLoggedInKey, "false");

      // Update AuthService
      await AuthService.logout();

      // Navigate to login page and remove all previous routes
      Get.offAllNamed('/loginScreen');

    } catch (e) {
      log("Logout Error: $e");
      Get.snackbar(
        "Logout Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    EasyLoading.dismiss();
    update();
  }


}