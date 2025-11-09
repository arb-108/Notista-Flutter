import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/utils/utils.dart';
import 'package:notista/features/sample_feature/domain/entities/note/notemodel.dart';
import 'package:notista/features/sample_feature/presentation/widgets/Auth_widget/custombottomSheet.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/routes/AppRoutes.dart';
import '../../../../../core/utils/connectivityUtils.dart';
import '../../../../../core/utils/dateFormat.dart';
import '../../../../../core/utils/imageSelector.dart';
import '../../bloc/note_bloc/note_bloc.dart';

class TabbedNotesView extends StatefulWidget {
  @override
  _TabbedNotesViewState createState() => _TabbedNotesViewState();
}

class _TabbedNotesViewState extends State<TabbedNotesView>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("TAB Build");
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: TabBar(
                controller: _tabController,
                indicator: BoxDecoration(
                  color: MyColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black87,
                tabs: const [
                  Tab(text: "Notebooks"),
                  Tab(text: "Notes"),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: BlocConsumer<NoteBloc, NoteState>(
              listener: (context, state) async {
                if(state is synSuccess){
                  context.read<NoteBloc>().add(GetallnotesEvent());
                }
                if (state is NoteSuccess) {
                  context.read<NoteBloc>().add(GetallnotesEvent());
                  context.go(AppRoutes.notesScreen);
                  final connected = await isConnectedToInternet();

                  if (!mounted) return;
                  if (connected) {
                    context.read<NoteBloc>().add(syncToRemoteEvent());
                  }
                }
              },
              builder: (context, state) {
                if (state is NoteLoading) {
                  return _buildShimmerList();
                } else if (state is NotesLoaded) {
                  final notebook = state.filterednotebook.toList();
                  final note = state.filterednotes.toList();
                  print("With in List----------"+notebook.length.toString()+"-----------"+note.length.toString()+"------------");
                  return TabBarView(
                    controller: _tabController,
                    physics: NeverScrollableScrollPhysics(),
                    children: [buildItemList(notebook), buildItemList(note)],
                  );
                } else if (state is NoteFailure) {
                  return Center(child: Text("Failure"));
                } else {
                  return Center(child: Text("xxxx"));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItemList(List<Note> list) {
    if (list.isEmpty) {
      return SingleChildScrollView(
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.5, // or a fixed height
          child: Center(
            child: SizedBox(
              width: 250,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/emptylist.png'),
                  SizedBox(height: 10),
                  Text("No Record Found"),
                ],
              ),
            ),
          ),
        ),
      );
    }


    return ListView.builder(
      padding: EdgeInsets.only(bottom: 16, left: 12, right: 6, top: 6),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        return Column(
          children: [
            Slidable(
              key: ValueKey(item.title),
              endActionPane: ActionPane(
                motion: const DrawerMotion(),
                extentRatio: 0.5,
                children: [
                  SlidableAction(
                    onPressed: (_) {
                      context.read<NoteBloc>().add(PinNoteEvent(note: item));
                    },
                    backgroundColor: Colors.grey.shade500,
                    foregroundColor: Colors.white,
                    icon: item.isPinned?PhosphorIconsLight.pushPinSlash:PhosphorIconsLight.pushPin,
                    label: item.isPinned?'Unpin':'Pin',
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6),
                      bottomLeft: Radius.circular(6),
                    ),
                  ),
                  SlidableAction(
                    onPressed: (_) {
                      context.read<NoteBloc>().add(DeletenoteEvent(note: item));
                    },
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    icon: PhosphorIconsLight.trash,
                    label: 'Delete',
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(6),
                      bottomRight: Radius.circular(6),
                    ),
                  ),
                ],
              ),
              child: Container(
                margin: EdgeInsets.only(right: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFF4F6FA),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: MyColors.textDarkPrimary),
                ),
                child: ListTile(
                  onTap: () {
                    if(item.isPasswordProtected){
                      showPasswordBottomSheet(context, item);
                    }else{

                    context.push(
                      AppRoutes.notePadScreen,
                      extra: {'item': item, 'readonly': true},
                    );
                    }
                  },
                  leading: Image.asset(
                    getImageString(item.color,item.type),
                    height: 50,
                    width: 50,
                    fit: BoxFit.contain,
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.title ?? "",
                          style: TextStyle(color: MyColors.textBlack),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      if (item.isPinned)
                        Row(
                          children: [
                            Icon(
                              PhosphorIconsFill.pushPin,
                              color: Colors.yellow[800],
                              size: 20,
                            ),
                          ],
                        ),
                    ],
                  ),
                  subtitle: Text(
                    formatTimeDate(item.updatedAt),
                    style: TextStyle(color: MyColors.textDarkPrimary),
                  ),
                  trailing:(item.isPasswordProtected)?Icon(

                    PhosphorIconsLight.lock,
                    size: 20,
                    color: Colors.black,
                  ):null,
                ),
              ),
            ),
            SizedBox(height: 6),
          ],
        );
      },
    );
  }
}

Widget _buildShimmerList() {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    itemCount: 6,
    itemBuilder: (context, index) {
      return Container(
        margin: EdgeInsets.only(bottom: 12, right: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: MyColors.textDarkSecondary),
        ),
        child: Shimmer.fromColors(
          baseColor: Colors.grey.shade200,
          highlightColor: Colors.grey.shade100,
          child: ListTile(
            leading: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.white,
              ),
            ),
            title: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.white,
              ),
              height: 14,
              margin: EdgeInsets.only(bottom: 6),
            ),
            subtitle: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.white,
              ),
              height: 10,
              width: double.infinity,
            ),
            // trailing: Icon(Icons.lock, color: Colors.grey.shade300),
          ),
        ),
      );
    },
  );
}

// class Item {
//   final String title;
//   final bool isNotebook;
//   final String image;
//   final bool pinned;
//
//   Item({
//     required this.title,
//     required this.isNotebook,
//     required this.image,
//     this.pinned = false,
//   });
// }
