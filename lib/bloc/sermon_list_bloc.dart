import 'dart:async';
import 'package:irec_sydney_app/models/category.dart';
import 'package:irec_sydney_app/models/sermon.dart';
import 'package:irec_sydney_app/services/sermon_svc.dart';
// import 'package:tuple/tuple.dart';

class SermonListBloc {
  late final SermonService sermonSvc;
  final int _page = 10;
  int _currentOffset = 0;

  late StreamController<List<Sermon>> _sermonListStream;

  Stream<List<Sermon>> get sermonList => _sermonListStream.stream;

  SermonListBloc({required this.sermonSvc}) {
    _sermonListStream = StreamController<List<Sermon>>();
    _loadSermonList(_currentOffset);
  }

  Future loadMore({bool initial = false, required int? categoryId}) async {
    if (initial != true) {
      _currentOffset += _page;
    }
    await _loadSermonList(_currentOffset, categoryId);
  }

  Future _loadSermonList(int offset, [int? categoryId]) async {
    try {
      List<Sermon> sermons = await sermonSvc.getSermonList(offset, categoryId);
      _sermonListStream.add(sermons);
    } catch (e, stack) {
      if (!_sermonListStream.isClosed) {
        _sermonListStream.addError('Something is wrong !! $e ${stack}');
      }
    }
  }

  Future<List<SermonCategory>?> loadSermonCategories() async {
    try {
      final List<SermonCategory> sermonCats = await sermonSvc.getSermonCategories();
      return sermonCats;
    } catch (e, stack) {
      if (!_sermonListStream.isClosed) {
        _sermonListStream.addError('Something is wrong !! $e ${stack}');
      }
    }
    return null;
  }

  void reset() {
    _currentOffset = 0;
    sermonSvc.clear();
  }

  void dispose() {
    _sermonListStream.close();
    sermonSvc.clear();
  }
}
