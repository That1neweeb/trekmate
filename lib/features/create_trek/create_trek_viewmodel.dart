import 'package:material_ui/material_ui.dart';

class CreateTrekViewmodel extends ChangeNotifier {
  DateTime? _startDate;
  DateTime? _endDate;

  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;

  void setStartDate(DateTime date) {
    _startDate = date;

    //Reset end date if it is before the start date
    if (_endDate != null && _endDate!.isBefore(date)) {
      _endDate = null;
    }

    notifyListeners();
  }

  void setEndDate(DateTime date) {
    // Reset end date if it is before the start date
    if (_startDate != null && _startDate!.isBefore(date)) {
      _endDate = null;
      return;
    }
    _endDate = date;
    notifyListeners();
  }
}
