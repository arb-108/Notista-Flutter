import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../../core/constants/colors.dart';

class MixedListScreen extends StatelessWidget {
  final List<Item> items = [
    Item(title: "Work Notebook", isNotebook: true, image: "assets/images/redbook.png", pinned: true),
    Item(title: "Personal Notebook", isNotebook: true, image: "assets/images/brownbook.png"),
    Item(title: "Flutter Notes", isNotebook: false, image: "assets/images/bluebook.png"),
    Item(title: "Firebase Notes", isNotebook: false, image: "assets/images/notes.png"),
    Item(title: "Personal Notebook 2", isNotebook: true, image: "assets/images/brownbook.png"),
    Item(title: "Personal Notebook 3", isNotebook: true, image: "assets/images/brownbook.png"),
    Item(title: "Personal Notebook 4", isNotebook: true, image: "assets/images/brownbook.png"),
  ];

  @override
  Widget build(BuildContext context) {
    final notebooks = items.where((e) => e.isNotebook).toList();
    final notes = items.where((e) => !e.isNotebook).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        // padding: EdgeInsets.symmetric(vertical: 6,horizontal: 12),
        children: [
          if ( notebooks.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Notebook",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                      thickness: 1,
                    ),
                  ),
                ],
              ),
            ),
          ...notebooks.map((item) => Container(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFFF4F6FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: MyColors.textDarkPrimary),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.grey.withOpacity(0.4), // Shadow color
              //     spreadRadius: 1,
              //     blurRadius: 6,
              //     offset: Offset(2, 4), // Position of the shadow (x, y)
              //   ),
              // ],// Grey border
            ),
            child: ListTile(
              leading: Image.asset(item.image,
                height: 50,
                width: 50,
                fit: BoxFit.contain,
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: TextStyle(color: MyColors.textBlack,),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  SizedBox(width: 6),
                  (item.pinned)?
                  Icon(PhosphorIconsFill.pushPin, color: Colors.yellow[800], size: 20):SizedBox(),
                ],
              ),
              subtitle: Text("This is a sample note.",style: TextStyle(color: MyColors.textDarkPrimary)),
              trailing: Icon(PhosphorIconsLight.caretRight, size: 18,color: Colors.black,),
            ),
          )),
          if (notes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Notes",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                      thickness: 1,
                    ),
                  ),
                ],
              ),
            ),
          ...notes.map((item) => Container(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Color(0xFFF4F6FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: MyColors.textDarkPrimary),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.grey.withOpacity(0.4), // Shadow color
              //     spreadRadius: 1,
              //     blurRadius: 6,
              //     offset: Offset(2, 4), // Position of the shadow (x, y)
              //   ),
              // ],// Grey border
            ),
            child: ListTile(
              leading: Image.asset(item.image,
                height: 50,
                width: 50,
                fit: BoxFit.contain,
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      item.title,
                      style: TextStyle(color: MyColors.textBlack,),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  SizedBox(width: 6),
                  (item.pinned)?
                  Icon(PhosphorIconsFill.pushPin, color: Colors.yellow[800], size: 20):SizedBox(),
                ],
              ),
              subtitle: Text("This is a sample note.",style: TextStyle(color: MyColors.textDarkPrimary)),
              trailing: Icon(PhosphorIconsLight.caretRight, size: 18,color: Colors.black,),
            ),
          )),
        ],
      ),
    );
  }
}


class Item {
  final String title;
  final bool isNotebook;
  final String image;
  final bool pinned;

  Item({
    required this.title,
    required this.isNotebook,
    required this.image,
    this.pinned = false,
  });
}
