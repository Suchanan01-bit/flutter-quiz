import 'package:flutter/material.dart';

class Answer1{
  final String user;
  final String initial;
  final String content;
  final Color color;
  final int likes;
  final String time;
  final Answer1? reply;

  Answer1({
    required this.user,
    required this.initial,
    required this.content,
    required this.color,
    this.likes = 0,
    this.time = '1h',
    this.reply,
  });
}
final List<Answer1> sampleAnswers = [
  Answer1(
    user: 'John Doe',
    initial: 'JD',
    content: 'นี่คือตัวอย่างความคิดเห็นแรกครับ ดูดีมากๆ เลย',
    color: Colors.blue[800]!,
    likes: 22,
    time: '1h',
    reply: Answer1(user: 'suchanan', initial: 'b', content: 'awesome', color: Colors.blue), 
  ),
  Answer1(
    user: 'Jane Smith',
    initial: 'JS',
    content: 'ฉันคิดว่าเราควรเพิ่มฟีเจอร์ A, B, และ C เข้าไปด้วยนะคะ',
    color: Colors.green[600]!,
    likes: 14,
    time: '45m',
    reply: null, 
  ),
  Answer1(
    user: 'Somsak',
    initial: 'S',
    content: 'ขอลองทดสอบระบบหน่อยครับ',
    color: Colors.orange[700]!,
    likes: 2,
    time: '10m',
   
  ),
];
class CommentThreadScreen extends StatelessWidget {
  const CommentThreadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comment Thread'),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: sampleAnswers.length,
        itemBuilder: (context, index) {
          final comment = sampleAnswers[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommentCard(comment: comment),
                if (comment.reply != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 48.0, top: 8.0),
                    child: ReplyCard(comment: comment.reply!),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
class UseAvatar extends StatelessWidget{
  final String initial;
  final Color color;

  
  const UseAvatar({
    super.key,
    required this.initial,
    required this.color,

  });
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius:18,
      backgroundColor: color,
      child: Text(
        initial,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        )
      ),
    );
  }
}
class CommentCard extends StatelessWidget {
  final Answer1 comment;

  const CommentCard({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UseAvatar(initial: comment.initial, color: comment.color),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    comment.user,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(comment.content),
                ],
              ),
            ),
            Text(
              comment.time,
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ],
        ),
        
        // Action Bar (Like/Reply)
        Padding(
          padding: const EdgeInsets.only(left: 48.0, top: 4.0),
          child: Row(
            children: [
              // Like Button
              Row(
                children: [
                  const Icon(Icons.thumb_up_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    comment.likes.toString(),
                    style: TextStyle(color: Colors.grey[700], fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              // Reply Button
              Row(
                children: [
                  const Icon(Icons.comment_outlined, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    'Reply',
                    style: TextStyle(color: Colors.grey[700], fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class ReplyCard extends StatelessWidget {
  final Answer1 comment;

  const ReplyCard({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UseAvatar(initial: comment.initial, color: comment.color),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    comment.user,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(comment.content),
                ],
              ),
            ),
            Text(
              comment.time,
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}