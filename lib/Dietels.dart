import 'package:flutter/material.dart';

import 'Data/DataProviders.dart';

class PostDietiels extends StatefulWidget {
  const PostDietiels({super.key, this.id});
  final int? id;

  @override
  State<PostDietiels> createState() => _PostDietielsState();
}

class _PostDietielsState extends State<PostDietiels> {
  DataProviders dataProviders = DataProviders();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: FutureBuilder(
            future: dataProviders.get_Post_ID(widget.id!),
            builder: (context, snapshot) {
              return snapshot.hasData
                  ? Column(
                      children: [
                        Text(snapshot.data!.title!),
                        Container(
                          color: Colors.cyan,
                          width: double.infinity,
                          height: 300,
                          child: Text(snapshot.data!.body!),
                        ),
                        Text(snapshot.data!.userId.toString()!)
                      ],
                    )
                  : Center(
                      child: CircularProgressIndicator(),
                    );
            }),
      ),
    );
  }
}
