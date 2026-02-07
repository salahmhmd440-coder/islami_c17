import 'package:flutter/material.dart';
import 'package:islami_c17/models/sura_model.dart';

class SuraItem extends StatelessWidget {
  SuraModel model;
   SuraItem({super.key,required this.model,});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
       Stack(
         alignment: Alignment.center,
         children: [
           Image.asset("assets/images/sura_number.png",width: 52,height: 52,),
           Text(" ${model.suraIndex}",  style: TextStyle(fontSize: 20,color: Colors.white,
           fontWeight: FontWeight.bold),),

         ],
       ),
        SizedBox(
          width: 24,

        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              model.nameEnglish,
              style: TextStyle(fontSize: 20,color: Colors.white,
                  fontWeight: FontWeight.bold),),
            Text("${model.versesCount} verses",style: TextStyle(fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white),)
          ],
        ),
        Spacer(),
        Text(
          model.nameArabic,
          style: TextStyle(fontSize: 20,color: Colors.white,
              fontWeight: FontWeight.bold),),
      ],
    );
  }
}
