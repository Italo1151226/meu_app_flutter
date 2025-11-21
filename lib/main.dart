import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE5CCFF),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(24),
          width: 300,
          decoration: BoxDecoration(
            color: Color(0xFF8A00FF),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: passController,
                decoration: InputDecoration(
                  labelText: "Senha",
                  filled: true,
                  fillColor: Colors.white,
                ),
                obscureText: true,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CalendarPage()),
                  );
                },
                child: Text("Entrar"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterPage()),
                  );
                },
                child: Text("Não tem conta? Cadastre-se"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class RegisterPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE5CCFF),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(24),
          width: 300,
          decoration: BoxDecoration(
            color: Color(0xFF8A00FF),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: passController,
                decoration: InputDecoration(
                  labelText: "Senha",
                  filled: true,
                  fillColor: Colors.white,
                ),
                obscureText: true,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cadastrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CalendarPage extends StatefulWidget {
  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime selectedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE5CCFF),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Color(0xFF8A00FF),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Selecione o dia",
                style: TextStyle(color: Colors.white, fontSize: 22),
              ),
              CalendarDatePicker(
                initialDate: DateTime.now(),
                firstDate: DateTime(2020),
                lastDate: DateTime(2030),
                onDateChanged: (day) {
                  selectedDay = day;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => TasksPage(date: selectedDay)),
                  );
                },
                child: Text("Ver tarefas"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Task {
  String title;
  bool done;

  Task({required this.title, this.done = false});
}

class TasksPage extends StatefulWidget {
  final DateTime date;

  TasksPage({required this.date});

  @override
  _TasksPageState createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  List<Task> tasks = [];

  void addTask() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text("Nova tarefa"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(hintText: "Digite a tarefa"),
          ),
          actions: [
            TextButton(
              child: Text("Cancelar"),
              onPressed: () => Navigator.pop(context),
            ),
            ElevatedButton(
              child: Text("Adicionar"),
              onPressed: () {
                setState(() {
                  tasks.add(Task(title: controller.text));
                  sortTasks();
                });
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }

  void sortTasks() {
    tasks.sort((a, b) {
      if (a.done == b.done) {
        return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      }
      return a.done ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text(
          "Dia ${widget.date.day}/${widget.date.month}/${widget.date.year}",
        ),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, i) {
          final task = tasks[i];
          return ListTile(
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.done
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            leading: Checkbox(
              value: task.done,
              onChanged: (value) {
                setState(() {
                  task.done = value!;
                  sortTasks();
                });
              },
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  tasks.removeAt(i);
                });
              },
            ),
          );
        },
      ),
    );
  }
}
