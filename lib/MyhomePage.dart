import 'package:apisapp/Data/DataProviders.dart';
import 'package:apisapp/Dietels.dart';
import 'package:apisapp/Update_put.dart';
import 'package:apisapp/update_With_patch.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

import 'AddPost.dart';
import 'Data/model/Posts.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  DataProviders dataProviders = DataProviders();
  List<Posts> posts = [];
  getposts() async {
    posts = await dataProviders.get_Posts();
    setState(() {});
  }

  @override
  void initState() {
    getposts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) => AddPost(),
          ));
        }),
        appBar: AppBar(),
        body: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.9,
          child: posts.isNotEmpty
              ? RefreshIndicator(
                  onRefresh: () async {
                    setState(() {});
                  },
                  child: ListView.builder(
                    itemCount: posts.length,
                    itemBuilder: (context, index) => Dismissible(
                      key: UniqueKey(),
                      onDismissed: (direction) {
                        if (direction == DismissDirection.endToStart) {
                          DataProviders().delete(posts![index].id);
                          posts.remove(posts.firstWhere(
                              (element) => element.id == posts![index].id));
                          print(posts.length);
                          print('left to right');
                        } else {
                          print("r to l");
                        }
                      },
                      background: Container(
                          color: Colors.red,
                          child: Icon(
                            Icons.delete,
                            color: Colors.white,
                          )),
                      child: ListTile(
                        onLongPress: () =>
                            Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => UpdatePatch(),
                        )),
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PostDietiels(id: 101),
                              ));
                        },
                        title: Text(posts![index].body!),
                        subtitle: Text(posts![index].title!),
                        leading: CircleAvatar(
                            child: Text(posts![index].id!.toString())),
                        trailing: Text(posts![index].userId!.toString()),
                      ),
                    ),
                  ),
                )
              : Center(child: const CircularProgressIndicator()),
        ));
  }
}
