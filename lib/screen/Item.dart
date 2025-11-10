import 'package:flutter/material.dart';
import 'package:todolist/models/dolist.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todolist/screen/addForm.dart';
class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: const Text("TO DO LIST PAGE"),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: data.length,
              itemBuilder: (context,index){
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color:selectColor(data[index].finish),
                ),
                margin: const EdgeInsets.symmetric(horizontal: 5,vertical: 10),
                padding :const EdgeInsets.fromLTRB(40,5,40,40),
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data[index].topic,
                          style: GoogleFonts.kanit(
                            textStyle: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color:Colors.white,
                            )
                          )
                          ),
                          SizedBox(
                            width: 200,
                            child:Text(
                            data[index].detail,
                            style: GoogleFonts.kanit(
                              textStyle:  const TextStyle(
                                fontSize:15,
                              )
                            ),
                          )
                          ),
                          SizedBox(
                            width: 50,
                            height: 50,
                            child: IconButton(onPressed: (){
                              setState(() {
                                data.removeAt(index);
                              });
                            }, icon: const Icon(Icons.delete,size:30, color:Colors.white)),
                            )
                      ],
                      ),
                      Checkbox(value: data[index].finish,
                      onChanged:(bool? value){
                        setState(() {
                          data[index].finish=value!;
                        });

                      })
                  ],
                  )
              );
              }
              )
            ),
            SizedBox(
              width: 100,
              height: 100,
              child: IconButton(onPressed: (){
                  Navigator.push(context,
                  MaterialPageRoute(builder: (ctx)=>const AddForm()),
                  );
              }, 
              icon: const Icon(Icons.add,size:40,color:Colors.blue)),
            )

        ],
      ),
    );
  }
  Color selectColor(bool b){
  if(b){
    return Colors.blue;
  }else{
    return Colors.red;
  }
}
}