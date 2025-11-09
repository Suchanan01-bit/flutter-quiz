import 'package:flutter/material.dart';

class AnswerTicket extends StatelessWidget{
  const AnswerTicket({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('concert flutter'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 180,
          decoration: BoxDecoration(
            color: Colors.lightBlue.shade100, 
            borderRadius: BorderRadius.circular(25), 
          ),
          child: Row(
            children: <Widget>[
              
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, 
                    mainAxisAlignment: MainAxisAlignment.center, 
                    children: const <Widget>[
                      Text(
                        'Flutter Live',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text('Band: The Widgets'),
                      Text('Date: 8 NOV 2025'),
                      Text('Gate: 7'),
                    ],
                  ),
                ),
              ),

             
              Expanded(
                flex: 1,
                child: Container(
                  
                  decoration: BoxDecoration(
                    color: Colors.grey.shade600, 
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    ),
                  ),
                  child: Center(
                    
                    child: Icon(
                      Icons.qr_code,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
     
    );
  }
}


class ConcertTicketStack extends StatelessWidget {
  const ConcertTicketStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 180,
        decoration: BoxDecoration(
          color: Colors.blueGrey.shade100,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: <Widget>[
            
            Row(
              children: <Widget>[
                
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const <Widget>[
                        Text(
                          'Flutter Live',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        Text('Band: The Widgets'),
                        Text('Date: 8 NOV 2025'),
                        Text('Gate: 7'),
                      ],
                    ),
                  ),
                ),
                
                Expanded(
                  flex: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade600,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.qr_code,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ],
            ),
           
            Positioned(
              top: 0,
              bottom: 0,
              left: 210, 
              child: Container(
                width: 10, 
                alignment: Alignment.center,
                child: const Icon(Icons.more_vert,
                    color: Colors.white), 
            ),
            ),
          ],
        ),
      ),
    );
  }
}
