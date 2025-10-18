import 'package:flutter/material.dart';
import 'package:hyper_ui/core.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

showLoading({
  String? message,
}) async {
  await showDialog<void>(
    context: globalContext,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.2),
              ),
              child: Center(
                child: LoadingAnimationWidget.threeRotatingDots(
                  color: primaryColor,
                  size: 80,
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}

hideLoading() async {
  GetHelper.back();
}
