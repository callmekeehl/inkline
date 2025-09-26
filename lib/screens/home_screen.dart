import 'package:flutter/material.dart';
import 'package:inkline/constants/colors.dart';
import 'package:inkline/constants/images_path.dart';
import 'package:inkline/constants/sites_paragraphes.dart';
import 'package:inkline/models/site_model.dart';
import 'package:inkline/screens/country_list_screen.dart';
import 'package:inkline/screens/sites_list_screen.dart';
import 'package:inkline/widgets/flag_card.dart';
import 'package:inkline/widgets/site_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    Size media = MediaQuery.of(context).size;

    // flag list
    List <FlagCard> _flagList = [
      FlagCard(flag: togoFlag, name: "Togo"),
      FlagCard(flag: beninFlag, name: "Benin"),
      FlagCard(flag: egyptFlag, name: "Egypte"),
      FlagCard(flag: marocFlag, name: "Maroc"),
      FlagCard(flag: zimbFlag, name: "Zimbabwe"),
      FlagCard(flag: congoFlag, name: "Congo"),
      FlagCard(flag: tanzFlag, name: "Tanzanie"),
    ];

    // sites list
    List <SiteModel> _siteList = [
      SiteModel(pyramid, "Pyramide de khéops", kheopsHeader, kheopsH1, kheopsH2, kheopsP1, kheopsP2, kheopsP3, "pyramid_map.png", "Egypte", "7/10"),
      SiteModel(pinkLake, "Lac rose", lacRoseHeader, lacRoseH1, lacRoseH2, lacRoseP1, lacRoseP2, lacRoseP3, "lac_rose.png", "Senegal", "8/10"),
      SiteModel(zongoFalls, "Chutes de Zongo", zongoHeader, zongoH1, zongoH2, zongoP1, zongoP2, zongoP3, "chute_zongo.png", "Congo", "6/10"),
      SiteModel(victoriaLake, "Lac Victoria", victoriaHeader, victoriaH1, victoriaH2, victoriaP1, victoriaP2, victoriaP3, "lac_victoria.png", "Tanzanie", "7/10"),
      SiteModel(table, "Table Mountain", tableMountainHeader, tableMountainH1, tableMountainH2, tableMountainP1, tableMountainP2, tableMountainP3, "table_mountain.png", "Afrique du sud", "7.5/10"),
      SiteModel(agou, "Mont Agou", agouHeader, agouH1, agouH2, agouP1, agouP2, agouP3, "agou.png", "Togo", "5/10"),
      SiteModel("assets/images/palais.jpg", "Palais de Lomé", palaisLomeHeader, palaisLomeH1, palaisLomeH2, palaisLomeP1, palaisLomeP2, palaisLomeP3, "palais_map", "Togo", "5/10")

    ];

    // sites card list _siteCardList
    List <SiteCard> _siteCardList = [
      SiteCard(site: _siteList[0]),
      SiteCard(site: _siteList[1]),
      SiteCard(site: _siteList[2]),
      SiteCard(site: _siteList[3]),
      SiteCard(site: _siteList[4]),
      SiteCard(site: _siteList[5]),

    ];

    // near sites list

    List <SiteCard> _nearList = [
      SiteCard(site: _siteList[6]),
      SiteCard(site: _siteList[5]),

    ];

    return Scaffold(
      backgroundColor: weirWhite,
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              SafeArea(

                // search bar great container
                  child: Container(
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
                  )),
              // country scroll list row + container
              Container(
                height: media.height * 0.2,
                width: media.width,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          offset: Offset(5, 5),
                          blurRadius: 0.2,
                          spreadRadius: 0.2
                      )
                    ]
                ),

                // all container items column
                child: Column(
                  children: [
                    // popular and more row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        // Popular text
                        Text("Populaire", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, fontFamily: "Poppins" ),),
                        // See more textbutton
                        TextButton(
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> CountryListScreen()));
                            },
                            child: Text("Voir plus", style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic, fontSize: 18, fontWeight: FontWeight.w300),)
                        )
                      ],
                    ),

                    // flag list scroll
                    SizedBox(
                      height: media.height * 0.13,
                      width: media.width,
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _flagList.length,
                          itemBuilder: (context, int index) {
                            return _flagList[index];
                          }),
                    ),

                  ],
                ),
              ),
              // recommended container + site list + near list
              Container(
                width: media.width,
                decoration: BoxDecoration(
                    color: Colors.transparent
                ),
                child: Column(
                  children: [
                    SizedBox(height: media.height * 0.02,),
                    // recommended text and see more row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //recommended text
                        Text("Populaire", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, fontFamily: "Poppins" ),),
                        // See more textbutton
                        TextButton(
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> SitesListScreen()));
                            },
                            child: Text("Voir plus", style: TextStyle(color: Colors.black, fontStyle: FontStyle.italic, fontSize: 18, fontWeight: FontWeight.w300),)
                        )
                      ],
                    ),
                    SizedBox(height: media.height * 0.02,),
                    Container(
                      height: media.height * 0.4,
                      width: media.width,
                      decoration: BoxDecoration(
                          color: Colors.transparent
                      ),
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _siteCardList.length,
                          itemBuilder: (context, int index) {
                            return _siteCardList[index];
                          }),
                    ),

                    SizedBox(height: media.height * 0.02,),
                    // Near text
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //Near text
                        Text("À proximité", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, fontFamily: "Poppins" ),),
                      ],
                    ),
                    SizedBox(height: media.height * 0.02,),
                    Container(
                      height: media.height * 0.4,
                      width: media.width,
                      decoration: BoxDecoration(
                          color: Colors.transparent
                      ),
                      child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _nearList.length,
                          itemBuilder: (context, int index) {
                            return _nearList[index];
                          }),
                    ),


                  ],
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
