import 'package:flutter/material.dart';

// POO - Programação Orientada a Objetos

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp (
      debugShowCheckedModeBanner: false,
      title: 'To Do MinimaList',
      //identidade visual
      theme: ThemeData(
        useMaterial3: true,

      //esquema de cores
      colorScheme: ColorScheme.fromSeed(
        seedColor: Color.fromARGB(255, 234, 0, 255),
        brightness: Brightness.light,
      ),

      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: Color.fromARGB(255, 234, 0, 255),
        foregroundColor: Color.fromARGB(255, 253, 228, 255),
        titleTextStyle: TextStyle(
          fontFamily: 'Helvetica',
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 253, 228, 255),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      ),
    ),
    home: const TarefaScreen(),
    );
  }
}


class Tarefa {
  String id;
  String titulo;
  bool concluida;

  Tarefa ({
    required this.id,
    required this.titulo, 
    this.concluida = false
  });

} // Tarefa

class TarefaScreen extends StatefulWidget {
  const TarefaScreen({super.key});
  @override
  State<TarefaScreen> createState() => _TarefaScreen();
}


class _TarefaScreen extends State<TarefaScreen> {

  static const Color corPrimaria = Color.fromARGB(255, 234, 0, 255);
  static const Color corTextoFundo = Color.fromARGB(255, 253, 228, 255);
  static const Color corTextoPrincipal = Color.fromARGB(255, 177, 0, 189);
  static const Color corTextoPrincipal2 = Color.fromARGB(255, 115, 11, 123);
  static const Color corPreto = Color.fromARGB(255, 0, 0, 0);



  final List<Tarefa> _tarefas = [
    Tarefa(id: '1', titulo: 'Comprar pão, leite e ovo'),
    Tarefa(id: '2', titulo: 'Responder e-mails do trabalho', concluida:true),
    Tarefa(id: '3', titulo: 'Academia às 18h'),
  ];

  final  TextEditingController _controller = TextEditingController();

  // um painel que aparece encima da tela principal
  void _abrirBottomSheet(){
    showModalBottomSheet (
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context){
        return Padding(
          padding: EdgeInsetsGeometry.only(
            left: 24,
            right: 24,
            top: 24,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: corTextoPrincipal2,
                    borderRadius: BorderRadius.circular(2),
                  ),
                )
              ),
              Text(
                'Nova Tarefa',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: corTextoPrincipal,
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: 'O que precisa ser feito?',
                  filled: true,
                  fillColor: corTextoFundo,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: corPrimaria,
                      width: 2,
                    ),
                  ),
                ),
                onSubmitted: (_) => _adicionarTarefa(),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: _adicionarTarefa,
                style: ElevatedButton.styleFrom(
                  backgroundColor: corPrimaria,
                  foregroundColor: corTextoFundo,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  ),
                ),
                child: const Text(
                  'Adicionar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ]
          ),
        );
      }
    );
  }

  void _adicionarTarefa() {
    final texto = _controller.text.trim();
    if(texto.isEmpty) return;

    setState( () {
      _tarefas.add(Tarefa(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        titulo: texto,
      ));
    });
    _controller.clear();
    Navigator.pop(context);
  }

  void _alternarStatus(String id) {
    setState(() {
      final tarefa = _tarefas.firstWhere((t) => t.id == id);
      tarefa.concluida = !tarefa.concluida;
    });
  }

  void _deletarTarefa(String id) {
    final index = _tarefas.indexWhere((t) => t.id == id);
    final tarefaRemovida = _tarefas[index];

    setState(() => _tarefas.removeAt(index));
  }

  //TODA CLASSE QUE TENHA UM STATELESS OU STATEFUL WIDGET
  //PRECISA TER UM Widget build(BuildContext)
  // A ESTRUTURA VÍSIVEL DA NOSSA PÁGINA
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // POR AQUI PODEMOS DEFINIR ALGUMAS CARACTERÍSTICAS, COMO:
      //cor de fundo do app, tamanho da fonte, cores das letras,
      backgroundColor: corTextoFundo, 

      // QUASE TODOS OS ELEMENTOS
      // APPBAR - FUNCIONA COMO UM HEADER
      appBar: AppBar(
      title: Text('To Do MinimaList'),        
        actions: [
          Padding(
            padding: const EdgeInsetsGeometry.only(right: 16.0),
            child: Center(
              child: Text(
                '${_tarefas.where((t)=> !t.concluida).length} pendentes',
                style: const TextStyle(
                  color: Color.fromARGB(255, 253, 228, 255),
                  fontSize: 13,
                ),
              )
            ),
          )
        ],
      ),
      // BODY
      body: ListView.builder(
        padding: const EdgeInsetsGeometry.only(top: 12.0, bottom: 80.0),
        itemCount: _tarefas.length,
        itemBuilder: (context, index) {
          final tarefa = _tarefas[index];
          // Aqui se encontra o método para gesticular e o celular entender
          return Dismissible(
            key: UniqueKey(),
            direction: DismissDirection.endToStart,

            onDismissed: (_) => _deletarTarefa(tarefa.id),
            child: Card(
              child: GestureDetector(
                
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              leading: Checkbox(
                value: tarefa.concluida,
                activeColor: corPrimaria,
                shape: BeveledRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(4)
                ),
                onChanged: (_) => _alternarStatus(tarefa.id)
              ),
              title: Text (
                tarefa.titulo,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  decoration: tarefa.concluida ? TextDecoration.lineThrough: TextDecoration.none,
                  color: tarefa.concluida ? corTextoPrincipal2 : corTextoPrincipal,
                )
              ),
              subtitle: Text(
                tarefa.concluida ? 'Concluído' : 'Pendente',
                style: TextStyle(color: corPreto)
              )
            ),
          ),
          ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirBottomSheet, 
        backgroundColor: corPrimaria,
        foregroundColor: corTextoFundo,
        icon: const Icon(Icons.add),
        label: const Text('Nova Tarefa'),
      ),
    );
  }
}