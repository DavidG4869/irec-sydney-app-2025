import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_picker/Picker.dart';
import 'package:irec_sydney_app/bloc/sermon_list_bloc.dart';
import 'package:irec_sydney_app/models/category.dart';
import 'package:irec_sydney_app/models/constants.dart';
import 'package:irec_sydney_app/models/sermon.dart';
import 'package:irec_sydney_app/screens/sermon/sermon_page.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';

class SermonList extends StatefulWidget {
  const SermonList({Key? key}) : super(key: key);

  @override
  State<SermonList> createState() => _SermonListState();
}

class _SermonListState extends State<SermonList> {
  SermonListBloc? _sermonListBloc;
  SermonCategory? _selectedCategory;
  List<PickerItem<SermonCategory>>? _categoryList;

  void _onCategoryPickerChanged(value) {
    _sermonListBloc?.reset();
    _selectedCategory = value[0];
    _sermonListBloc?.loadMore(initial: true, categoryId: _selectedCategory?.id);
  }

  final ScrollController _controller = ScrollController();

  Icon get iconByPlatform => Platform.isAndroid ? const Icon(Icons.list) : const Icon(CupertinoIcons.folder);

  @override
  void didChangeDependencies() {
    _sermonListBloc = svc<SermonListBloc>();

    _controller.addListener(() {
      if (_controller.position.pixels >= (_controller.position.maxScrollExtent - 50)) {
        _sermonListBloc?.loadMore(categoryId: _selectedCategory?.id);
      }
    });

    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _controller.dispose();
    _sermonListBloc?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: GriiAppBar(
          title: const Text('Ringkasan Khotbah'),
          actions: [
            FutureBuilder(
                future: _sermonListBloc?.loadSermonCategories(),
                builder: (context, AsyncSnapshot<List<SermonCategory>?> snapshot) {
                  if (snapshot.hasData) {
                    _categoryList = snapshot.data!
                        .map<PickerItem<SermonCategory>>(
                            (item) => PickerItem<SermonCategory>(text: Text(item.name), value: item))
                        .toList();
                    return IconButton(
                      icon: iconByPlatform,
                      iconSize: 30,
                      onPressed: () => _showPickerModal(context),
                    );
                  } else {
                    return IconButton(icon: iconByPlatform, iconSize: 30, onPressed: () {});
                  }
                })
          ],
        ),
        body: StreamBuilder(
          stream: _sermonListBloc?.sermonList,
          builder: (context, AsyncSnapshot<List<Sermon>> snapshot) {
            if (snapshot.hasData) {
              return SafeArea(
                child: Column(children: [
                  Container(
                      padding: const EdgeInsets.all(12),
                      child: Row(children: [
                        const Text('Tampilkan:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        InkWell(
                          onTap: () => _showPickerModal(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color(0xffe0e0e0),
                                border: Border.all(color: const Color(0xffe0e0e0), width: 2.0)),
                            child: Text(_selectedCategory?.name ?? "Semua",
                                style: const TextStyle(color: Colors.black, fontSize: 14)),
                          ),
                        ),
                        const Divider(thickness: 2.0),
                      ])),
                  Expanded(
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      controller: _controller,
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => const Divider(
                        thickness: 2.0,
                      ),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Padding(
                              padding: const EdgeInsets.only(bottom: 6.0),
                              child: Text(snapshot.data![index].title, style: const TextStyle(fontSize: 18))),
                          subtitle: Text(snapshot.data![index].date),
                          trailing: const Icon(IconData(0xf0da, fontFamily: Font.FaS)),
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) => SermonPage(sermonId: snapshot.data![index].id)));
                          },
                        );
                      },
                    ),
                  ),
                ]),
              );
            }

            if (snapshot.hasError) {
              return Center(child: Text("${snapshot.error}"));
            }

            return const Center(child: CircularProgressIndicator());
          },
        ));
  }

  _showPickerModal(BuildContext context) {
    Picker(
        adapter: PickerDataAdapter<SermonCategory>(data: _categoryList),
        title: const Text("Pilih Kategori", style: TextStyle(color: Colors.white)),
        hideHeader: false,
        confirmText: 'Pilih',
        cancelText: 'Batal',
        backgroundColor: Theme.of(context).brightness == Brightness.light ? Colors.white : Colors.black,
        cancelTextStyle: const TextStyle(fontSize: 17, color: Colors.white),
        confirmTextStyle: const TextStyle(fontSize: 17, color: Colors.white),
        headerColor: const Color(0xff015870),
        magnification: 1.1,
        onConfirm: (Picker picker, List value) {
          _onCategoryPickerChanged(picker.getSelectedValues());
        }).showModal(context);
  }
}
