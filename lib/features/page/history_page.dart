import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/tab_controller.dart';
import 'package:hlsflow/preferences/video_data.dart';
import 'package:hlsflow/theme/theme_font.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  bool isSelectionMode = false;
  final Set<int> selectedIndex = {};

  //onToogle mode
  void onToogleMode(bool enable) {
    setState(() {
      isSelectionMode = enable;
      if (!enable) selectedIndex.clear();
    });
  }

  //onLongPress
  void _onItemLongPress(int index) {
    setState(() {
      isSelectionMode = true;
      selectedIndex.add(index);
    });
  }

  //onTap
  void onItemTap(int index) {
    setState(() {
      if (selectedIndex.contains(index)) {
        selectedIndex.remove(index);
      } else {
        selectedIndex.add(index);
      }

      if (selectedIndex.isEmpty) {
        isSelectionMode = false;
      }
    });
  }

  //void selectAll
  void selectAll() {
    setState(() {
      if (selectedIndex.length == videos.length) {
        selectedIndex.clear();
      } else {
        selectedIndex.addAll(List.generate(videos.length, (index) => index));
      }
    });
  }

  //delete selected
  void deleteSelected() async {
    // Step 1️⃣: Confirmation dialog
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Center(
            child: ThemeFont.text(
              'Delete selected videos?',
              style: ThemeFont.labelText,
            ),
          ),
          content: ThemeFont.text(
            'Are you sure you want to delete selected videos?',
            style: ThemeFont.title,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: ThemeFont.text(
                "Cancel",
                style: ThemeFont.buttonText,
                color: Colors.grey,
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: ThemeFont.text(
                "Delete",
                style: ThemeFont.buttonText,
                color: Colors.blue,
              ),
            ),
          ],
        );
      },
    );

    if (confirm != true) return; // user ne cancel kiya

    // Step 2️⃣: Backup deleted videos for undo
    final deletedVideos = <Map<String, dynamic>>[];
    var sortedIndex = selectedIndex.toList()..sort((a, b) => b - a);

    for (var index in sortedIndex) {
      deletedVideos.add({'index': index, 'video': videos[index]});
    }

    // Step 3️⃣: Delete videos from list
    setState(() {
      for (var index in sortedIndex) {
        videos.removeAt(index);
      }
      selectedIndex.clear();
      isSelectionMode = false;
    });

    // Step 4️⃣: Show Snackbar with Undo option
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Videos deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              for (var item in deletedVideos.reversed) {
                videos.insert(item['index'], item['video']);
              }
            });
          },
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Theme.of(context);

    return Scaffold(
      appBar: _buildAppBar(),
      body: SessionTab(
        isSelectionMode: isSelectionMode,
        selectedIndex: selectedIndex,
        onItemLongPress: _onItemLongPress,
        onItemTap: onItemTap,
      ),
    );
  }

  AppBar _buildAppBar() {
    if (isSelectionMode) {
      return AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            setState(() {
              isSelectionMode = false;
              selectedIndex.clear();
            });
          },
        ),
        title: Text('${selectedIndex.length} selected'),
        actions: [
          IconButton(icon: const Icon(Icons.select_all), onPressed: selectAll),
          IconButton(icon: const Icon(Icons.delete), onPressed: deleteSelected),
        ],
      );
    } else {
      return AppBar(
        centerTitle: true,
        title: ThemeFont.text('My Space', style: ThemeFont.appBar),
      );
    }
  }
}
