import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import 'package:lms_app/custom_widgets/custom_textfield.dart';
import 'package:lms_app/features/home/controller/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        "assets/images/fahmida_female.png",
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, Fahmida",
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: Color(0xFF5A5C5F),
                            ),
                          ),
                          Text(
                            "Browse or search your courses",
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF5A5C5F),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Image.asset(
                      "assets/images/shopping_cart.png",
                      height: 28,
                      width: 28,
                    ),
                    SizedBox(width: 12),
                    Stack(
                      children: [
                        Icon(
                          Icons.notifications_none_rounded,
                          color: Color(0xFF5A5C5F),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFEF4444),
                            ),
                            child: Text(
                              "0",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: controller.searchController,
                        textInputAction: TextInputAction.done,
                        hint: "Search",
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                    SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {
                        Scaffold.of(context).openEndDrawer();
                      },
                      child: Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Image.asset(
                          "assets/images/tune.png",
                          height: 24,
                          width: 24,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 22),
                Container(
                  padding: EdgeInsets.only(top: 20, left: 20, right: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF633291), Color(0xFFA855F7)],
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Discounted Courses",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Discount 50% for the first purchases",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 20),
                            CustomButton(
                              text: "Purchase Now",
                              image: "",
                              color: Color(0xFF2563EB),
                              textColor: Colors.white,
                              onPressed: () {},
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Image.asset(
                          "assets/images/teacher.png",
                          height: 150,
                          width: 137,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 22),
                sectionTitle("Top Rated Courses"),
                SizedBox(height: 8),
                categoryChips(),
                SizedBox(height: 16),
                courseCard(),
                SizedBox(height: 16),
                courseCard(),
                SizedBox(height: 16),
                Text(
                  "Show More",
                  style: TextStyle(
                    color: Color(0xFF2563EB),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 22),
                sectionTitle("Free Courses"),
                SizedBox(height: 10),
                categoryChips(),
                SizedBox(height: 10),
                courseCard(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
    );
  }

  Widget categoryChips() {
    final categories = [
      "All",
      "UX Design",
      "Python",
      "Web Design",
      "Graphic Design",
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((e) {
          return Container(
            height: 38,
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: e == "UX Design" ? Color(0xFF2563EB) : Color(0xFFEFEFEF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                e,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: e == "UX Design" ? Colors.white : Color(0xFF5A5C5F),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget courseCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            child: Image.asset(
              "assets/images/design_script.png",
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Design | Sophia Khan",
                      style: TextStyle(
                        color: Color(0xFF6366F1),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "24 hrs",
                      style: TextStyle(
                        color: Color(0xFF454F5B),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  "UX Design for Businesses",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: Color(0xFF161C24),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$20.00",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Color(0xFF161C24),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange, size: 16),
                        Text(
                          "4.5 ",
                          style: TextStyle(
                            color: Color(0xFF161C24),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "(450 reviews)",
                          style: TextStyle(
                            color: Color(0xFF637381),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
