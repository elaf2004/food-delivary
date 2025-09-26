import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/features/chat/bloc/chat_event.dart';
import 'package:food_delivery/features/chat/bloc/chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(ChatLoading()) {
    on<LoadChats>((event, emit) async {
      try {
        await Future.delayed(const Duration(seconds: 1)); // simulate API call
        final dummyChats = [
          {
            "name": "Geopart Etdsien",
            "message": "Your Order Just Arrived!",
            "time": "13.47",
            "avatar": "https://i.pravatar.cc/150?img=1",
            "seen": true,
            "unread": 0,
          },
          {
            "name": "Stevano Clriover",
            "message": "Your Order Just Arrived!",
            "time": "11.23",
            "avatar": "https://i.pravatar.cc/150?img=2",
            "seen": false,
            "unread": 3,
          },
          {
            "name": "Elisia Justin",
            "message": "Your Order Just Arrived!",
            "time": "11.23",
            "avatar": "https://i.pravatar.cc/150?img=3",
            "seen": false,
            "unread": 0,
          },
        ];
        emit(ChatLoaded(dummyChats));
      } catch (e) {
        emit(ChatError("Failed to load chats"));
      }
    });
  }
}
