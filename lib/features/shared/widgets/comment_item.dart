import 'package:flutter/material.dart';

class CommentItem extends StatelessWidget {
  final String user;
  final String text;

  const CommentItem({
    super.key,
    required this.user,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(user),
      subtitle: Text(text),
    );
  }
}