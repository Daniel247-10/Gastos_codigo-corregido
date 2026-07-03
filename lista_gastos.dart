import 'package:flutter/material.dart';

void main() => runApp(ExpenseApp());

class ExpenseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpenseScreen(),
    );
  }
}

// ERROR: era StatelessWidget. Como la lista de gastos va a cambiar
// (se agregan nuevos), necesitamos StatefulWidget para poder actualizar
// la pantalla cada vez que algo cambie.
class ExpenseScreen extends StatefulWidget {
  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final List<String> expenses = ['Comida: 15.50', 'Transporte: 8.00'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('💸 Mis Gastos')),
      body: Column(
        children: [
          // ERROR: el ListView estaba suelto dentro de un Column y eso
          // rompe la app. Hay que meterlo dentro de un Expanded para
          // decirle "usa el espacio que quede disponible".
          Expanded(
            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(expenses[index]),
                    trailing: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final controller = TextEditingController();
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Nuevo Gasto'),
              content: TextField(
                controller: controller,
                decoration: const InputDecoration(labelText: 'Ej: Café: 3.50'),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                FilledButton(
                  onPressed: () {
                    // ERROR: faltaba setState(). Sin esto, el gasto se
                    // agrega a la lista pero la pantalla no se entera
                    // y no lo muestra.
                    setState(() {
                      expenses.add(controller.text);
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Agregar'),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}