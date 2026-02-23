import 'package:flutter/material.dart';

import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({super.key, required this.controller});

  final DownloadController controller;

  // TODO

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          width: double.infinity,
          height: 70,
          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
          margin: EdgeInsets.only(bottom: 50),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(controller.ressource.name),
                  Text(controller.getProgressText()),
                ],
              ),
              _buildIcon(),
            ],
          ),
        );
      },
    );
    // TODO
  }

  Widget _buildIcon() {
    return IconButton(
      onPressed: controller.handleIconTap,
      icon: Icon(controller.getIcon()),
    );
  }
}
