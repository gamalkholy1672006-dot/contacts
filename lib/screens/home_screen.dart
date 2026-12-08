
import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../models/contact_model.dart';
import '../widgets/add_contact_bottom_sheet.dart';
import '../widgets/custom_floating_action_button.dart';
import '../widgets/empty_users.dart';
import '../widgets/screen_contacts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ContactModel> contacts = [];

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Image.asset(AppImages.logo),
        ),
        leadingWidth: size.width * 0.3,
      ),
      body: contacts.isEmpty
          ? const EmptyUsers()
          : ScreenContacts(contacts: contacts),
      floatingActionButton: CustomFloatingActionButton(
          deleteContact: deleteContact,
          isAddButtonVisible: contacts.length<6,
          isDeleteButtonVisible: contacts.isNotEmpty,
          showAddContact: showContactBottomSheet),
    );
  }

  void showContactBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddContactBottomSheet(
        contacts: contacts,
        onContactAdded: () {
          setState(() {});
        },
      ),
    );
  }

  void deleteContactByIndex(int index) {
    contacts.removeAt(index);
    setState(() {});
  }
  void deleteContact(){
    contacts.removeLast();
    setState(() {});
  }
}
