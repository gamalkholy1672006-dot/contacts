import 'package:contact/models/contact_model.dart';
import 'package:flutter/material.dart';

import 'contact_card.dart';

class ScreenContacts extends StatelessWidget {
  List<ContactModel> contacts;

  ScreenContacts({
    super.key,
    required this.contacts,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
      child: Column(
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 8,
                childAspectRatio: 0.55,
              ),
              itemBuilder: (context, index) {
                return ContactCard(
                  contact: contacts[index],
                );
              },
              itemCount: contacts.length,
            ),
          ),
        ],
      ),
    );
  }
}
