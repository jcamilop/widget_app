import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {

  static const name = 'Profress Screen';
  
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        title: Text('progres indicators'),
      ),
      body: _ProgressView(),
    );
  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView(
  );

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 20,),
          Text('progress indicator circular'),
          SizedBox(height: 10,),
          CircularProgressIndicator(backgroundColor: Colors.blue,strokeWidth: 5,),
          SizedBox(height: 30),
          Text('progress indicator circular controlado'),

        _ControllerProgressIndicators(),

        ],
      ),
    );
  }
}
class _ControllerProgressIndicators extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Stream.periodic(Duration(milliseconds: 300),(value){
        return(value * 2) / 100;
      }).takeWhile((value) => value < 100),
      builder: (context, snapshot) {

        final progressValue = snapshot.data ?? 0;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              CircularProgressIndicator(value: progressValue, strokeWidth: 5,backgroundColor: Colors.black45,),
              SizedBox(width: 10,),
              Expanded(
                child:LinearProgressIndicator(value: progressValue, backgroundColor: Colors.green,)
                )
            ],
          ),
          );
      }
    );
  }
}