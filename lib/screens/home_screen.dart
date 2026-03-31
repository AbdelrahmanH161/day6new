
import 'package:day6/data/api/api_client_demo.dart';
import 'package:day6/data/models/todo_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// import 'package:http/http.dart' as http;
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Todo> todoList = [];
  bool isloading = true;
  ApiClient _apiClient = ApiClient();
  TextEditingController todoTextController = TextEditingController();

  void getdata() async {
    try {
      var res = await _apiClient.getData('/todos');
      if (res.statusCode == 200) {
        TodoResponse todoResponse = TodoResponse.fromJson(res.data) ;
        todoList = todoResponse.todos;
        isloading = false;
        setState(() {});
      } else {
        isloading = false;
        todoList = [];
        setState(() {});
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      isloading = false;
      todoList = [];
      setState(() {});
    }
  }

  void postdate() async {
    // try {
    //   Todo newtodo = Todo(
    //     id: 0,
    //     todo: todoTextController.text,
    //     completed: false,
    //     userId: 5,
    //   );
    //   var res = await _apiClient.post(
    //     endpoint: '/todos/add',
    //     header: {'Content-Type': 'application/json'},
    //     body: {"todo": todoTextController.text, "userId": "5"},
    //   );
    //   print(res.statusCode);
    //   print(res.body);
    //   if (res.statusCode == 200 || res.statusCode == 201) {
    //     print('add done');
    //     isloading = true;
    //     setState(() {});
    //     getdata();
    //   } else {
    //     print('error on add');
    //   }
    // } catch (e) {
    //   print('error on add $e');
    // }
  }

  void putdate(int id, bool completed) async {
    // try {
    //   var res = await _apiClient.putData(
    //     endpoint: '/todos/$id',
    //     header: {'Content-Type': 'application/json'},
    //     body: {"completed": "${!completed}"},
    //   );
    //   print(res.statusCode);
    //   print(res.body);
    //   if (res.statusCode == 200 || res.statusCode == 201) {
    //     // print('update done');
    //     // isloading = true;
    //     // setState(() {});
    //     // getdata();
    //   } else {
    //     print('error on update');
    //   }
    // } catch (e) {
    //   print('error on update $e');
    // }
  }

  @override
  void initState() {
    getdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('home page')),
      body: isloading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Row(
                    crossAxisAlignment: .end,
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: todoTextController,
                          keyboardType: .text,
                          decoration: InputDecoration(
                            label: Text("todo"),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: InkWell(
                          onTap: () {
                            if (todoTextController.text.isEmpty) {
                            } else {
                              postdate();
                            }
                          },
                          child: Container(
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: .circular(10),
                            ),
                            child: Center(child: Text('add')),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Text("todo List ${todoList.length}"),
                todoList.length == 0
                    ? Center(child: Text('empty tod list'))
                    : Expanded(
                        child: ListView.builder(
                          itemCount: todoList.length,
                          itemBuilder: (context, index) => ListTile(
                            title: Text(todoList[index].todo),
                            leading: IconButton(
                              onPressed: () {
                                putdate(
                                  todoList[index].id,
                                  todoList[index].completed,
                                );

                                todoList[index].completed =
                                    !todoList[index].completed;

                                setState(() {});
                              },
                              icon: Icon(
                                todoList[index].completed
                                    ? Icons.check
                                    : Icons.close,

                                color: todoList[index].completed
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ),
                        ),
                      ),
              ],
            ),
    );
  }
}
