import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../common/movies.dart';
import '../../../../utils/consts/colors/colors.dart';

class CollectionsScreen extends StatefulWidget {
  const CollectionsScreen({super.key});

  @override
  State<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends State<CollectionsScreen> {

  final List<String> languages = [
    "All",
    "Hindi",
    "English",
    "Bengali",
    "Urdu",
    "Chinese"
  ];

  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundThemColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: bottomNavigationColor,
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          flexibleSpace: SafeArea(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              alignment: Alignment.bottomCenter,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Container(
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.keyboard_arrow_left,
                            color: Colors.white,
                            size: 28.sp,
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                        ),

                        Text(
                          "Collections",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.notifications_none,
                            color: Colors.white,
                            size: 28.sp,
                          ),
                          Positioned(
                            right: 5,
                            top: 5,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 12.w),
                      CircleAvatar(
                        radius: 15,
                        backgroundImage:
                        AssetImage("assets/images/home_img/person.png",),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
           children: [

             SizedBox(
               height: 10.h,
             ),

            Container(
          height: 30.h,
          margin: EdgeInsets.symmetric(horizontal: 10.w),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: languages.length,
            itemBuilder: (context, index) {
              bool isSelected = index == selectedIndex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(left: 10.w, right: 10.w),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: isSelected ? customTextFieldButtonColor : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Text(
                    languages[index],
                    style: TextStyle(
                      color: isSelected ? customTextFieldButtonColor : customTextFieldTextColor,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

             SizedBox(
               height: 20.h,
             ),





        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          child: StaggeredGrid.count(
            crossAxisCount: 3,
            mainAxisSpacing: 10.h,
            crossAxisSpacing: 10.w,
            children: List.generate(movies.length, (index) {
              final isFirst = index == 0;
              return StaggeredGridTile.count(
                crossAxisCellCount: isFirst ? 2 : 1,
                mainAxisCellCount: isFirst ? 2 : 1,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                    image: DecorationImage(
                      image: NetworkImage(movies[index]['bannerImage']!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            }),
          ),
        )

           ],
        ),
      ),
    );
  }
}
