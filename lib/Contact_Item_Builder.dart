import 'package:contact_app/Contacts.dart';
import 'package:contact_app/my_contacts_list.dart';
import 'package:flutter/material.dart';

class ContactItemBuilder extends StatelessWidget {
  Contact myContact;
  int index;
  void Function(int) onTap;
  ContactItemBuilder({
    required this.myContact,
    required this.index,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: .antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: .bottomLeft,
              children: [
                (myContact.userPhoto != null)
                    ? Container(
                        height: .infinity,
                        width: .infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Image.file(myContact.userPhoto!, fit: .cover),
                      )
                    : Container(
                        width: .infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Image.asset(
                          'assets/images/defult_Contact_photo.png',
                          fit: .fill,
                        ),
                      ),
                Container(
                  padding: EdgeInsets.all(8),
                  margin: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    myContact.userName,
                    style: TextStyle(fontSize: 11, fontWeight: .w500),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: EdgeInsets.all(12),
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Icon(Icons.mail_rounded, color: Colors.black),
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Container(
                          constraints: BoxConstraints(maxWidth: 120),
                          child: Text(
                            myContact.userGmail,
                            style: TextStyle(fontSize: 12, fontWeight: .w500),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.phone_in_talk_rounded, color: Colors.black),
                      Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: Container(
                          constraints: BoxConstraints(maxWidth: 120),
                          child: Text(
                            myContact.userNumber,
                            style: TextStyle(fontSize: 12, fontWeight: .w500),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        onTap(index);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF3B3B),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.delete, size: 14),
                      label: const Text(
                        'Delete',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
