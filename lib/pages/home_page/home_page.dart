import 'dart:math';

import 'package:flutter/material.dart';
import 'package:todo_app/data/db_helper.dart';
import 'package:todo_app/utils/app_colors.dart';
import 'package:todo_app/utils/app_font_style.dart';
import 'package:todo_app/utils/app_spacer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
List<Map<String, dynamic>> todoList =[];
  List<Color> colorList =[
    AppColors.blueColor,
    AppColors.redColor,
    AppColors.greenColor,
    AppColors.yellowColor,
    AppColors.orangeColor,
    AppColors.purpleColor,
    AppColors.pinkColor,
    AppColors.brownColor,
    AppColors.blueColor,
    AppColors.redColor,
    AppColors.greenColor,
    AppColors.yellowColor,
  ];

  Random random = Random();
  Color randomColor() {
    return colorList[random.nextInt(colorList.length)];
  }
  bool isListView = true;
  toggleView() {
    setState(() {
      isListView = !isListView;
    });
  }
  
  DbHelper ? dbHelper;

 @override
  void initState() {
    dbHelper = DbHelper.instance;
    dbHelper!.initDB();
    getAllTodoList();
    super.initState();
  }
   

   getAllTodoList() async{
    todoList = await dbHelper!.fetchAllNotes();
    setState(() {
      print("todoList: $todoList");
    });
  }

   bool isCompleted = false;
  toggleCheckBoxValue(){
    setState(() {
      isCompleted = !isCompleted;
    });
  }
  bool ? isEdit ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: () {
        isEdit = false;
        
     
        bottomSheetWidget(context,);
      },
      child: Icon(Icons.add),),
      body: SafeArea(child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        // color: Colors.amber,
        height: double.infinity,
        width: double.infinity,
        child: Column(children: [
          upper_section(),
          AppSpacer.heightSpace(height: 20),
         isListView? todoList.isEmpty? Center(child:  Text("No Data Found",style: AppFontStyle.mediumFont18(),)): listViewWidget(
            todoList: todoList
         ): todoList.isEmpty? Center(child: Text("No Data Found",style: AppFontStyle.mediumFont18(color: AppColors.redColor),),) :gridViewWidget(
          todoList: todoList

         )

          

          
        
        
        ],),
      )),
    );
  }

  Future<dynamic> bottomSheetWidget(BuildContext context, {int ? id, String ? title, String ? desc, bool ? isCom}) {
    titleController.text = title ?? "";
      descController.text = desc ?? "";
      isCompleted = isCom ?? false;
    return showModalBottomSheet(context: context, builder: (context) {
        
      
        return Container(
          height: 700,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20)),
          ),
          padding: EdgeInsets.all(15),
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(isEdit == true? "Edit Task":"Add Task",style: AppFontStyle.largeFont25(),),
              AppSpacer.heightSpace(height: 10),
              TextField(
                controller:titleController,
                maxLines: 1,
                decoration: InputDecoration(
                  hintText: "Enter Task Title",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ),
              ),
              AppSpacer.heightSpace(height: 10),
               TextField(
                controller: descController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Enter Task Description",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  )
                ),
              ),
              AppSpacer.heightSpace(height: 10),
              Row(children: [
                
StatefulBuilder(
  builder: (context,ss) {
    return Checkbox(value: isCompleted, onChanged: (value){
      print("value: $value");
      // toggleCheckBoxValue();
      isCompleted = !isCompleted;
      ss(() {});
     
    });
  }
), 
Text("Completed")
              ],),
              AppSpacer.heightSpace(height: 10),
              ElevatedButton(onPressed: () {
                
              isEdit == true?
               dbHelper!.updateNote(id: id!, title: titleController.text, desc: descController.text, isCompleted: isCompleted == true ? 1:0)   :
              dbHelper!.insertNote(title: titleController.text, desc: descController.text, isCompleted: isCompleted );
              getAllTodoList();
              Navigator.pop(context);
              titleController.clear();
              descController.clear();
              
              }, child: Text("Submit"))

            ],
           ),
        );

      },);
  }

  Expanded listViewWidget({ required List<Map<String, dynamic>> todoList}) {
    return Expanded(
          child: ListView.builder(
            
            itemCount: todoList.length,
            
            itemBuilder: (context, index) {

            return Stack(
              children: [
                Container(
                  // height: 150,
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.only(left: 10,right: 30,top: 10,bottom: 10),
                             decoration: BoxDecoration(
                              color: randomColor(),
                              borderRadius: BorderRadius.circular(10),
                              ),
                             child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                Text(
                  todoList[index][DbHelper.columnTodoTitle]
                  // "Task Details Task Details Task Details Task Details Task Details Task Details Task Details Task Details"
                  ,softWrap: true,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: AppFontStyle.mediumFont18(fontSize: 20,fontWeight: FontWeight.w700,),)
                ,AppSpacer.heightSpace(height: 5),
                Text(
                  todoList[index][DbHelper.columnTodoCreatedAt],
                  // "Task Date",
                  style: AppFontStyle.smallFont12(fontSize: 15,fontWeight: FontWeight.w500),),
                AppSpacer.heightSpace(height: 10)
                             ],),
                ),
                Positioned(
                  top: 5,
                  right: 5,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                  
                   Icon(todoList[index][DbHelper.columnTodoIsCompleted] == 1? Icons.check_box :Icons.check_box_outline_blank,size: 18,color:todoList[index][DbHelper.columnTodoIsCompleted] == 1? Colors.green :Colors.grey,),
                  AppSpacer.heightSpace(height: 8),
                  InkWell(
                    onTap: () {
                      isEdit = true;
                       bottomSheetWidget(context,
                        id: todoList[index][DbHelper.columnTodoId],
                        title: todoList[index][DbHelper.columnTodoTitle],
                        desc: todoList[index][DbHelper.columnTodoDesc],
                        isCom: todoList[index][DbHelper.columnTodoIsCompleted] == 1? true:false
                        
                        );
                        // dbHelper!.updateNote(id: todoList[index][DbHelper.columnTodoId], title: todoList[index][DbHelper.columnTodoTitle], desc:todoList[index][DbHelper.columnTodoDesc], isCompleted: todoList[index][DbHelper.columnTodoIsCompleted] == 1? 0:1);
                        // getAllTodoList();
                      
                    },
                    child: Icon(Icons.edit,size: 18,color: Colors.black,)),
                  AppSpacer.heightSpace(height: 8),
                  InkWell(
                    onTap: () {
                      dbHelper!.deleteNote(todoList[index][DbHelper.columnTodoId]);
                      getAllTodoList();
                    },
                    
                    child: Icon(Icons.delete,size: 18,color: Colors.red)),
                  
                                      ],),)
              ],
            );
          },    ),
        );
  }

  Expanded gridViewWidget({ required List<Map<String, dynamic>> todoList}) {
    return Expanded(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 10,mainAxisSpacing: 10,mainAxisExtent: 150),
            itemCount: todoList.length,
            shrinkWrap: true,
            // physics: NeverScrollableScrollPhysics(),
             itemBuilder: (context, index) {
              return Stack(
                children: [
                  Container(
                    // height: 150,
                    width: double.infinity,
                              padding: EdgeInsets.only(left: 10,right: 30,top: 10,bottom: 10),
                               decoration: BoxDecoration(
                                color: randomColor(),
                                borderRadius: BorderRadius.circular(10),
                                ),
                               child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                  Text(
                    todoList[index][DbHelper.columnTodoTitle],
                    // "Task Details Task Details Task Details Task Details Task Details Task Details Task Details Task Details",
                    softWrap: true,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppFontStyle.mediumFont18(fontSize: 20,fontWeight: FontWeight.w700,),)
                  ,AppSpacer.heightSpace(height: 5),
                  Text(
                    todoList[index][DbHelper.columnTodoCreatedAt],
                    // "Task Date",
                    style: AppFontStyle.smallFont12(fontSize: 15,fontWeight: FontWeight.w500),),
                  AppSpacer.heightSpace(height: 10)
                               ],),
                  ),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                    
                    Icon(todoList[index][DbHelper.columnTodoIsCompleted] == 1? Icons.check_box :Icons.check_box_outline_blank,size: 18,color:todoList[index][DbHelper.columnTodoIsCompleted] == 1? Colors.green :Colors.grey,),
                    AppSpacer.heightSpace(height: 8),
                    InkWell(
                      onTap: () {
                        isEdit = true;
                        bottomSheetWidget(context,
                         id: todoList[index][DbHelper.columnTodoId],
                         title: todoList[index][DbHelper.columnTodoTitle],
                         desc: todoList[index][DbHelper.columnTodoDesc],
                         isCom: todoList[index][DbHelper.columnTodoIsCompleted] == 1? true:false
                         
                         
                         
                         
                         
                         );
                        // dbHelper!.updateNote(id: todoList[index][DbHelper.columnTodoId], title: todoList[index][DbHelper.columnTodoTitle], desc:todoList[index][DbHelper.columnTodoDesc], isCompleted: todoList[index][DbHelper.columnTodoIsCompleted] == 1? 0:1);
                        // getAllTodoList();
                      },
                      child: Icon(Icons.edit,size: 18,color: Colors.white,)),
                    AppSpacer.heightSpace(height: 8),
                    InkWell(
                      onTap: (){
                        dbHelper!.deleteNote(todoList[index][DbHelper.columnTodoId]);
                        getAllTodoList();
                      },
                      child: Icon(Icons.delete,size: 18,color: Colors.red)),
                    
                                        ],),)
                ],
              );
            
          },),
        );
  }

  Row upper_section() {
    return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
            CircleAvatar(radius: 25,backgroundColor: AppColors.primaryColor,),
            AppSpacer.widthSpace(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
              Text("Hi, Soudip",style: AppFontStyle.largeFont25(),),
              Text("Your daily advrnture starts now",style: AppFontStyle.smallFont12(),),
            ],)
          ],),
       
            // Icon(Icons.grid_view,size: 25,),
            // AppSpacer.widthSpace(width: 10),
            InkWell(
              
              onTap: toggleView,
              child: isListView?  Icon(Icons.grid_view,size: 25,): Icon(Icons.list,size: 25,)  ),
        ],);
  }
}