import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_quill_extensions/flutter_quill_extensions.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

import '../../../domain/entities/note/notemodel.dart';
import '../../bloc/note_bloc/note_bloc.dart';
import '../../widgets/note_widget/nottoolbar.dart';
import 'bottomSheet.dart';

class NotePadScreen extends StatefulWidget {
  Note? item;
  bool readonly;
  NotePadScreen({super.key,this.item,this.readonly=true});

  @override
  State<NotePadScreen> createState() => _NotePadScreenState();
}

class _NotePadScreenState extends State<NotePadScreen> {
  final TextEditingController _titleController = TextEditingController();
  late QuillController _quillController;
  final FocusNode _focusNode = FocusNode();


  bool _readOnly = true;
  @override
  void initState() {

    super.initState();
    try{

      final Delta delta = widget.item?.content.isNotEmpty == true
          ? Delta.fromJson(List<Map<String, dynamic>>.from(jsonDecode(widget.item!.content)))
          : Delta();

      if (!delta.last.data.toString().endsWith('\n')) {
        delta.push(Operation.insert('\n'));
      }
      _quillController = QuillController(
        document: Document.fromDelta(delta),
        selection: const TextSelection.collapsed(offset: 0),
      );
    }catch(e){
      _quillController = QuillController.basic();
    }
    _readOnly=widget.readonly;
    if(widget.item!=null){
      _quillController.readOnly=true;
    }
  }
  @override
  void dispose() {
    _titleController.dispose();
    _quillController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void toggleReadOnly() {
    setState(() {
      _readOnly = !_readOnly;
      if (_readOnly) {
        _quillController.readOnly=true;
        _focusNode.unfocus();
      } else {
        _quillController.readOnly=false;
        _focusNode.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(onPressed: (){
          context.pop();
        }, icon: Icon(PhosphorIconsLight.caretLeft)),
        actions: [
          IconButton(
            icon: Icon(_readOnly ? PhosphorIconsLight.pen : PhosphorIconsLight.eye),
            onPressed: toggleReadOnly,
          ),
          IconButton(
            icon: const Icon(PhosphorIconsLight.check),
            onPressed: () {
              showNoteBottomSheet(context,_quillController,widget.item);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: QuillEditor.basic(
                        controller: _quillController,
                      config:QuillEditorConfig(
                        placeholder: "Write here",
                        ),
                      ),
                    ),
                  if (!_readOnly)
                    NoteToolbar(controller: _quillController,)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
