import 'package:flutter/cupertino.dart';

import 'package:flutter/widgets.dart';

///底部弹框
class BottomCustomAlterWidget extends StatefulWidget {
  final confirmCallback;

  final title;

  final option1;

  final option2;

  const BottomCustomAlterWidget(
      this.confirmCallback, this.title, this.option1, this.option2);

  @override
  _BottomCustomAlterWidgetState createState() =>
      _BottomCustomAlterWidgetState();
}

class _BottomCustomAlterWidgetState extends State<BottomCustomAlterWidget> {
  final controller = TextEditingController();

  String inputValue = "";

  @override
  Widget build(BuildContext context) {
    return CupertinoActionSheet(
      ///底部弹出的提示框

      title: Text(
        widget.title,
        style: TextStyle(fontSize: 22),
      ),

      actions: [
        CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);

              widget.confirmCallback(widget.option1);
            },
            child: Text(widget.option1)),
        CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);

              widget.confirmCallback(widget.option2);
            },
            child: Text(widget.option2)),
      ],

      cancelButton: CupertinoActionSheetAction(
        onPressed: () {
          Navigator.pop(context);
        },
        child: Text('取消'),
      ),
    );
  }
}
