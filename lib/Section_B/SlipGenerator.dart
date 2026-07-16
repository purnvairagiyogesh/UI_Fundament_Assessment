import 'package:flutter/material.dart';

class Slipgenerator extends StatefulWidget {

  final SlipList member;

  const Slipgenerator({super.key,  required this.member});

  @override
  State<Slipgenerator> createState() => _SlipgeneratorState();
}

class _SlipgeneratorState extends State<Slipgenerator> {

  getMembershuip()
  {
    if(widget.member.BookIssued > 5)
    {
      return "Premium Member";
    }
    else if(widget.member.BookIssued > 2)
    {
      return "Regular Member";
    }
    else
    {
      return "Normal Member";
    }
  }

  getTansactionStatus()
  {
    switch(widget.member.status)
    {
      case 1:
        return "Issued";
        break;
      case 2:
        return "Renewed";
        break;
      case 3:
        return "Returned";
        break;
      default:
        return "Invalid status!";
    }

  }

  @override
  Widget build(BuildContext context) {

    return Flexible(
      child: Scaffold
      (
        appBar: AppBar(title: Container(child: Row(children: [Icon(Icons.menu_book_sharp),Text("Book SLip")])), ),
        body: Container
        (
          child: Center
          (
            child: Card(
              child: Column
              (
                crossAxisAlignment: CrossAxisAlignment.center,
                children:
                [
                  Text("Issue Id : ${widget.member.Issue_id}"),
                  SizedBox(height: 15,),

                  Text("Issue Id : ${widget.member.name}"),
                  SizedBox(height: 15,),

                  Text("Issue Id : ${widget.member.Bookname}"),
                  SizedBox(height: 15,),

                  Text("Issue Id : ${widget.member.totalBorrowingFee}"),
                  SizedBox(height: 15,),
                  Text("Issue Id : ${getMembershuip()}"),
                  SizedBox(height: 15,),
                  Text("Issue Id : ${getTansactionStatus()}"),
                  SizedBox(height: 15,),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SlipList
{
  var Issue_id = 1;
  var name = "yogesh";
  var Bookname = "Atmic Habits";
  var totalBorrowingFee = 70;
  var BookIssued = 3;
  var status=2;

  SlipList({required this.Issue_id, required this.name, required this.Bookname, required this.totalBorrowingFee, required this.BookIssued, required this.status});

}