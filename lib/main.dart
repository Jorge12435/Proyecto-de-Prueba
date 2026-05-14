import 'package:flutter/material.dart';

void main() {
  runApp(TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestor de Tareas',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController controller = TextEditingController();

  List<Map<String, dynamic>> tareas = [];

  void agregarTarea() {
    if (controller.text.isNotEmpty) {
      setState(() {
        tareas.add({'titulo': controller.text, 'completada': false});
      });

      controller.clear();
    }
  }

  void cambiarEstado(int index) {
    setState(() {
      tareas[index]['completada'] = !tareas[index]['completada'];
    });
  }

  void eliminarTarea(int index) {
    setState(() {
      tareas.removeAt(index);
    });
  }

  int tareasPendientes() {
    int contador = 0;

    for (int i = 0; i < tareas.length; i++) {
      if (tareas[i]['completada'] == false) {
        contador++;
      }
    }

    return contador;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gestor de Tareas'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'Escribe una tarea',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: agregarTarea,
                    child: Text('Agregar'),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Tareas pendientes: ${tareasPendientes()}',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: tareas.isEmpty
                  ? Center(
                      child: Text(
                        'No hay tareas registradas',
                        style: TextStyle(fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: tareas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 4,
                          margin: EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: Checkbox(
                              value: tareas[index]['completada'],
                              onChanged: (value) {
                                cambiarEstado(index);
                              },
                            ),
                            title: Text(
                              tareas[index]['titulo'],
                              style: TextStyle(
                                decoration: tareas[index]['completada']
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                eliminarTarea(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
