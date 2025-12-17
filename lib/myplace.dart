import 'package:flutter/material.dart';

class Mypalce extends StatelessWidget {
  const Mypalce({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }
    Widget myBody(){
      return Column(
        children: [
          block1(),
          block2(),
          block3(),
          block4(),
        ],
      );
    }
    Widget block1(){
      var src = "https://images.unsplash.com/photo-1559586616-361e18714958?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
      return Image.network(src);
    }
    Widget block2(){
      return Padding(
        padding: const EdgeInsets.all(25.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            
            Column(
              crossAxisAlignment:CrossAxisAlignment.start,
               children: [Text("Hoang mạc Sahara",style:TextStyle( fontWeight: FontWeight.bold, fontSize: 41) ), Text("Phía Bắc Châu Phi",style: TextStyle(color: Colors.grey),)]),
            Row(children: [Icon(Icons.star),Text("41")]),]
            ),
      );
    }
    Widget block3(){
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
        Column(children: [Icon(Icons.phone,color: Colors.blue),Text("Call")]),
        Column(children: [Icon(Icons.directions,color: Colors.blue),Text("Route")]),
        Column(children: [Icon(Icons.share,color: Colors.blue),Text("Share")])
        ],
      );
    }
    Widget block4(){
      var str = "Sahara là sa mạc lớn nhất trên Trái Đất, là hoang mạc lớn thứ 3 trên Trái Đất, với diện tích hơn 9.000.000 km², xấp xỉ diện tích của Hoa Kỳ và Trung Quốc. Sahara ở phía bắc châu Phi và có tới 2,5 triệu năm tuổi.";
      return Padding(padding: const EdgeInsets.all(25), child: Text(str));
    }
}