

class DoList{
  DoList({required this.topic,required this.detail, required this.finish});
    String topic;
    String detail;
    bool finish;
}
List<DoList> data =[
  DoList(topic: "ทำการบ้าน",detail: "การบ้านวิชาคณิตศาสตร์หน้า 34-35asdasdasldnlqwejqwelhqhwehkqwhhekaksndbj,",finish:false),
  DoList(topic: "ทำงานบ้าน",detail: "ปัดกวาดเช็ดถูกระจก",finish:true),
  DoList(topic: "ทำการบ้าน",detail: "การบ้านวิชาคณิตศาสตร์หน้า 34-35",finish:false),
];