import 'package:flutter/material.dart';

class DisputeStatus extends StatefulWidget {
  final String value;
  final String text;
  final Color color;

  const DisputeStatus(
      {super.key,
        required this.text,
        required this.value,
        required this.color});

  @override
  DisputeStatusState createState() => DisputeStatusState();
}

class DisputeStatusState extends State<DisputeStatus> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(width: 5, color: widget.color),
                shape: BoxShape.circle,
              ),
              child: Text(widget.value, style: TextStyle(color: widget.color),),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              widget.text,
              style: TextStyle(color: widget.color, fontSize: 12),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10)
          ],
        ));
  }
}
