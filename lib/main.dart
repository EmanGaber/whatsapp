import 'package:flutter/material.dart';
import 'messageDM.dart';

const Color greenColor = Color(0xFF168C4B);
const Color grayColor = Color(0xFF232D36);

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF181818),//dark mode bg
          image: DecorationImage(
            image: AssetImage("assets/bg.png"),
            fit: BoxFit.cover,
            repeat: ImageRepeat.repeat, // repeating pattern
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar:buildAppBar(),
          body: SingleChildScrollView(
            padding: const EdgeInsets.only(right:16 ,left:16 ,top:30 ,bottom:100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MessageWidget(MessageDM("","Hello !",true)),
                const SizedBox(height: 16),
                MessageWidget(MessageDM("","Hello !",false)),
                const SizedBox(height: 16),
                MessageWidget(MessageDM("","Hey! Have you ever thought about how random moments can sometimes turn into the best memories? It’s like the universe loves to surprise us when we least expect it!",true)),
                const SizedBox(height: 16),
                MessageWidget(MessageDM("assets/logo.png","what a Great Content Tp learn Flutter",true)),
                const SizedBox(height: 16),
                MessageWidget(MessageDM(""," what a Great Content Tp learn Flutter",false)),
              ],
            ),
          ),
          bottomNavigationBar:buildInputBar(),

        ),
      ),
    ),
  );
}


var rightMessageBorderRadius = const BorderRadius.only(
  topLeft: Radius.zero,
  bottomLeft: Radius.circular(16),
  bottomRight: Radius.circular(16),
  topRight: Radius.circular(16),
);
var leftMessageBorderRadius = const BorderRadius.only(
  topLeft: Radius.circular(16)  ,
  bottomLeft: Radius.circular(16),
  bottomRight: Radius.circular(16),
  topRight:Radius.zero,
);
Widget buildTextMessage(String message) {
  return Text(message,
    style: TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  );

}

AppBar buildAppBar()
{
  return AppBar(
  backgroundColor: greenColor,
  leadingWidth: 40,
  leading: Icon(
    Icons.arrow_back_ios_new,
    color: Colors.white,
    size: 30,
  ),
    titleSpacing: 8,
    title: Row(
    children: [
      ClipOval(
        child: Image.asset(
          "assets/profile.png",
          width: 37,
          height: 37,
          fit: BoxFit.cover,
        ),
      ),
      const SizedBox(width: 6),
      const Text(
        "John Safwat",
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
  actions: [
    IconButton(
      onPressed: () {},
      padding: EdgeInsets.zero, // <-- removes space
      constraints: const BoxConstraints(), // <-- removes min size
      icon: Image.asset(
        "assets/phone.png",
        width: 24,
        height: 24,
        color: Colors.white,
      ),
    ),
    IconButton(
      onPressed: () {},
      padding: EdgeInsets.zero, // <-- removes space
      constraints: const BoxConstraints(), // <-- removes min size
      icon: Image.asset(
        "assets/video.png",
        width: 24,
        height: 24,
        color: Colors.white,
      ),
    ),
    IconButton(
      onPressed: () {},
      padding: EdgeInsets.zero, // <-- removes space
      constraints: const BoxConstraints(), // <-- removes min size
      icon: const Icon(
        Icons.more_vert,
        color: Colors.white,
        size: 24,
      ),

    ),
  ],
);

}
// Widget buildMessageBubbleWidget(String? imagePath, String message,bool isRight)
// {
//   if (imagePath != null)
//   {
//     return Padding(
//       padding: isRight? const EdgeInsets.only(right: 100) : const EdgeInsets.only(left: 100),
//       child: Align(
//       alignment: isRight ? Alignment.centerLeft :Alignment.centerRight ,
//       child: Container(
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//           color: isRight ? greenColor :grayColor,
//           borderRadius:isRight? rightMessageBorderRadius : leftMessageBorderRadius,
//         ),
//         child: Column(
//           crossAxisAlignment:CrossAxisAlignment.start,
//           children: [
//             buildTextMessage(message),
//             Image.asset(
//               imagePath,
//               width: .maxFinite,
//               height: 170,
//               fit: .fill,
//             ),
//
//           ],
//         ),
//       ),
//     )
//     );
//
//
//   }else
//   {
//     return Padding(
//         padding: isRight? const EdgeInsets.only(right: 100) : const EdgeInsets.only(left: 100),
//         child: Align(
//     alignment: isRight ? Alignment.centerLeft :Alignment.centerRight ,
//     child: Container(
//       padding:const EdgeInsetsGeometry.all(16) ,
//       decoration: BoxDecoration(
//         color: isRight ? greenColor :grayColor,
//         borderRadius:isRight ? rightMessageBorderRadius : leftMessageBorderRadius,
//       ),
//       child: buildTextMessage(message),
//     ),
//   ));
//   }
// }

Widget buildInputBar()
{
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(15),
    decoration: const BoxDecoration(
      color: Colors.transparent,
    ),
    child: Row(
      children: [
        Expanded(
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: buildTextFormField(),
          ),
        ),
        const SizedBox(width: 1),
        ElevatedButton(
          onPressed: () {
          //"Mic action here"
          },
          style: ElevatedButton.styleFrom(
            fixedSize: const Size(50, 50),
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(10),
            backgroundColor:greenColor),
          child: Image.asset(
            "assets/mic.png",
              fit: .contain
          ),
        )
      ],
    ),
  );
}

TextFormField buildTextFormField()
{
  return TextFormField(
    style: const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: Colors.white,
    ),
    decoration: InputDecoration(
      // 1. Prefix Icon - left side
      prefixIcon: Padding(
        padding: const EdgeInsets.all(12),
        child: Image.asset(
          "assets/camera.png",
          width: 24,
          height: 24,
          color: Colors.white,
        ),
      ),

      // 2. Hint Text - placeholder
      hintText: 'Type a Message ...',
      hintStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),

      // 3. Suffix Icon - right side
      suffixIcon: Padding(
        padding: const EdgeInsets.all(12),
        child: Image.asset(
          "assets/send.png",
          width: 24,
          height: 24,
          color: Colors.white,
        ),
      ),

      // Pill shape + green border from your image
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xFF168C4B)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xFF168C4B)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25),
        borderSide: const BorderSide(color: Color(0xFF168C4B)),
      ),
    ),
  );
}