import 'package:flutter/material.dart';

void showCreateTaskSheet(BuildContext context) {
  final titleController = TextEditingController();
  final projectController = TextEditingController();
  final dueDateController = TextEditingController();

  String priority = "Low";
  String assignee = "";

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text(
                    "New Task",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // TITLE
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: "Title",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // PROJECT
                  TextField(
                    controller: projectController,
                    decoration: const InputDecoration(
                      labelText: "Project",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // PRIORITY
                  const Text("Priority",
                      style: TextStyle(fontWeight: FontWeight.bold)),

                  const SizedBox(height: 8),

                  Row(
                    children: ["Low", "Medium", "High"].map((p) {
                      final isSelected = priority == p;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            priority = p;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.blue
                                : Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            p,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 12),

                  // DUE DATE
                  TextField(
                    controller: dueDateController,
                    decoration: const InputDecoration(
                      labelText: "Due Date",
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ASSIGNEE
                  TextField(
                    onChanged: (v) => assignee = v,
                    decoration: const InputDecoration(
                      labelText: "Assignee",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        debugPrint("Create Task: ${titleController.text}, priority: $priority, assignee: $assignee");
                        Navigator.pop(context);
                      },
                      child: const Text("Create Task"),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}