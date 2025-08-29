import 'package:flutter/material.dart';

class Categotries {
  String? name;
  Icon? icon;

  Categotries({this.name, this.icon});
}

List<Categotries> list = [
  Categotries(name: "OMG!", icon: Icon(Icons.sentiment_very_satisfied)),
  Categotries(name: "Beach", icon: Icon(Icons.beach_access_outlined)),
  Categotries(name: "Amazing Pools", icon: Icon(Icons.pool)),
  Categotries(name: "Islands", icon: Icon(Icons.park)),
  Categotries(name: "Arctic", icon: Icon(Icons.ac_unit)),
];

class Booking {
  String? image;
  String? name;
  String? price;
  String? kilometers;
  String? rating;

  Booking({this.image, this.name, this.price, this.kilometers, this.rating});
}

List<Booking> bookinglist = [
  Booking(
    name: "Abiansemal, Indonesia",
    image:
        "https://deartravallure.com/wp-content/uploads/2020/03/villa-4220677_1920-1440x809.jpg",
    price: "\$360",
    kilometers: "1,669 kilometers",
    rating: "4.87(71)",
  ),
  Booking(
      name: "Kintamani, Indonesia",
      image:
          "https://cf.bstatic.com/xdata/images/hotel/max1024x768/674954031.jpg?k=0838302870072591dab6e9ac9848441d03709edec6bf4ca5b8c9fea2eeee1b0c&o=&hp=1",
      price: "\$300",
      kilometers: "971 kilometers",
      rating: "4.91(91)"),
];
