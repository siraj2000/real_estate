import 'package:flutter/foundation.dart';
import '../models/message_model.dart';
import '../services/mock_data_service.dart';

class ChatProvider extends ChangeNotifier {
  final List<MessageModel> conversations = MockDataService.messages;
  bool isLoading = false;
}
