import 'package:flutter/foundation.dart';
import '../models/notification_model.dart';
import '../services/mock_data_service.dart';

class NotificationProvider extends ChangeNotifier {
  final List<AppNotificationModel> notifications =
      MockDataService.notifications;
  bool isLoading = false;
}
