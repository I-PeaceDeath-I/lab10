
import 'package:flutter/material.dart';
import 'package:lab10/widgets/start_page.dart';

class SecondPage extends StatelessWidget{
  final String text;
  final double fontsize;
  const SecondPage({super.key, required this.text, required this.fontsize});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Text Previewer"), centerTitle: true ,backgroundColor: Colors.purpleAccent,),

        body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(
                child:  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      Text(
                          text,
                          style: TextStyle(fontSize: fontsize)
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              foregroundColor: Colors.white,

                            ),
                            onPressed: () {
                              Navigator.pop(context, 'ok');
                            },
                            child: const Text("Ok"),
                          ),
                          SizedBox(width: 20,),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context, 'cancel');
                            },
                            child: const Text("Cancel"),
                          ),
                        ],
                      ),
                    ]
                )
            )
        )
    )
    ;
  }
}

