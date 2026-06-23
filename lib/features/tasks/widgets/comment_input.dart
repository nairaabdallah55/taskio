import 'package:flutter/material.dart';

class CommentInput extends StatefulWidget {
  final Function(String) onSend;

  const CommentInput({super.key, required this.onSend});

  @override
  State<CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends State<CommentInput> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Write a comment...",
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.send),
          onPressed: () {
            if (controller.text.isNotEmpty) {
              widget.onSend(controller.text);
              controller.clear();
            }
          },
        ),
      ],
    );
  }
}