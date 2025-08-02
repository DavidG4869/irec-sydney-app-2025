import 'package:irec_sydney_app/bloc/home_view_bloc.dart';
import 'package:irec_sydney_app/bloc/sermon_list_bloc.dart';
import 'package:irec_sydney_app/services/autoupdate_svc.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:irec_sydney_app/services/sermon_svc.dart';
import 'package:http/http.dart' as http;
import 'package:get_it/get_it.dart';
import 'services/feed_svc.dart';

final svc = GetIt.instance;

Future initContainer() async {
  //bloc
  svc.registerFactory(() => SermonListBloc(sermonSvc: svc()));
  svc.registerFactory(() => HomeWebViewBloc(feedService: svc()));

  //service layer
  svc.registerLazySingleton(() => FeedServices(svc(), remoteConfigService: svc()));
  svc.registerLazySingleton(() => SermonService(svc(), remoteConfigService: svc()));

  var remoteService = RemoteConfigService.getInstance();
  svc.registerLazySingleton(() => remoteService);
  svc.registerLazySingleton(() => AutoUpdateService());
  //external
  svc.registerLazySingleton(() => http.Client());
}
