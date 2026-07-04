import 'dart:io';

import 'package:contact_app/Contact_Item_Builder.dart';
import 'package:contact_app/Contacts.dart';
import 'package:contact_app/add_Contacts_tap.dart';
import 'package:contact_app/defult_body.dart';
import 'package:contact_app/my_contacts_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreen extends StatefulWidget {
  static const routName = '/HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFF29384D),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        title: SvgPicture.asset('assets/images/route_logo_no_bg.svg'),
      ),
      body: MyContactsList.myContacts.isEmpty
          ? DefultBody()
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: MediaQuery.sizeOf(context).height * .40,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) => ContactItemBuilder(
                  myContact: MyContactsList.myContacts[index],
                  index: index,
                  onTap: onContactCardTap,
                ),
                itemCount: MyContactsList.myContacts.length,
              ),
            ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        children: [
          if (MyContactsList.myContacts.isNotEmpty)
            FloatingActionButton(
              foregroundColor: Color(0xFFFFFFFF),
              backgroundColor: Color(0xFFF93E3E),
              onPressed: () {
                MyContactsList.myContacts.removeLast();
                setState(() {});
              },
              child: Icon(Icons.delete),
            ),
          SizedBox(height: 12),
          if (MyContactsList.myContacts.length < 6)
            FloatingActionButton(
              backgroundColor: Color(0xFFFFF1D4),
              foregroundColor: Colors.black,
              onPressed: () {
                setState(() {
                  showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: Color(0xFF29384D),
                    context: context,
                    builder: (_) {
                      return AddContactsTap(onContactFormTap);
                    },
                  );
                });
              },
              child: Icon(Icons.add),
            ),
        ],
      ),
    );
  }

  void onContactCardTap(int index) {
    MyContactsList.myContacts.removeAt(index);
    setState(() {});
  }

  void onContactFormTap(String name, String gmail, String number, File? image) {
    MyContactsList.myContacts.add(
      Contact(
        userName: name,
        userGmail: gmail,
        userNumber: number,
        userPhoto: image,
      ),
    );
    setState(() {});
  }
}
