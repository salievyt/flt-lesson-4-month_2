import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io';

void main() {
  runApp(const ControlWork());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter Lesson 4'),
          // trailing: IconButton(
          //     onPressed: (){
          //       print("Click Info Button");
          //     },
          //     icon: Icon(Icons.info, color: Colors.black)
          // ),
        ),
        body: Center(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(20),
                child: TextField(
                    decoration: InputDecoration(
                      labelText: "Ваш никнейм",
                      hintText: 'GEEKS',
                      border: OutlineInputBorder(),
                      // suffixIcon: IconButton(onPressed: (){},icon: Icon(Icons.info),),
                    ),
                  onChanged: (t){
                      print(t);
                  },
                  onSubmitted: (t){
                      print("Вы отправили сообщение: $t");
                  },
                ),
              ),

            ],
          )
        ),
      ),
    );
  }
}

class EditTextTesting extends StatefulWidget {
  const EditTextTesting({super.key});

  @override
  State<EditTextTesting> createState() => _EditTextTestingState();
}

class _EditTextTestingState extends State<EditTextTesting> {

  TextEditingController _textEditingController = TextEditingController();

  void _searchByText(){
    print('Вы искали: ${_textEditingController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Lesson 4'),
        ),
        body: Center(
          child: Column(
            children: [
              Padding(padding: EdgeInsetsGeometry.all(12),
              child: TextFormField(
                keyboardType: TextInputType.number,
                controller: _textEditingController,
                  decoration: InputDecoration(
                    labelText: "Введите текст",
                    hintText: 'GEEKS',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                    ),
                    prefixIcon: Icon(Icons.person),
                    suffixIcon: Icon(
                      Icons.search,
                      color: Colors.black,
                    )
                  ),
                ),
              ),
              ElevatedButton(onPressed: _searchByText, child: Text('Поиск')),
            ]
          )
        ),
      )
    );
  }
}
class ControlWork extends StatefulWidget {
  const ControlWork({super.key});

  @override
  State<ControlWork> createState() => _ControlWorkState();
}

class _ControlWorkState extends State<ControlWork> {
  final List<String> items = [];
  final TextEditingController _textController = TextEditingController();

  void _addItem() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        items.add(_textController.text);
        _textController.clear();
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: Column(
          children: [
            const Text(
              "GLANCE",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.normal,
                letterSpacing: 2,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _textController,
                decoration: InputDecoration(
                  hintText: 'Поиск',
                  prefixIcon: const Icon(Icons.search),
                  fillColor: const Color(0xFFF5F5F5),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (value) => _addItem(),
              ),
            ),
            const Divider(color: Color(0xFFBCC5FF), thickness: 1),
            const SizedBox(height: 10),
            SizedBox(
              width: 340,
              height: 44,
              child: ElevatedButton(
                onPressed: _addItem,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD9D9D9),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Добавить в список",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(color: Color(0xFFBCC5FF), thickness: 1),
            Expanded(
              child:
              ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return ProductCard(title: items[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String title;
  const ProductCard({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFBCC5FF), width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            "https://i.pinimg.com/736x/59/64/b5/5964b5b42f28c6217c595478f1452a0a.jpg",
            width: 100,
            height: 100,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Экран: 6.1/2532x1170\nКоличество ядер: 6\nМощность блока питания: 20 Вт",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "В наличии",
                      style: TextStyle(color: Color(0xFF169B00), fontSize: 16),
                    ),
                    Spacer(),
                    Text(
                      "84 999 ₽",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}