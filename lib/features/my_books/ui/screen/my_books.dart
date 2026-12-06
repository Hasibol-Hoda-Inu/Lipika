import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../application/app_colors.dart';
import '../../../../application/routes/app_route_const.dart';
import '../../../common/ui/widgets/app_snackbar.dart';
import '../../data/models/my_book_model.dart';
import '../controllers/get_book_data_controller.dart';
import '../widgets/empty_books.dart';
import '../widgets/my_book_card.dart';

class MyBooks extends StatefulWidget {
  const MyBooks({super.key});

  @override
  State<MyBooks> createState() => _MyBooksState();
}

class _MyBooksState extends State<MyBooks> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _getMyBooks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Books"), centerTitle: true),
      body: buildMyBooksGrid(),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapUploadBookScreen,
        backgroundColor: AppColors.themeColor,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _getMyBooks() async {
    final GetBookDataController controller = context
        .read<GetBookDataController>();
    final bool isSuccess = await controller.loadMyBooks();

    if (!mounted) return;
    if (isSuccess) {
      AppSnackBar.show(
        context,
        message: "My Books are loaded successfully",
        type: SnackBarType.success,
      );
    } else {
      AppSnackBar.show(
        context,
        message: controller.error ?? "Unable to load books.",
        type: SnackBarType.error,
      );
    }
  }

  Widget buildMyBooksGrid() {
    return Consumer<GetBookDataController>(
      builder: (context, controller, child) {
            if (controller.isLoading && controller.myBooks.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.error != null && controller.myBooks.isEmpty) {
              return Center(child: Text(controller.error!));
            }

            final List<MyBookModel> books = controller.myBooks;

            if (books.isEmpty) {
              return const EmptyBooksWidget();
            }

            return RefreshIndicator(
              onRefresh: () => _getMyBooks(),
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.52,
                ),
                itemCount: books.length,
                itemBuilder: (BuildContext context, int index) {
                  return MyBookCard(book: books[index]);
                },
              ),
            );
          },
    );
  }

  void _onTapUploadBookScreen() {
    GoRouter.of(context).pushNamed(AppRouteConst.uploadBookRouteName);
  }
}

