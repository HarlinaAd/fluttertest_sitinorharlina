import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _title = 'Welcome to the App';
  final TextEditingController _controller = TextEditingController();
  final List<String> _greetings = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _title,
          style: const TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0.0,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Centered image
          Center(
            child: Image.network(
              'https://upload.wikimedia.org/wikipedia/ms/1/1d/LogoUTeM-2016.jpg',
              width: 150,
            ),
          ),
          const SizedBox(height: 30),

          // Button to change greeting
          ElevatedButton(
            onPressed: () {
              setState(() {
                _title = 'Hello, Heroes!';
              });
            },
            child: const Text("Change Greeting"),
          ),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter a greeting',
              ),
            ),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              if (_controller.text.trim().isNotEmpty) {
                setState(() {
                  _greetings.add(_controller.text.trim());
                  _controller.clear();
                });
              }
            },
            child: const Text("Add Greeting"),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: _greetings.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_greetings[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _greetings.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
