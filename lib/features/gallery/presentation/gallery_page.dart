import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gallery/features/gallery/presentation/new/new_page.dart';
import 'package:gallery/features/gallery/presentation/popular/popular_page.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: _MyAppBar(),
        body: TabBarView(
          children: [NewPage(), PopularPage()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/home_icon.svg',
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/camera_icon.svg',
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                'assets/icons/user_filled_icon.svg',
              ),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}

class _MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _MyAppBar();

  @override
  Size get preferredSize => const Size.fromHeight(120);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,

      title: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
        ),
        child: Container(
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F3F3),
            borderRadius: BorderRadius.circular(28),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(
                color: Color(0xFF7A7A7E),
              ),
              border: InputBorder.none,
              prefixIcon: Icon(
                Icons.search,
                color: Color(0xFF7A7A7E),
              ),
            ),
          ),
        ),
      ),

      bottom: const TabBar(
        labelColor: Color(0xFF1D1D1D),
        unselectedLabelColor: Color(0xFFB3B3B3),
        indicatorColor: Color(0xFFCF497E),
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: [
          Tab(text: 'New'),
          Tab(text: 'Popular'),
        ],
      ),
    );
  }
}
