import 'package:flutter/material.dart';

import '../../../../data/models/user_model.dart';

class DetailUser extends StatelessWidget {
  final UserModel user;
  const DetailUser({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        user.name,
        style: const TextStyle(fontSize: 20),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: user.members
            .map(
              (member) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    member.type,
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    member.amount.toString(),
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
            .toList(),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Fechar'),
        ),
      ],
      actionsAlignment: MainAxisAlignment.center,
    );
  }
}
