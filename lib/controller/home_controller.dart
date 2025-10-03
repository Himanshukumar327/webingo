import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:webingo_infotech_assignment/model/plan_model.dart';

class HomeController extends GetxController {
  // 🟡 Observable values
  final selectedDate = DateTime(2025, 11, 25).obs;
  final plans = <Plan>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPlans(); // 📅 Load default date plans
  }

  // 📅 Change date and refetch
  void changeDate(DateTime date) {
    selectedDate.value = date;
    fetchPlans();
  }

  // 🔄 Fetch plans for selectedDate
  Future<void> fetchPlans() async {
    isLoading.value = true;
    errorMessage.value = '';

    final date = selectedDate.value;
    final formattedDate = "${date.year}-${_pad(date.month)}-${_pad(date.day)}";

    try {
      final url = Uri.parse("https://fitness.wigian.in/user_plan_api.php?date=$formattedDate");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final List data = decoded['plans'] ?? [];

        plans.assignAll(data.map((e) => Plan.fromJson(e)).toList());
      } else {
        errorMessage.value = 'Failed to load: ${response.reasonPhrase}';
      }
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  String _pad(int n) => n.toString().padLeft(2, '0');
}
