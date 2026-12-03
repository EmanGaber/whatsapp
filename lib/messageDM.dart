import 'package:flutter/cupertino.dart';

import 'main.dart';

class MessageDM
{
  String imagePath = "";
  String message = "";
  late bool isRight ;
  MessageDM(this.imagePath,this.message, this.isRight);
}

class MessageWidget extends StatelessWidget
{
  MessageDM messageDM;

  MessageWidget(this.messageDM);

  @override
  Widget build(BuildContext context) {
    if (messageDM.imagePath.isNotEmpty)
    {
      return Padding(
          padding: messageDM.isRight? const EdgeInsets.only(right: 100) : const EdgeInsets.only(left: 100),
          child: Align(
            alignment: messageDM.isRight ? Alignment.centerLeft :Alignment.centerRight ,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: messageDM.isRight ? greenColor :grayColor,
                borderRadius:messageDM.isRight? rightMessageBorderRadius : leftMessageBorderRadius,
              ),
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  buildTextMessage(messageDM.message),
                  Image.asset(
                    messageDM.imagePath!,
                    width: .maxFinite,
                    height: 170,
                    fit: .fill,
                  ),

                ],
              ),
            ),
          )
      );


    }else
    {
      return Padding(
          padding: messageDM.isRight? const EdgeInsets.only(right: 100) : const EdgeInsets.only(left: 100),
          child: Align(
            alignment: messageDM.isRight ? Alignment.centerLeft :Alignment.centerRight ,
            child: Container(
              padding:const EdgeInsetsGeometry.all(16) ,
              decoration: BoxDecoration(
                color: messageDM.isRight ? greenColor :grayColor,
                borderRadius:messageDM.isRight ? rightMessageBorderRadius : leftMessageBorderRadius,
              ),
              child: buildTextMessage(messageDM.message),
            ),
          ));
    }
  }

}