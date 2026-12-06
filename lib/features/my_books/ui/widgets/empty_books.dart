import 'package:flutter/material.dart';

import '../../../../application/assets_path.dart';

class EmptyBooksWidget extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        spacing: 6,
        mainAxisAlignment: .center,
        children: [
          Image.asset(AssetsPath.emptyFolder, width: 160),
          Text(
            "Nothing Uploaded",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            "You can upload your books here and people can buy the books",
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}