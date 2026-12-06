import 'package:flutter/material.dart';

import '../../../../application/app_colors.dart';
import '../../data/models/my_book_model.dart';

class MyBookCard extends StatelessWidget {
  final MyBookModel book;

  const MyBookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        AspectRatio(
          aspectRatio: 0.78,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: book.coverUrl == null
                ? Container(
                    color: AppColors.borderColor,
                    child: const Icon(Icons.menu_book_outlined, size: 42),
                  )
                : Image.network(
                    book.coverUrl!,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (
                          BuildContext context,
                          Object error,
                          StackTrace? stackTrace,
                        ) {
                          return const Center(
                            child: Icon(Icons.broken_image_outlined, size: 42),
                          );
                        },
                  ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: .start,
          children: [
            Expanded(
              child: Text(
                book.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            if (book.listingType == 'sell' && book.price != null)
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Text(
                  '৳${book.price!.toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: AppColors.themeColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          book.author,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
