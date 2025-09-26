import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inkline/constants/colors.dart';
import 'package:inkline/constants/images_path.dart';
import 'package:inkline/constants/sites_paragraphes.dart';
import 'package:inkline/models/site_model.dart';

class SiteDetailScreen extends StatelessWidget {
   SiteDetailScreen({super.key, required this.site});
   final SiteModel site;

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: weirWhite,
      appBar: AppBar(
        backgroundColor: weirWhite,
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: SvgPicture.asset("assets/icons/left.svg", height: 20,)),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Text("Retour", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),),
          Text(site.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),)
        ],),
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            width: media.width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // title text
                Text(site.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),),
                SizedBox(height: 20,),

                // site image
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: media.height / 4,
                  width: media.width / 1.1,
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(image: AssetImage(site.image), fit: BoxFit.cover)
                  ),
                ),
                SizedBox(height: 20,),
                //Header 1 text
                Text(site.header1, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),),
                SizedBox(height: 20,),
                // paragraph 1
                Text(site.para1, style: TextStyle(fontSize: 18),),
                SizedBox(height: 20,),
                //Header 2 text
                Text(site.header2, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                SizedBox(height: 20,),
                // paragraph
                Text(site.para2, style: TextStyle(fontSize: 18),),
                SizedBox(height: 20,),

                // why text
                Text("Pourquoi visiter ce site ?", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                SizedBox(height: 20,),

                // reason text
                Text(site.para3, style: TextStyle(fontStyle: FontStyle.italic, fontSize: 18),),

                SizedBox(height: 20,),

                //location
                Text("Localisation", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                SizedBox(height: 20,),

                // country image
                Container(
                  margin: EdgeInsets.only(left: 10),
                  height: media.height / 6,
                  width: media.width / 1.1,
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(image: AssetImage(site.map), fit: BoxFit.cover)
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
