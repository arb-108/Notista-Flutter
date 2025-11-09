import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/constants/colors.dart';
import 'package:notista/core/routes/AppRoutes.dart';
import 'package:notista/core/utils/utils.dart';
import 'package:notista/features/sample_feature/domain/entities/auth/AppUser.dart';
import 'package:notista/features/sample_feature/presentation/bloc/Auth_bloc/auth_bloc.dart';
import 'package:notista/features/sample_feature/presentation/bloc/Auth_bloc/auth_event.dart';
import 'package:notista/features/sample_feature/presentation/bloc/note_bloc/note_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/user/userCache.dart';
import '../../../../../core/utils/connectivityUtils.dart';
import '../../../../../core/utils/dateFormat.dart';
import '../../bloc/Auth_bloc/auth_state.dart';
import '../../widgets/Auth_widget/logoutBottomSheet.dart';
import '../../widgets/note_widget/customSearchfield.dart';
import 'tab.dart';

class notesScreen extends StatefulWidget {

  notesScreen({super.key});

  @override
  State<notesScreen> createState() => _notesScreenState();
}

class _notesScreenState extends State<notesScreen> {
  final currentUser = UserCache().user;
  int selectedIndex = 0;
  late Timer _timer;

  @override
  void initState() {
    final noteBloc = context.read<NoteBloc>();
    // noteBloc.add(syncFromRemoteEvent());
    noteBloc.add(GetallnotesEvent());
    _timer = Timer.periodic(Duration(minutes: 1), (timer) async {
      final connected = await isConnectedToInternet();
      if (connected) {
        noteBloc.add(syncToRemoteEvent());
      }
    });
    super.initState();
  }


  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 0,

        title: Row(
          children: [
            const SizedBox(width: 8),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey, width: 1),
              ),
              child: InkWell(
                onTap: (){
                  showLogOutBottomSheet(context);
                },
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.white,
                  child: Icon(
                    PhosphorIconsLight.user,
                    color: Colors.grey,
                    size: 24,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hey I am',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
                Text(
                  currentUser?.name ?? '',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: Icon(PhosphorIconsLight.bell, color: Colors.black87),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(PhosphorIconsLight.power, color: Colors.black87),
            onPressed: () {
              // context.read<AuthBloc>()..add(Logout());
              // context.go(AppRoutes.loginScreen);
              showLogOutBottomSheet(context);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Today's Task",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          formatCustomDate(DateTime.now()),
                          style: TextStyle(color: MyColors.textDarkPrimary),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.push(
                        AppRoutes.notePadScreen,
                        extra: {'item': null, 'readonly': false},
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(60, 45),
                      backgroundColor: MyColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "+ New Task",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomSearchField(hintText: 'Search',onChanged: (value){
                context.read<NoteBloc>().add(searchfromlist(value));
              },onSearchTap: (){},)),
            Expanded(child: TabbedNotesView()),
          ],
        ),
      ),
    );
  }
}
