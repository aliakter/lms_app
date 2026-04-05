import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterController extends GetxController {
  var selectedTopics = <String>[].obs;
  var selectedTags = <String>[].obs;
  var priceRange = RangeValues(75, 150).obs;

  final topics = [
    'Web Design',
    'Graphics',
    'Art & Media',
    'Product Design'
  ];

  final tags = [
    'Popular',
    'Free',
    'Discounted',
    'New',
    'Denim'
  ];

  void toggleTopic(String topic) {
    if (selectedTopics.contains(topic)) {
      selectedTopics.remove(topic);
    } else {
      selectedTopics.add(topic);
    }
  }

  void toggleTag(String tag) {
    if (selectedTags.contains(tag)) {
      selectedTags.remove(tag);
    } else {
      selectedTags.add(tag);
    }
  }

  void reset() {
    selectedTopics.clear();
    selectedTags.clear();
    priceRange.value = RangeValues(75, 150);
  }
}