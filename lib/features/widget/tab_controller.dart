import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/favourite.dart';
import 'package:hlsflow/features/widget/history.dart';
import 'package:hlsflow/theme/theme_font.dart';

class SessionTab extends StatefulWidget {
  final bool isSelectionMode;
  final Set<int> selectedIndex;
  final Function(int) onItemTap;
  final Function(int) onItemLongPress;
  const SessionTab({
    super.key,
    required this.isSelectionMode,
    required this.selectedIndex,
    required this.onItemTap,
    required this.onItemLongPress,
  });

  @override
  State<SessionTab> createState() => _SessionTabState();
}

class _SessionTabState extends State<SessionTab> {
  final List<String> tabs = ['History', 'Favourites'];

  int selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 10),
          height: 50,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(2, (index) {
              bool isSelected = selectedTab == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedTab = index;
                    });
                  },
                  child: Center(
                    child: Text(
                      tabs[index],
                      style: isSelected
                          ? ThemeFont.labelText.copyWith(color: Colors.blue)
                          : ThemeFont.labelText,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        Expanded(
          child: IndexedStack(
            index: selectedTab,
            children: [
              History(
              isSelectionMode: widget.isSelectionMode,
              selectedIndex: widget.selectedIndex,
              onItemTap: widget.onItemTap,
              onItemLongPress:  widget.onItemLongPress,
              ),
              Favourite(),
            ],
          ),
        ),
      ],
    );
  }
}
