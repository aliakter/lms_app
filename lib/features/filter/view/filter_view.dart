import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/custom_widgets/custom_button.dart';
import 'package:lms_app/features/filter/controller/filter_controller.dart';

class FilterView extends GetView<FilterController> {
  const FilterView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: EdgeInsets.all(12),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Filter",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF5D2802),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.close, color: Color(0xFF5D2802)),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "By Topic",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF454F5B),
                    fontSize: 12,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF454F5B),
                ),
              ],
            ),
            SizedBox(height: 6),
            Obx(
              () => Wrap(
                spacing: 10,
                children: controller.topics.map((e) {
                  final selected = controller.selectedTopics.contains(e);
                  return ChoiceChip(
                    backgroundColor: Colors.white,
                    selectedColor: Color(0xFF037FFF),
                    labelStyle: TextStyle(color: Color(0xFF454F5B)),
                    label: Text(e, style: TextStyle(color: Color(0xFF454F5B))),
                    selected: selected,
                    onSelected: (_) => controller.toggleTopic(e),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "More",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF454F5B),
                    fontSize: 12,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF454F5B),
                ),
              ],
            ),
            SizedBox(height: 10),
            Obx(
              () => Wrap(
                spacing: 10,
                children: controller.tags.map((e) {
                  final selected = controller.selectedTags.contains(e);
                  return ChoiceChip(
                    backgroundColor: Colors.white,
                    selectedColor: Color(0xFF037FFF),
                    labelStyle: TextStyle(color: Color(0xFF454F5B)),
                    label: Text(e, style: TextStyle(color: Color(0xFF454F5B))),
                    selected: selected,
                    onSelected: (_) => controller.toggleTopic(e),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Price Range",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF454F5B),
                    fontSize: 12,
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFF454F5B),
                ),
              ],
            ),
            SizedBox(height: 10),
            Obx(
              () => Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "USD",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF4F586D),
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        "\$${controller.priceRange.value.start.round()}",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF4F586D),
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        "\$${controller.priceRange.value.end.round()}",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF4F586D),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  RangeSlider(
                    values: controller.priceRange.value,
                    min: 0,
                    max: 200,
                    activeColor: Color(0xFF037FFF),
                    inactiveColor: Colors.grey.shade300,
                    onChanged: (val) => controller.priceRange.value = val,
                  )
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    onPressed: controller.reset,
                    text: "Reset Filter",
                    image: "",
                    color: Colors.white,
                    textColor: Color(0xFF454F5B),
                    padding: EdgeInsets.zero,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    onPressed: () {},
                    text: "Search",
                    image: "",
                    color: Color(0xFF037FFF),
                    textColor: Colors.white,
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
