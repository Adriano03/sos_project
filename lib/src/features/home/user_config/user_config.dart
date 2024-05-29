import 'package:asyncstate/asyncstate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/data/models/member_model.dart';
import 'package:sos_project/src/data/models/user_model.dart';
import 'package:sos_project/src/features/home/user_config/cubit/user_cubit.dart';

class UserConfig extends StatefulWidget {
  final UserModel user;
  const UserConfig({super.key, required this.user});

  @override
  State<UserConfig> createState() => _UserConfigState();
}

class _UserConfigState extends State<UserConfig> {
  final nameEC = TextEditingController();

  @override
  void initState() {
    nameEC.text = widget.user.name;

    super.initState();
  }

  @override
  void dispose() {
    nameEC.dispose();
    super.dispose();
  }

  void increment({required MemberModel member}) {
    setState(() {
      final index = widget.user.members.indexWhere((element) => element == member);
      if (index != -1) {
        widget.user.members[index] = member.copyWith(amount: member.amount + 1);
      }
    });
  }

  void decrement({required MemberModel member}) {
    if (member.amount <= 0) return;

    setState(() {
      final index = widget.user.members.indexWhere((element) => element == member);
      if (index != -1) {
        widget.user.members[index] = member.copyWith(amount: member.amount - 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text('Conte sobre sua família'),
            const SizedBox(height: 12),
            TextFormField(
              controller: nameEC,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            ...widget.user.members.map(
              (member) => Row(
                children: [
                  Expanded(child: Text(member.type)),
                  IconButton(onPressed: () => decrement(member: member), icon: const Icon(Icons.remove)),
                  Text(member.amount.toString()),
                  IconButton(onPressed: () => increment(member: member), icon: const Icon(Icons.add)),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                context.get<UserCubit>().save(widget.user.copyWith(name: nameEC.text)).asyncLoader();
              },
              child: const Text('SALVAR'),
            ),
          ],
        ),
      ),
    );
  }
}
