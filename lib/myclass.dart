import 'package:flutter/material.dart';

class MyHomeWork extends StatelessWidget {
  const MyHomeWork({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody(),);
  }
  Widget myBody(){
    return SafeArea(
      // padding: const EdgeInsets.all(10),
      child: ListView(
        scrollDirection: Axis.vertical,
        //ListView: Là danh sách cuộn được (ở đây là cuộn theo chiều dọc nhờ scrollDirection: Axis.vertical).
        // children:List.generate(10, (index)=> item1()),
        children: [
          item1(),
          item2(),
          item3(),
          item4(),
          item5(),
          item6(),
          item7(),
        ],
      ),
    );
  }
}
//SafeArea: Giúp nội dung không bị đè lên các phần tai thỏ, status bar, thanh điều hướng của thiết bị.
    //return SafeArea(
    //);  //cách để lập lại nhiều lần
  
  Widget item1(){
    var img = "https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
//Container : Là widget cơ bản để chứa nội dung + trang trí khung.
// Có các thuộc tính:
// height: 100 → cao 100 pixel.
// margin: tạo khoảng cách ngoài container (giữa các item).
// padding: tạo khoảng cách bên trong container.
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
//2. decoration: BoxDecoration(...)
// Trang trí container:
// border: viền đen mảnh xung quanh.
// borderRadius: bo góc 20 pixel.
// color: nền trắng nhạt (ARGB).
// image: ảnh nền tải từ Internet.
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Phần mềm mã nguồn mở - Nhóm 2", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white) ), 
                  Text("2025-2026.1.TIN4063.002", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("60 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }
  Widget item2(){
    var img ="https://png.pngtree.com/background/20210714/original/pngtree-blackboard-creative-hand-drawn-education-learning-background-picture-image_1219922.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lập trình phân tán - Nhóm 2", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white)),
                  Text("2025-2026.1.TIN4313.002", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("53 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }
  Widget item3(){
    var img ="https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lập trình ứng dụng các thiết bị di động - Nhóm 3", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white),),
                  Text("2025-2026.1.TIN4403.003", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("60 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }
  Widget item4(){
    var img ="https://png.pngtree.com/background/20210714/original/pngtree-blackboard-creative-hand-drawn-education-learning-background-picture-image_1219922.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Web ngữ nghĩa - Nhóm 1", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white),),
                  Text("2025-2026.1.TIN4423.001", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("28 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }
  Widget item5(){
    var img ="https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Đồ án công nghệ phần mềm - Nhóm 4", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white),),
                  Text("2025-2026.1.TIN4503.004", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("40 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }
  Widget item6(){
    var img ="https://png.pngtree.com/background/20210714/original/pngtree-blackboard-creative-hand-drawn-education-learning-background-picture-image_1219922.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Java nâng cao - Nhóm 2", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white),),
                  Text("2025-2026.1.TIN4013.002", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("58 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }
  Widget item7(){
    var img = "https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg";
    return Container(
      height: 100,
      margin: EdgeInsets.only(left: 20, right: 20, top: 0, bottom: 10),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black), 
        borderRadius:BorderRadius.circular(20), color: const Color.fromARGB(255, 251, 250, 249),
        image: DecorationImage(
        image: NetworkImage(img),
        fit: BoxFit.cover, // ảnh phủ kín Container, không méo (có thể crop)
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
          // ảnh phủ kín
  ),
        ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Tư tưởng Hồ Chí Minh - Nhóm 4", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: Colors.white),),
                  Text("2024-2025.3.LLCTTT2.004", style: TextStyle(color: Colors.white)),
                ],
              ),
              Text("80 học viên", style: TextStyle(color: Colors.white))
            ],
          ),
          IconButton(onPressed: ()=>{}, icon: Icon(Icons.more_horiz, color: Colors.white))
        ],
      ),
    );
  }