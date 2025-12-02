import 'package:flutter/material.dart';
import 'package:todolist/models/dolist.dart';
import 'package:todolist/screen/Item.dart';
import 'package:todolist/services/api_services.dart';
class AddForm extends StatefulWidget {
  const AddForm({super.key});

  @override
  State<AddForm> createState() => _AddFormState();
}

class _AddFormState extends State<AddForm> {
  final _formKey = GlobalKey<FormState>();
  String _topic='';
  String _detail='';
  final api = ApiService();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: const Text("เพิ่มรายการ"),
        backgroundColor: Colors.blue,
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Padding(padding: const EdgeInsetsGeometry.all(15),
      child: Form(
        key: _formKey,
        child:Column(
          children: [
            TextFormField(
              maxLength: 20,
              decoration: const InputDecoration(
                label:Text("ป้อนหัวข้อ",style:TextStyle(fontSize:15))
              ),
              validator:(value) {
                if(value==null || value.isEmpty){
                  return "กรุณาป้อนหัวข้อของคุณ";
                }
                return null;
              },
              onSaved: (newValue) {
                _topic=newValue!;
              },
            ),
            TextFormField(
              decoration: const InputDecoration(
                label:Text("ป้อนรายละเอียด",style:TextStyle(fontSize:15))
              ),
              validator:(value) {
                if(value==null || value.isEmpty){
                  return "กรุณาป้อนรายละเอียดของคุณ";
                }
                return null;
              },
              onSaved: (newValue) {
                _detail=newValue!;
              },
            ),
            FilledButton(onPressed:()async{
             if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              setState(() {
                _loading=true;
              });
              bool success = await api.createTodo(_topic, _detail);
              setState(() => _loading = false);
              if(!success){
                ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("เกิดข้อผิดพลาดในการบันทึก"))
              );
              return;
              }
              data.add(DoList(topic: _topic, detail: _detail, finish: false));
              _formKey.currentState!.reset();
              Navigator.push(context,
              MaterialPageRoute(builder: (ctx)=>const Item()),
              );
             }
            }, 
            child: Text("บันทึกข้อมูล",style: TextStyle(fontSize:20),) 
            )
          ],
          )
      ),
      
      )
      );
  }
}