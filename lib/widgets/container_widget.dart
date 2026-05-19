import 'package:digital_signature/config/color.dart';
import 'package:digital_signature/config/style_resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ContainerWidget extends StatelessWidget {
  final String title;
  final String img;
  final int count;
  final VoidCallback onTap;
  const ContainerWidget({
    super.key,
    required this.title,
    required this.onTap,
    required this.img,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        height: 100,
        width: MediaQuery.of(context).size.width,
       decoration: BoxDecoration(
         color: AppColor.containerColor,
         borderRadius: BorderRadius.circular(20),
         boxShadow: [
           BoxShadow(
             color: Colors.black12,
             blurRadius: 8,
             offset: Offset(0, 2),
           ),
         ],

       ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(backgroundColor: AppColor.primary,
                      radius: 30,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Image.asset(img,color: Colors.white,),
                      )),
                  SizedBox(width: 30,),
                  Text(title,style: StyleResources.mainHeadStyle(context),),
                ],
              ),
              Text(count.toString())
            ],
          ),
        ),
      ),
    );


  }
}

