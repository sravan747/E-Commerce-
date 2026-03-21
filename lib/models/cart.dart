import 'package:flutter/foundation.dart';
import 'package:sneakers/models/shoe.dart';

class Cart extends ChangeNotifier {
  List<Shoe> shoeshop = [
    Shoe(
      name: 'Zoom Perk',
      price: '2000',
      imagepath: 'assets/images/logo.png',
      description:
          'Zoom park items made in the zoo with tiger and lion labours',
    ),

    Shoe(
      name: 'Puma x-53',
      price: '15999',
      imagepath: 'assets/images/shoe_2.png',
      description: 'Puma x-53 was a premimum limited Edition.',
    ),

    Shoe(
      name: 'Puma y-400',
      price: '4999',
      imagepath: 'assets/images/shoe_2.png',
      description: 'This Shoe made by the anccient Elephants',
    ),

    Shoe(
      name: 'Puma-s500',
      price: '59999',
      description:
          'This shoe will a one of the most perfect show it made by the S-400 systems',
      imagepath: 'assets/images/shoe_1.png',
    ),
  ];

  List<Shoe> usercart = [];

  List<Shoe> getShoelist() {
    return shoeshop;
  }

  void additem(Shoe shoe) {
    usercart.add(shoe);
    notifyListeners();
  }

  void removeitem(Shoe shoe) {
    usercart.remove(shoe);
    notifyListeners();
  }
}
