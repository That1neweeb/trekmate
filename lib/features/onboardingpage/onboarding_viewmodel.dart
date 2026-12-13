import 'package:material_ui/material_ui.dart';

class OnboardingViewModel extends ChangeNotifier {
  int currentPage = 0;

  final int totalPages = 3;

  bool get isLastPage => currentPage == totalPages - 1;

  void onPageChanged(int index) {
    currentPage = index;
    notifyListeners();
  }
}
