import 'package:flutter/material.dart';
import 'package:inkline/models/site_model.dart';
import 'package:inkline/screens/site_detail_screen.dart';

import '../constants/images_path.dart';

class SiteCard extends StatefulWidget {
   SiteCard({super.key, required this.site});
   final SiteModel site;

  @override
  State<SiteCard> createState() => _SiteCardState();
}

class _SiteCardState extends State<SiteCard> {
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: EdgeInsets.all(20),
      height: media.height / 3,
      width: media.width / 1.4,
      decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                offset: Offset(5, 5),
              blurRadius: 1,
              spreadRadius: 1
            )
          ],
          borderRadius: BorderRadius.circular(20)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          //image container
          Container(
            decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: AssetImage(widget.site.image), fit: BoxFit.cover)
            ),
            height: media.height / 6,
            width: media.width / 1.4,
          ),
          // site name
          Text(widget.site.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  // site country
                  Text(widget.site.country, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300, fontFamily: "Poppins"),),

                  // site rating
                  Text(widget.site.rate, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, fontFamily: "Poppins"),),
                ],
              ),
              // read button
              GestureDetector(
                onTap: (){
                  Navigator.push(context, PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => SiteDetailScreen(site: widget.site),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation,
                        child: child,
                      );
                    },
                    transitionDuration: Duration(milliseconds: 500), // Optional: customize duration
                  ),
                  );
                },
                child: Container(
                  height: 50,
                  width: 70,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade600,
                      borderRadius: BorderRadius.circular(15)
                  ),
                  child: Center(child: Text("Lire", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),),),
                ),
              )
            ],
          )

        ],
      ),
    );
  }
}
