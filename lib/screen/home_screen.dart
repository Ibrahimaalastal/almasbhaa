import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;
  String _content = 'سبحان الله';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor:  Color(0xFF021F1C),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Color(0xFFD4AF37),
        centerTitle: true,
        title: Text("مسبحتي",style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold
        ),),
        leadingWidth: 100,
        leading:CircleAvatar(backgroundColor: Color(0xFF0a2b27),child: Icon(Icons.settings_outlined,size: 30,color:Color(0xFFD4AF37) ,),),
        actions: [
          CircleAvatar(
            backgroundColor: Color(0xFF0a2b27),
            radius: 35,
            child: PopupMenuButton(
              tooltip: 'Menu',
              offset: Offset(0, 40),

              icon: Icon(Icons.menu,size: 30,color:Color(0xFFD4AF37),),
              color:Color(0xFF32441d),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)
              ),
                onSelected: (String value){
                  if (_content != value) {
                    setState(() {
                      _content = value;
                      _counter = 0;
                    });
                  }},
              itemBuilder: (context){
              return[
                PopupMenuItem(
                  value: 'أستغفر الله',
                  child: Text(
                    'أستغفر الله',
                    style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),
                PopupMenuItem(
                  value: 'الحمدلله',
                  child: Text(
                    'الحمدلله',
                    style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),
                PopupMenuItem(
                  value: 'سبحان الله',
                  child: Text(
                    'سبحان الله',
                    style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),
              ];
            },),
          )
        ],
      ),
      body: Padding(
        padding:EdgeInsets.symmetric(horizontal: 24,vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 145,
              backgroundColor: Colors.grey[800],
              child: CircleAvatar(
                radius: 140,
                backgroundColor:  Color(0xFF0a2b27),
                child: InkWell(
                  onTap: (){
                    setState(() {
                      _counter++;
                      if(_counter>100){
                        _counter=0;
                      }
                    });
                  },
                  child: CircleAvatar(

                    radius: 120,
                    backgroundColor: Color(0xFF32441d),
                    child:   Text(
                      "$_counter",
                      style: TextStyle(
                          fontSize: 60,
                          color: Color(0xFFD4AF37),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 40,),
            Text(_content,style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),),
            SizedBox(height: 10,),
            Text("100/$_counter",style: TextStyle(fontSize:14,fontWeight: FontWeight.w300,color: Color(0xFFD4AF37)),),
            SizedBox(width: double.infinity,)

          ],
        ),
      ),
    );
  }
}
