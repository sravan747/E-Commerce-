// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:sneakers/models/shoe.dart';

class ShoeTile extends StatelessWidget {
  Shoe shoe;
  ShoeTile({super.key,required this.shoe});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: 25,
      ),
      width: 250,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(7)
        
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(shoe.imagepath)
            ),

            Text(
              shoe.description,
              style: TextStyle(
                color: Colors.grey[400]
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      
                      Text(
                        shoe.name,
                        style: TextStyle(
                          color: Colors.blueGrey,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
              
                      SizedBox(height: 5,),
                      Text(
                        shoe.price,
                        style: TextStyle(
                          color: Colors.grey
                        ),
                      )
                    ],
                  ),
              
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Icon(Icons.add,color: Colors.white,fontWeight: FontWeight.bold,),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12)
                      )
                    ),
                    )
                ],
              ),
            )
        ],
      ),
    );
  }
}
