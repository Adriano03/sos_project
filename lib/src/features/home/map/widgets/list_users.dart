import 'package:flutter/material.dart';
import 'package:sos_project/src/features/home/map/widgets/detail_user.dart';

import '../../../../data/models/user_model.dart';

class ListUsers extends StatelessWidget {
  final List<UserModel> users;

  const ListUsers({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          const Text(
            'Pessoas na proximidade',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => DetailUser(user: user),
                      barrierDismissible: true,
                    );
                  },
                  leading: CircleAvatar(
                    child: Text(user.name[0].toUpperCase()),
                  ),
                  title: Text(user.name),
                  trailing: Text(user.distance < 1000
                      ? '${user.distance.toStringAsFixed(2)} m'
                      : '${(user.distance / 1000).toStringAsFixed(2)} km'),
                );
              },
              separatorBuilder: (context, index) => const Divider(),
            ),
          ),
        ],
      ),
    );
  }
}
