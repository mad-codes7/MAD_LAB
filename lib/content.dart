import 'package:flutter/material.dart';
import 'package:login_register/configurations.dart';

class Content extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ContentState();
  }
}

class ContentState extends State<Content> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Content"),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: Configurations.attendance.length,
          itemBuilder: (context, count) {
            String date = Configurations.attendance[count][0].toString();
            bool pamarker = Configurations.attendance[count][1] == 0 ? false : true;
            return InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("Edit Attendance"),
                      content: Text("Do you want to change attendance for $date?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () {
                            setState(() {
                              Configurations.attendance[count][1] =
                                  Configurations.attendance[count][1] == 1 ? 0 : 1;
                            });
                            Navigator.pop(context);
                          },
                          child: Text("Confirm"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Container(
                margin: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(date, style: TextStyle(fontSize: 20)),
                    CircleAvatar(
                      backgroundColor: pamarker ? Colors.green : Colors.red,
                      child: Text(
                        pamarker ? "P" : "A",
                        style: pamarker ? null : TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
