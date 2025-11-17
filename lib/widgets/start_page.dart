import 'package:flutter/material.dart';
import 'package:lab10/widgets/second_page.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => StartPageState();
}

class StartPageState extends State<StartPage> {
  double _fontSize = 1;
  String _text = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Text Previewer"),
        centerTitle: true ,backgroundColor:
      Colors.purpleAccent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            TextFormField(
              decoration: const InputDecoration(
                labelText: "Text",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _text = value;
                });
              },
            ),
            Row(
                children: [
                  SizedBox(

                    width:  MediaQuery.of(context).size.width / 5,
                    child: Text(
                      'Font Size: $_fontSize',
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width/1.6,
                    child: Slider(value: _fontSize,
                        max: 101,
                        min: 1,
                        onChanged: (double value){
                          setState(() {
                            _fontSize = value.roundToDouble();
                          });
                        }),)
                ]
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,

                ),
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SecondPage(
                      text: _text,
                      fontsize: _fontSize,
                    ),
                  ),
                );
                String message;
                if (result == 'ok') {
                  message = 'Cool!';
                } else if (result == 'cancel') {
                  message = "Let's try something else";
                } else {
                  message = "Don't know what to say";
                }
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Image.network(
                      'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090',
                      width: 40,
                      height: 40,
                    ),
                    content: Text(message,
                      textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20),),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("OK"),
                      )
                    ],
                  ),
                );
              },
              child: const Text("Preview"),
            ),
          ],
        ),
      ),
    );
  }
}
