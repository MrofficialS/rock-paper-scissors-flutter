import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}



class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var yousel = "yet to select";
  var oppsel = "yet to select";
  var youscore = 0;
  var oppscore = 0;
  var opti = ["Rock", "Paper", "Scissors"];
  var ress = "";
  bool gameon = true;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
          appBar: AppBar(
            title: const Text("ROCK x PAPER x SCISSORS"),
            centerTitle: true,
            backgroundColor: Colors.red,
            elevation: 15.0,
          ),
          body: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.grey,
              child: Center(
                child: SizedBox(
                    width: 450,
                    height: double.infinity,
                    child: Center(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: const Text("YOUR SCORE ",style:TextStyle(fontSize: 24.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('$youscore',style:TextStyle(fontSize: 24.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: const Text("BOT SCORE ",style:TextStyle(fontSize: 24.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('$oppscore',style:TextStyle(fontSize: 24.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: const Text("YOUR SELECTION :",style:TextStyle(fontSize: 19.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('$yousel',style:TextStyle(fontSize: 19.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: const Text("OPPONENT SELECTION :",style:TextStyle(fontSize: 19.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text('$oppsel',style:TextStyle(fontSize: 19.0)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(11.0),
                            child: ElevatedButton(
                              onPressed: gameon
                                  ? () {
                                      var oo = Random();
                                      setState(() {
                                        yousel = "Rock";
                                        oppsel = opti[oo.nextInt(3)];
                                      });
                                      if (oppsel == "Scissors") {
                                        setState(() {
                                          youscore += 1;
                                        });
                                      }
                                      if (oppsel == "Paper") {
                                        setState(() {
                                          oppscore += 1;
                                        });
                                      }
                                      if (youscore == 5) {
                                        setState(() {
                                          ress = "YOU WON";
                                          gameon = false;
                                        });
                                      }
                                      if (oppscore == 5) {
                                        setState(() {
                                          ress = "BOT WON";
                                          gameon = false;
                                        });
                                      }
                                    }
                                  : null,
                              child: Text("    ROCK    ",style:TextStyle(fontSize: 30.0)),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.grey),

                                  
                            ),
                          ),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                onPressed: gameon
                                    ? () {
                                        var ooo = Random();
                                        setState(() {
                                          yousel = "Scissors";
                                          oppsel = opti[ooo.nextInt(3)];
                                        });
                                        if (oppsel == "Rock") {
                                          setState(() {
                                            oppscore += 1;
                                          });
                                        }
                                        if (oppsel == "Paper") {
                                          setState(() {
                                            youscore += 1;
                                          });
                                        }
                                        if (youscore == 5) {
                                          setState(() {
                                            ress = "YOU WON";
                                            gameon = false;
                                          });
                                        }
                                        if (oppscore == 5) {
                                          setState(() {
                                            ress = "BOT WON";
                                            gameon = false;
                                          });
                                        }
                                      }
                                    : null,
                                child: Text("SCISSORS",style:TextStyle(fontSize: 30.0)),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.grey),
                              )),
                          Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                onPressed: gameon
                                    ? () {
                                        var oooo = Random();
                                        setState(() {
                                          yousel = "Paper";
                                          oppsel = opti[oooo.nextInt(3)];
                                        });
                                        if (oppsel == "Rock") {
                                          setState(() {
                                            youscore += 1;
                                          });
                                        }
                                        if (oppsel == "Scissors") {
                                          setState(() {
                                            oppscore += 1;
                                          });
                                        }
                                        if (youscore == 5) {
                                          setState(() {
                                            ress = "YOU WON";
                                            gameon = false;
                                          });
                                        }
                                        if (oppscore == 5) {
                                          setState(() {
                                            ress = "BOT WON";
                                            gameon = false;
                                          });
                                        }
                                      }
                                    : null,
                                child: Text("   PAPER   ",style:TextStyle(fontSize: 30.0)),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.grey),
                              )),
                          Padding(
                            padding: const EdgeInsets.all(21.0),
                            child: Text("RESULT : $ress",style:TextStyle(fontSize: 20.0)),
                          )
                        ],
                      ),
                    )),
              ))),debugShowCheckedModeBanner: false,);
  }
}
