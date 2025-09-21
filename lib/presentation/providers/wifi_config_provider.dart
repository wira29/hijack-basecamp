import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/core/helper/dio_helper.dart';

final wifiConfigProvider = FutureProvider.family<bool, Map<String, String>>((
  ref,
  data,
) async {
  final dio = ref.read(dioProvider);
  try {
    final response = await dio.post(
      "http://192.168.4.1/config", // IP default ESP32 saat AP mode
      data: data,
      options: Options(headers: {"Content-Type": "application/json"}),
    );

    if (response.statusCode == 200) {
      final json = response.data;
      return json["success"] == true;
    }
    return false;
  } catch (e) {
    debugPrint("WiFi config error: $e");
    return false;
  }
});
