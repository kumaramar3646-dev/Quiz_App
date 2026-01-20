import 'package:flutter/material.dart';
import 'package:quiz_app_new/subject/quiz_question.dart';

class HomePage extends StatefulWidget {

  final List<Map<String,dynamic>> mSyllabus=[
    {"name":"Quiz Question","url":"assets/icon/generalKnowledge.png",},
    {"name":"Global","url":"assets/icon/globe.png",},
    {"name":"History","url":"assets/icon/history.png",},
    {"name":"Biology","url":"assets/icon/biology.png",},
    {"name":"Chemistry","url":"assets/icon/chemistry.png",},
    {"name":"Computer","url":"assets/icon/computer.png",},
    {"name":"Biology","url":"assets/icon/biology.png",},
    {"name":"History","url":"assets/icon/history.png",},
  ];


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        leading: Icon(Icons.menu,size: 28,),
        actions: [
          Icon(Icons.search,size: 28,),
          SizedBox(width: 11,),
          Icon(Icons.notifications,size: 28,),
          SizedBox(width: 11,),
          Icon(Icons.more_vert,size: 28,),
          SizedBox(width: 11,),
        ],
        title: Text("Quiz App",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
        elevation: 5,
        shadowColor: Colors.black,
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: widget.mSyllabus.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index){
            return GestureDetector(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context) => QuizQuestionPage(syllabusName: widget.mSyllabus[index]["name"],)));
              },
              child: Container(
                height: 100,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset.zero,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      elevation: 8,
                      child: Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(11),
                          child: Image.asset(widget.mSyllabus[index]["url"],scale: 9,),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      widget.mSyllabus[index]["name"],
                      //textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              ),
            );
            }
            ),
      ),
    );

  }

}
