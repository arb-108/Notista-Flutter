import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:go_router/go_router.dart';
import 'package:notista/core/routes/AppRoutes.dart';
import 'package:notista/core/utils/SecurePassword/encryption.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../../../core/constants/colors.dart';
import '../../../domain/entities/note/notemodel.dart';
import '../../bloc/note_bloc/note_bloc.dart';
import '../../widgets/note_widget/custom_password.dart';

void showNoteBottomSheet(BuildContext context, QuillController quillController,Note? item) {
  final noteBloc = context.read<NoteBloc>();
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => BlocProvider.value(
      value:noteBloc,
      child:_NoteContentSheet(quillController: quillController,item: item,),
    )
  );
}

class _NoteContentSheet extends StatefulWidget {
  QuillController quillController;
  Note? item;
  _NoteContentSheet({super.key, required this.quillController,this.item});

  @override
  State<_NoteContentSheet> createState() => _NoteContentSheetState();
}

class _NoteContentSheetState extends State<_NoteContentSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  String _selectedCategory = 'Notebook';
  String _selectedColorname = 'red';
  bool _setPassword = false;
  bool updatetext=false;
  final TextEditingController _passwordController = TextEditingController();

  final Map<String, Color> _colorMap = {
    'red': Colors.red,
    'blue': Colors.blue,
    'brown': Colors.brown,
  };

  @override
  void initState() {
    super.initState();
    _initializeFields();
  }

  void _initializeFields() async {
    if (widget.item != null) {
      final decryptedPassword = widget.item?.password != null
          ? await EncryptionHelper.decryptPassword(widget.item!.password!)
          : '';

      if (!mounted) return;

      setState(() {
        updatetext = true;
        _titleController.text = widget.item?.title ?? '';
        _selectedCategory = widget.item?.type ?? 'Notebook';
        _selectedColorname = widget.item?.color ?? 'red';
        _setPassword = widget.item?.isPasswordProtected ?? false;
        _passwordController.text = decryptedPassword ?? '';
      });
    }
  }



  @override
  void dispose() {
    // TODO: implement dispose
    _titleController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 5,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Text(
                    updatetext?"Add New Note":'Update Note',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Title is required';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: "Title",
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  filled: true,
                  fillColor: Color(0xFFF4F6FA),
                  contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade400, width: 1.2),
                  ),
                ),
              ),
                  const SizedBox(height: 16),
                  const Text("Category:"),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ChoiceChip(
                        backgroundColor: Colors.white,
                        showCheckmark: false,
                        selected: _selectedCategory == "Notebook",
                        selectedColor: MyColors.primary,
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              PhosphorIconsLight.notebook,
                              size: 18,
                              color: _selectedCategory == "Notebook" ? Colors.white : Colors.black,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "Notebook",
                              style: TextStyle(
                                color: _selectedCategory == "Notebook" ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                        onSelected: (_) =>
                            setState(() => _selectedCategory = "Notebook"),
                      ),
                      const SizedBox(width: 10),
                      ChoiceChip(
                        backgroundColor: Colors.white,
                        showCheckmark: false,
                        selected: _selectedCategory == "Note",
                        selectedColor: MyColors.primary,
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              PhosphorIconsLight.note,
                              size: 18,
                              color: _selectedCategory == "Note" ? Colors.white : Colors.black,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "Note",
                              style: TextStyle(
                                color: _selectedCategory == "Note" ? Colors.white : Colors.black,
                              ),
                            ),
                          ],
                        ),
                        onSelected: (_) =>
                            setState(() => _selectedCategory = "Note"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text("Color:"),
                  const SizedBox(height: 8),
                  Row(
                    children: _colorMap.entries.map((e)=>_buildColorCircle(e.key,e.value)).toList(),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Set Password"),
                      Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          value: _setPassword,
                          activeColor: MyColors.primary,
                          onChanged: (value) {
                            setState(() {
                              _setPassword = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),

                  if (_setPassword) ...[
                    const SizedBox(height: 8),
                    CustomPassword(controller: _passwordController,setPassword: _setPassword,),
                    // TextFormField(
                    //   controller: _passwordController,
                    //   obscureText: true,
                    //   validator: (value) {
                    //     if (_setPassword && (value == null || value.trim().isEmpty)) {
                    //       return 'Password is required';
                    //     }
                    //     return null;
                    //   },
                    //   decoration: InputDecoration(
                    //     hintText: "Enter password",
                    //     hintStyle: TextStyle(color: Colors.grey[600]),
                    //     filled: true,
                    //     fillColor: const Color(0xFFF4F6FA),
                    //     contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    //     border: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(12),
                    //       borderSide: BorderSide.none,
                    //     ),
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(12),
                    //       borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
                    //     ),
                    //     focusedBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(12),
                    //       borderSide: BorderSide(color: Colors.grey.shade400, width: 1.2),
                    //     ),
                    //   ),
                    // ),
                    const SizedBox(height: 16),
                  ],

                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Colors.grey),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(60, 45),
                            backgroundColor: MyColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            final String noteId = widget.item?.id ?? 'note_${DateTime.now().millisecondsSinceEpoch}';
                            FocusScope.of(context).unfocus(); // Close keyboard
                            if (_formKey.currentState?.validate() ?? false) {
                              final dummyNote = Note(
                                id: noteId,
                                userId: 'user_123',
                                title: _titleController.text,
                                color: _selectedColorname,
                                type: _selectedCategory,
                                isPasswordProtected: _setPassword,
                                password: _setPassword ? await EncryptionHelper.encryptPassword(_passwordController.text) : null,
                                content: jsonEncode(widget.quillController.document.toDelta().toJson()),
                                isPinned: false,
                                isArchived: false,
                                isDeleted: false,
                                tags: ['demo', 'flutter', 'note'],
                                createdAt: DateTime.now().subtract(Duration(days: 2)).toIso8601String(),
                                updatedAt: DateTime.now().toIso8601String(),
                                lastOpened: DateTime.now().toIso8601String(),
                                syncStatus: 'synced',
                                sync: false,
                              );
                              context.read<NoteBloc>().add(AddnoteEvent(note: dummyNote));
                              _titleController.clear();
                              _passwordController.clear();
                              context.go(AppRoutes.notesScreen);
                              Navigator.pop(context);
                            }
                          },
                          child: Text(
                            updatetext?"Update":"Save",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorCircle(String name,Color color) {
    final bool isSelected = _selectedColorname == name;

    return GestureDetector(
      onTap: () => setState(() => _selectedColorname = name),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
        child: isSelected
            ? const Icon(
          Icons.check,
          color: Colors.white,
          size: 18,
        )
            : null,
      ),
    );
  }

}
