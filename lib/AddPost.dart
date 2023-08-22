import 'package:apisapp/Data/model/Posts.dart';
import 'package:flutter/material.dart';

import 'Data/DataProviders.dart';

class AddPost extends StatefulWidget {
  const AddPost({super.key, this.id});
  final int? id;

  @override
  State<AddPost> createState() => _AddPostState();
}

class _AddPostState extends State<AddPost> {
  DataProviders dataProviders = DataProviders();
  GlobalKey _formkey = GlobalKey<FormState>();
  TextEditingController bodycontr = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController uid = TextEditingController();
  TextEditingController id = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
          child: Form(
              key: _formkey,
              child: Column(
                children: [
                  TextFormField(
                    controller: bodycontr,
                    decoration: InputDecoration(hintText: 'body'),
                  ),
                  TextFormField(
                    controller: title,
                    decoration: InputDecoration(hintText: 'title'),
                  ),
                  TextFormField(
                    controller: uid,
                    decoration: InputDecoration(hintText: 'User Id'),
                  ),
                  TextFormField(
                    controller: id,
                    decoration: InputDecoration(hintText: 'id'),
                  ),
                  ElevatedButton(
                      onPressed: () async {
                        dataProviders.add_post(Posts(
                            body: bodycontr.text.trim(),
                            id: int.parse(id.text.trim()),
                            title: title.text.trim(),
                            userId: int.parse(uid.text.trim())));
                      },
                      child: Text("send"))
                ],
              ))),
    );
  }
}
