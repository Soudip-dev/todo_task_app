import 'package:flutter/material.dart';

class AppFontStyle {
  static TextStyle largeFont25({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.bold,
    double fontSize = 25,
        
    }) =>TextStyle(fontSize: fontSize,color: color,fontWeight: fontWeight);


    static TextStyle mediumFont18({
    Color color = Colors.black,
    FontWeight fontWeight = FontWeight.normal,
    double fontSize = 18,
        
    }) =>TextStyle(fontSize: fontSize,color: color,fontWeight: fontWeight);


    
    static TextStyle smallFont12({
    Color color = Colors.black38,
    FontWeight fontWeight = FontWeight.normal,
    double fontSize = 12,
        
    }) =>TextStyle(fontSize: fontSize,color: color,fontWeight: fontWeight);


    static TextStyle extraSmallFont8({
    Color color = Colors.grey,
    FontWeight fontWeight = FontWeight.normal,
    double fontSize = 8,
        
    }) =>TextStyle(fontSize: fontSize,color: color,fontWeight: fontWeight);

    
    
  
}