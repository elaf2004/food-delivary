import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery/features/chat/bloc/chat_event.dart';
import 'package:food_delivery/features/chat/bloc/chat_state.dart';
import '../bloc/chat_bloc.dart'; // عدل المسار حسب مشروعك

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatBloc()..add(LoadChats()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Chat List"),
          centerTitle: true,
          elevation: 0,
        ),
        body: BlocBuilder<ChatBloc, ChatState>(
          builder: (context, state) {
            if (state is ChatLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ChatLoaded) {
              return ListView(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      "All Message",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  ...List.generate(state.chats.length, (i) {
                    final chat = state.chats[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundImage: NetworkImage(
                          chat["avatar"]?.toString() ?? '',
                        ),
                        radius: 24,
                      ),
                      title: Text(
                        chat["name"]?.toString() ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(chat["message"]?.toString() ?? ''),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            chat["time"]?.toString() ?? '',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          if (chat["seen"] == true)
                            const Icon(
                              Icons.done_all,
                              color: Colors.orange,
                              size: 18,
                            ),
                          if (chat["unread"] != null &&
                              chat["unread"] is int &&
                              (chat["unread"] as int) > 0)
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.orange,
                              ),
                              child: Text(
                                chat["unread"].toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ],
              );
            } else if (state is ChatError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
