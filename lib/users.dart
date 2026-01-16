import 'package:flutter/material.dart';

class User{
  final String name;
  final String image;
  final String profession;

  User(
      this.name,
      this.profession,
      this.image
      );
}

List users = [
  User('John','App Developer','images/p1.jpg'),
  User('Sweta','Web Developer','images/p2.jpg'),
  User('John','Ui/Ux Designer','images/p3.jpg'),
  User('Kriti','Game Developer','images/p6.jpg'),
  User('Aastha','Ethical Hacker','images/p7.jpg'),
  User('John','Data Analytics','images/p8.jpg'),
  User('Xyz','Database Administrator','images/p9.jpg'),

];