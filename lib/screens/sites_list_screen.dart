import 'package:flutter/material.dart';
import 'package:inkline/constants/colors.dart';
import 'package:flutter_svg/svg.dart';

import '../constants/images_path.dart';
import '../constants/sites_paragraphes.dart';
import '../models/site_model.dart';
import '../widgets/site_card.dart';

class SitesListScreen extends StatelessWidget {
  const SitesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    // sites list
    List <SiteModel> _siteList = [
      SiteModel(pyramid, "Pyramide de khéops", kheopsHeader, kheopsH1, kheopsH2, kheopsP1, kheopsP2, kheopsP3, "assets/images/pyramid_map.png", "Egypte", "7/10"),
      SiteModel(pinkLake, "Lac rose", lacRoseHeader, lacRoseH1, lacRoseH2, lacRoseP1, lacRoseP2, lacRoseP3, "assets/images/lac_rose.png", "Senegal", "8/10"),
      SiteModel(zongoFalls, "Chutes de Zongo", zongoHeader, zongoH1, zongoH2, zongoP1, zongoP2, zongoP3, "assets/images/chute_zongo.png", "Congo", "6/10"),
      SiteModel(victoriaLake, "Lac Victoria", victoriaHeader, victoriaH1, victoriaH2, victoriaP1, victoriaP2, victoriaP3, "assets/images/lac_victoria.png", "Tanzanie", "7/10"),
      SiteModel(table, "Table Mountain", tableMountainHeader, tableMountainH1, tableMountainH2, tableMountainP1, tableMountainP2, tableMountainP3, "assets/images/table_mountain.png", "Afrique du sud", "7.5/10"),
      SiteModel(agou, "Mont Agou", agouHeader, agouH1, agouH2, agouP1, agouP2, agouP3, "assets/images/agou_map.png", "Togo", "5/10"),
      SiteModel("assets/images/palais.jpg", "Palais de Lomé", palaisLomeHeader, palaisLomeH1, palaisLomeH2, palaisLomeP1, palaisLomeP2, palaisLomeP3, "assets/images/palais_map.png", "Togo", "5/10")

    ];

    // sites card list _siteCardList
    List <SiteCard> _siteCardList = [
      SiteCard(site: _siteList[0]),
      SiteCard(site: _siteList[1]),
      SiteCard(site: _siteList[2]),
      SiteCard(site: _siteList[3]),
      SiteCard(site: _siteList[4]),
      SiteCard(site: _siteList[5]),
      SiteCard(site: _siteList[6]),

    ];

    return Scaffold(
      backgroundColor: weirWhite,
      appBar: AppBar(
        backgroundColor: weirWhite,
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: SvgPicture.asset("assets/icons/left.svg", height: 20,)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // search bar container
            Container(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              height: media.height * 0.1,
              width: media.width,
              decoration: BoxDecoration(
                  color: Colors.transparent
              ),

              //search bar
              child: TextFormField(
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    prefixIcon: Icon(Icons.search, color: Colors.grey,),
                    hintText: "Rechercher",
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 20),
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(10)
                    )
                ),
              ),
            ),
            
            // title text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child:
                Text("Sites touristiques", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),),

            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              height: media.height ,
              width: media.width ,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                  itemCount: _siteCardList.length,
                  itemBuilder: (context, int index) {
                    return _siteCardList[index];
                  }),
            )
          ],
        ),
      ),
    );
  }
}
