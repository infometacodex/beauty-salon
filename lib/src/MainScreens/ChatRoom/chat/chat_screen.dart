// // import 'package:camera/camera.dart';
// // import 'package:chatapp/CustomUI/CameraUI.dart';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:socket_io_client/socket_io_client.dart' as IO;
// import 'new/Model/ChatModel.dart';
// import 'new/Model/MessageModel.dart';
// import 'new/OwnMessgaeCrad.dart';
// import 'new/ReplyCard.dart';
//
// class ChatScreen extends StatefulWidget {
//   ChatScreen({Key key, this.chatModel, this.sourchat}) : super(key: key);
//   final ChatModel chatModel;
//   final ChatModel sourchat;
//
//   @override
//   _ChatScreenState createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   bool show = false;
//   FocusNode focusNode = FocusNode();
//   bool sendButton = false;
//   List<MessageModel> messages = [];
//   TextEditingController _controller = TextEditingController();
//   ScrollController _scrollController = ScrollController();
//   IO.Socket socket;
//   @override
//   void initState() {
//     super.initState();
//     // connect();
//
//     focusNode.addListener(() {
//       if (focusNode.hasFocus) {
//         setState(() {
//           show = false;
//         });
//       }
//     });
//     connect();
//   }
//
//   void connect() {
//     // MessageModel messageModel = MessageModel(sourceId: widget.sourceChat.id.toString(),targetId: );
//     socket = IO.io("http://192.168.0.106:5000", <String, dynamic>{
//       "transports": ["websocket"],
//       "autoConnect": false,
//     });
//     socket.connect();
//     socket.emit("signin", widget.sourchat.id);
//     socket.onConnect((data) {
//       print("Connected");
//       socket.on("message", (msg) {
//         print(msg);
//         setMessage("destination", msg["message"]);
//         _scrollController.animateTo(_scrollController.position.maxScrollExtent,
//             duration: Duration(milliseconds: 300), curve: Curves.easeOut);
//       });
//     });
//     print(socket.connected);
//   }
//
//   void sendMessage(String message, int sourceId, int targetId) {
//     setMessage("source", message);
//     socket.emit("message",
//         {"message": message, "sourceId": sourceId, "targetId": targetId});
//   }
//
//   void setMessage(String type, String message) {
//     MessageModel messageModel = MessageModel(
//         type: type,
//         message: message,
//         time: DateTime.now().toString().substring(10, 16));
//     print(messages);
//
//     setState(() {
//       messages.add(messageModel);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Image.asset(
//           "assets/whatsapp_Back.png",
//           height: MediaQuery.of(context).size.height,
//           width: MediaQuery.of(context).size.width,
//           fit: BoxFit.cover,
//         ),
//         Scaffold(
//           backgroundColor: Colors.transparent,
//           appBar: PreferredSize(
//             preferredSize: Size.fromHeight(60),
//             child: AppBar(
//               leadingWidth: 70,
//               titleSpacing: 0,
//               leading: InkWell(
//                 onTap: () {
//                   Navigator.pop(context);
//                 },
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.arrow_back,
//                       size: 24,
//                     ),
//                     CircleAvatar(
//                       child: SvgPicture.asset(
//                         widget.chatModel.isGroup
//                             ? "assets/groups.svg"
//                             : "assets/person.svg",
//                         color: Colors.white,
//                         height: 36,
//                         width: 36,
//                       ),
//                       radius: 20,
//                       backgroundColor: Colors.blueGrey,
//                     ),
//                   ],
//                 ),
//               ),
//               title: InkWell(
//                 onTap: () {},
//                 child: Container(
//                   margin: EdgeInsets.all(6),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.start,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         widget.chatModel.name,
//                         style: TextStyle(
//                           fontSize: 18.5,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       Text(
//                         "last seen today at 12:05",
//                         style: TextStyle(
//                           fontSize: 13,
//                         ),
//                       )
//                     ],
//                   ),
//                 ),
//               ),
//               actions: [
//                 IconButton(icon: Icon(Icons.videocam), onPressed: () {}),
//                 IconButton(icon: Icon(Icons.call), onPressed: () {}),
//                 PopupMenuButton<String>(
//                   padding: EdgeInsets.all(0),
//                   onSelected: (value) {
//                     print(value);
//                   },
//                   itemBuilder: (BuildContext contesxt) {
//                     return [
//                       PopupMenuItem(
//                         child: Text("View Contact"),
//                         value: "View Contact",
//                       ),
//                       PopupMenuItem(
//                         child: Text("Media, links, and docs"),
//                         value: "Media, links, and docs",
//                       ),
//                       PopupMenuItem(
//                         child: Text("Whatsapp Web"),
//                         value: "Whatsapp Web",
//                       ),
//                       PopupMenuItem(
//                         child: Text("Search"),
//                         value: "Search",
//                       ),
//                       PopupMenuItem(
//                         child: Text("Mute Notification"),
//                         value: "Mute Notification",
//                       ),
//                       PopupMenuItem(
//                         child: Text("Wallpaper"),
//                         value: "Wallpaper",
//                       ),
//                     ];
//                   },
//                 ),
//               ],
//             ),
//           ),
//           body: Container(
//             height: MediaQuery.of(context).size.height,
//             width: MediaQuery.of(context).size.width,
//             child: WillPopScope(
//               child: Column(
//                 children: [
//                   Expanded(
//                     // height: MediaQuery.of(context).size.height - 150,
//                     child: ListView.builder(
//                       shrinkWrap: true,
//                       controller: _scrollController,
//                       itemCount: messages.length + 1,
//                       itemBuilder: (context, index) {
//                         if (index == messages.length) {
//                           return Container(
//                             height: 70,
//                           );
//                         }
//                         if (messages[index].type == "source") {
//                           return OwnMessageCard(
//                             message: messages[index].message,
//                             time: messages[index].time,
//                           );
//                         } else {
//                           return ReplyCard(
//                             message: messages[index].message,
//                             time: messages[index].time,
//                           );
//                         }
//                       },
//                     ),
//                   ),
//                   Align(
//                     alignment: Alignment.bottomCenter,
//                     child: Container(
//                       height: 70,
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 width: MediaQuery.of(context).size.width - 60,
//                                 child: Card(
//                                   margin: EdgeInsets.only(
//                                       left: 2, right: 2, bottom: 8),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(25),
//                                   ),
//                                   child: TextFormField(
//                                     controller: _controller,
//                                     focusNode: focusNode,
//                                     textAlignVertical: TextAlignVertical.center,
//                                     keyboardType: TextInputType.multiline,
//                                     maxLines: 5,
//                                     minLines: 1,
//                                     onChanged: (value) {
//                                       if (value.length > 0) {
//                                         setState(() {
//                                           sendButton = true;
//                                         });
//                                       } else {
//                                         setState(() {
//                                           sendButton = false;
//                                         });
//                                       }
//                                     },
//                                     decoration: InputDecoration(
//                                       border: InputBorder.none,
//                                       hintText: "Type a message",
//                                       hintStyle: TextStyle(color: Colors.grey),
//                                       prefixIcon: IconButton(
//                                         icon: Icon(
//                                           show
//                                               ? Icons.keyboard
//                                               : Icons.emoji_emotions_outlined,
//                                         ),
//                                         onPressed: () {
//                                           if (!show) {
//                                             focusNode.unfocus();
//                                             focusNode.canRequestFocus = false;
//                                           }
//                                           setState(() {
//                                             show = !show;
//                                           });
//                                         },
//                                       ),
//                                       suffixIcon: Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           IconButton(
//                                             icon: Icon(Icons.attach_file),
//                                             onPressed: () {
//                                               showModalBottomSheet(
//                                                   backgroundColor:
//                                                   Colors.transparent,
//                                                   context: context,
//                                                   builder: (builder) =>
//                                                       bottomSheet());
//                                             },
//                                           ),
//                                           IconButton(
//                                             icon: Icon(Icons.camera_alt),
//                                             onPressed: () {
//                                               // Navigator.push(
//                                               //     context,
//                                               //     MaterialPageRoute(
//                                               //         builder: (builder) =>
//                                               //             CameraApp()));
//                                             },
//                                           ),
//                                         ],
//                                       ),
//                                       contentPadding: EdgeInsets.all(5),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                   bottom: 8,
//                                   right: 2,
//                                   left: 2,
//                                 ),
//                                 child: CircleAvatar(
//                                   radius: 25,
//                                   backgroundColor: Color(0xFF128C7E),
//                                   child: IconButton(
//                                     icon: Icon(
//                                       sendButton ? Icons.send : Icons.mic,
//                                       color: Colors.white,
//                                     ),
//                                     onPressed: () {
//                                       if (sendButton) {
//                                         _scrollController.animateTo(
//                                             _scrollController
//                                                 .position.maxScrollExtent,
//                                             duration:
//                                             Duration(milliseconds: 300),
//                                             curve: Curves.easeOut);
//                                         sendMessage(
//                                             _controller.text,
//                                             widget.sourchat.id,
//                                             widget.chatModel.id);
//                                         _controller.clear();
//                                         setState(() {
//                                           sendButton = false;
//                                         });
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           show ? emojiSelect() : Container(),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               onWillPop: () {
//                 if (show) {
//                   setState(() {
//                     show = false;
//                   });
//                 } else {
//                   Navigator.pop(context);
//                 }
//                 return Future.value(false);
//               },
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget bottomSheet() {
//     return Container(
//       height: 278,
//       width: MediaQuery.of(context).size.width,
//       child: Card(
//         margin: const EdgeInsets.all(18.0),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   iconCreation(
//                       Icons.insert_drive_file, Colors.indigo, "Document"),
//                   SizedBox(
//                     width: 40,
//                   ),
//                   iconCreation(Icons.camera_alt, Colors.pink, "Camera"),
//                   SizedBox(
//                     width: 40,
//                   ),
//                   iconCreation(Icons.insert_photo, Colors.purple, "Gallery"),
//                 ],
//               ),
//               SizedBox(
//                 height: 30,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   iconCreation(Icons.headset, Colors.orange, "Audio"),
//                   SizedBox(
//                     width: 40,
//                   ),
//                   iconCreation(Icons.location_pin, Colors.teal, "Location"),
//                   SizedBox(
//                     width: 40,
//                   ),
//                   iconCreation(Icons.person, Colors.blue, "Contact"),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget iconCreation(IconData icons, Color color, String text) {
//     return InkWell(
//       onTap: () {},
//       child: Column(
//         children: [
//           CircleAvatar(
//             radius: 30,
//             backgroundColor: color,
//             child: Icon(
//               icons,
//               // semanticLabel: "Help",
//               size: 29,
//               color: Colors.white,
//             ),
//           ),
//           SizedBox(
//             height: 5,
//           ),
//           Text(
//             text,
//             style: TextStyle(
//               fontSize: 12,
//               // fontWeight: FontWeight.w100,
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget emojiSelect() {
//     // return EmojiPicker(
//     //     rows: 4,
//     //     columns: 7,
//     //     onEmojiSelected: (emoji, category) {
//     //       print(emoji);
//     //       setState(() {
//     //         _controller.text = _controller.text + emoji.emoji;
//     //       });
//     //     });
//   }
// }
//
//












import 'package:beauty_salon/src/MainScreens/ChatRoom/chat/models/chat_model.dart';
import 'package:beauty_salon/src/Repository/networkUtlis.dart';
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart';

class ChatScreen extends StatefulWidget {
  final String username;
  const ChatScreen({
    Key key,
    @required this.username,
  }) : super(key: key);

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatModel> _messages = [];

  final bool _showSpinner = false;
  final bool _showVisibleWidget = false;
  final bool _showErrorIcon = false;

  void setStateIfMounted(f) {
    if (mounted) setState(f);
  }

  Socket socket;

  @override
  void initState() {
    try {
      socket =
          io("https://blooming-coast-89347.herokuapp.com/", <String, dynamic>{
        "transports": ["websocket"],
        "autoConnect": false,
      });

      socket.connect();

      socket.on('connect', (data) {
        debugPrint('connected');
        print(socket.connected);
        print("socket.connected");
      });

      socket.on('message', (data) {
        var message = ChatModel.fromJson(data);
          setStateIfMounted(() {
            _messages.add(message);
          });

        print(",kjhgfdxzxcfghj" + data.toString());
      });

      socket.onDisconnect((_) => debugPrint('disconnect'));
    } catch (e) {
      print(e);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
          centerTitle: true,
          title: const Text('Chat Screen'),
          backgroundColor: const Color(0xFF271160)),
      body: SafeArea(
        child: Container(
          color: const Color(0xFFEAEFF2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Flexible(
                child: MediaQuery.removePadding(
                  context: context,
                  removeTop: true,
                  child: ListView.builder(
                    controller: _scrollController,
                    physics: const BouncingScrollPhysics(),
                    reverse: _messages.isEmpty ? false : true,
                    itemCount: 1,
                    shrinkWrap: false,
                    itemBuilder: (BuildContext context, int index) {
                      return Padding(
                        padding: const EdgeInsets.only(
                            top: 10, left: 10, right: 10, bottom: 3),
                        child: Column(
                          mainAxisAlignment: _messages.isEmpty
                              ? MainAxisAlignment.center
                              : MainAxisAlignment.start,
                          children: <Widget>[
                            Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: _messages.map((message) {
                                  print(message);
                                  return ChatBubble(
                                    date: message.sentAt,
                                    message: message.message,
                                    // isMe: message.id == socket.id,
                                    isMe: message.id == socket.id,
                                  );
                                }).toList()),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.only(
                    bottom: 10, left: 20, right: 10, top: 5),
                child: Row(
                  children: <Widget>[
                    Flexible(
                      child: Container(
                        child: TextField(
                          minLines: 1,
                          maxLines: 5,
                          controller: _messageController,
                          textCapitalization: TextCapitalization.sentences,
                          decoration: const InputDecoration.collapsed(
                            hintText: "Type a message",
                            hintStyle: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 43,
                      width: 42,
                      child: FloatingActionButton(
                        backgroundColor: const Color(0xFF271160),
                        onPressed: () async {
                          if (_messageController.text.trim().isNotEmpty) {
                            String message = _messageController.text.trim();

                            socket.emit(
                                "message",
                                ChatModel(
                                        id: socket.id,
                                        // id: NetworkUtil.userModel.member.userId,
                                        to: "4",
                                        message: message,
                                        username: widget.username,
                                        sentAt: DateTime.now()
                                            .toLocal()
                                            .toString()
                                            .substring(0, 16))
                                    .toJson());
                            print("ggggggggg" + socket.id.toString());
                            _messageController.clear();
                          }
                        },
                        mini: true,
                        child: Transform.rotate(
                            angle: 5.79449,
                            child: const Icon(Icons.send, size: 20)),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final bool isMe;
  final String message;
  final String date;

  ChatBubble({
    Key key,
    this.message,
    this.isMe = true,
    this.date,
  });
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            margin: const EdgeInsets.symmetric(vertical: 5.0),
            constraints: BoxConstraints(maxWidth: size.width * .5),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFFE3D8FF) : const Color(0xFFFFFFFF),
              borderRadius: isMe
                  ? const BorderRadius.only(
                      topRight: Radius.circular(11),
                      topLeft: Radius.circular(11),
                      bottomRight: Radius.circular(0),
                      bottomLeft: Radius.circular(11),
                    )
                  : const BorderRadius.only(
                      topRight: Radius.circular(11),
                      topLeft: Radius.circular(11),
                      bottomRight: Radius.circular(11),
                      bottomLeft: Radius.circular(0),
                    ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  message ?? '',
                  textAlign: TextAlign.start,
                  softWrap: true,
                  style:
                      const TextStyle(color: Color(0xFF2E1963), fontSize: 14),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Text(
                      date ?? '',
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                          color: Color(0xFF594097), fontSize: 9),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
