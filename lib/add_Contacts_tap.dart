import 'dart:io';

import 'package:contact_app/Contacts.dart';
import 'package:contact_app/my_contacts_list.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class AddContactsTap extends StatefulWidget {
  void Function(String name, String gmail, String number, File? image) onTap;
  AddContactsTap(this.onTap);
  @override
  State<AddContactsTap> createState() => _AddContactsTapState();
}

class _AddContactsTapState extends State<AddContactsTap> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  String name = 'User Name';

  String gmail = 'example@email.com';

  String number = '+200000000000';

  File? image;
  _AddContactsTapState();

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'please enter the name';
    }
    if (value.trim().length < 3) {
      return 'at least 3 Charcters';
    }
    return null;
  }

  String? _validateGmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'please enter gmail';
    }
    final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,4}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'invalid gmail format';
    }
    return null;
  }

  String? _validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'please enter number';
    }
    final phoneRegex = RegExp(r'^\+?[0-9]{10,14}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'invalid phone number format';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        height: MediaQuery.sizeOf(context).height * .52,
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisAlignment: .spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        pickImage();
                        setState(() {});
                      },
                      child: Container(
                        constraints: BoxConstraints(
                          maxHeight: 124,
                          maxWidth: 124,
                        ),
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            style: BorderStyle.solid,
                            color: Colors.white,
                          ),
                        ),
                        child: image == null
                            ? Lottie.asset(
                                'assets/lotiie/image_picker.json',
                                animate: true,
                                repeat: false,
                              )
                            : Image.file(image!, fit: .cover),
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            name,
                            style: TextStyle(
                              color: Color(0xFFFFF1D4),
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                          Divider(
                            thickness: 1,
                            endIndent: 15,
                            color: Color(0xFFFFF1D4),
                          ),
                          Text(
                            gmail,
                            style: TextStyle(
                              color: Color(0xFFFFF1D4),
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                          Divider(
                            thickness: 1.1,
                            endIndent: 15,
                            color: Color(0xFFFFF1D4),
                          ),
                          Text(
                            number,
                            style: TextStyle(
                              color: Color(0xFFFFF1D4),
                              fontSize: 16,
                              fontWeight: .w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 12.0,
                  right: 12.0,
                  bottom: 8,
                ),
                child: TextFormField(
                  onChanged: (value) {
                    setState(() {
                      name = value;
                    });
                  },
                  validator: _validateName,
                  cursorColor: Colors.white,
                  style: TextStyle(color: Color(0xFFFFF1D4)),
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        style: .solid,
                        color: Color(0xFFFFF1D4),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.redAccent),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.redAccent, width: 2),
                    ),
                    errorStyle: TextStyle(color: Colors.redAccent),
                    hint: Text(
                      'Enter User Name ',
                      style: TextStyle(
                        color: Color(0xFFFFF1D4),
                        fontSize: 16,
                        fontWeight: .w400,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        style: BorderStyle.solid,
                        color: Color(0xFFFFF1D4),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 12.0,
                  right: 12.0,
                  bottom: 8,
                ),
                child: TextFormField(
                  onChanged: (value) {
                    setState(() {
                      gmail = value;
                    });
                  },
                  validator: _validateGmail,
                  keyboardType: TextInputType.emailAddress,
                  cursorColor: Colors.white,
                  style: TextStyle(color: Color(0xFFFFF1D4)),
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        style: .solid,
                        color: Color(0xFFFFF1D4),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.redAccent),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.redAccent, width: 2),
                    ),
                    errorStyle: TextStyle(color: Colors.redAccent),
                    hint: Text(
                      'Enter gmail',
                      style: TextStyle(
                        color: Color(0xFFFFF1D4),
                        fontSize: 16,
                        fontWeight: .w400,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        style: BorderStyle.solid,
                        color: Color(0xFFFFF1D4),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 12.0,
                  right: 12.0,
                  bottom: 8,
                ),
                child: TextFormField(
                  onChanged: (value) {
                    setState(() {
                      number = value;
                    });
                  },
                  validator: _validateNumber,
                  keyboardType: TextInputType.phone,
                  cursorColor: Colors.white,
                  style: TextStyle(color: Color(0xFFFFF1D4)),
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        style: .solid,
                        color: Color(0xFFFFF1D4),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.redAccent),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.redAccent, width: 2),
                    ),
                    errorStyle: TextStyle(color: Colors.redAccent),
                    hint: Text(
                      'Enter number',
                      style: TextStyle(
                        color: Color(0xFFFFF1D4),
                        fontSize: 16,
                        fontWeight: .w400,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        style: BorderStyle.solid,
                        color: Color(0xFFFFF1D4),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 12),
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFFF1D4),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(16),
                    ),
                  ),
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      widget.onTap(name, gmail, number, image);
                      Navigator.of(context).pop();
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    child: Text('Enter user'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  final ImagePicker picker = ImagePicker();
  Future<void> pickImage() async {
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
      });
    }
  }
}
