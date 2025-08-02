// ignore_for_file: constant_identifier_names

import 'dart:developer' as logger;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:irec_sydney_app/models/remote_model.dart';

const String _AnnouncementApiUrl = 'announcement_api_url';
const String _JadwalApiUrl = 'jadwal_api_url';
const String _SermonListApiUrl = 'latest_sermon_list_api_url';
const String _SermonApiUrl = 'sermon_api_url';
const String _BaseApiurl = 'base_api_url';
const String _HiddenCategoryIds = 'hidden_category_ids';
const String _SermonInlineStyle = 'sermon_inline_style';

const String _HasOthersKULink = 'has_others_KU_relay';

const String _LiveFeedGriisKu = 'live_url_griis_KU';
const String _GriiOthers = 'grii_others';

const String _Reformed21 = 'live_url_reformed21';
const String _Reformed21Audio = 'reformed21_audio';

const String _YoutubeConfig = 'youtube_config';
const String _GriiKuConfig = 'griiKULive_config';
const String _GriiAudioKuUrl = 'live_audio_url_griis_KU';

const String _ResourcesPage = 'resources_page';

const String _GriiLocation = 'griis_address_gmap';
const String _GriiTwitter = 'griis_twitter';
const String _GriiInstagram = 'griis_instagram';
const String _GriiFacebook = 'griis_facebook';

const String _PelitaYouth = 'pelita_youth';
const String _PelitaWanita = 'pelita_wanita';
const String _PelitaCantatedeo = 'pelita_cantatedeo';
const String _HasPelita = 'has_pelita';

const String _GriiPhone2 = 'griis_phone_2';
const String _GriiPhone1 = 'griis_phone_1';
const String _GriiEmail = 'griis_email';
const String _GriiAddress = 'griis_address';
const String _OfferingUrl = 'offering_url';

class RemoteConfigService {
  final FirebaseRemoteConfig _remoteConfig;
  final defaultValues = <String, dynamic>{
    _AnnouncementApiUrl: "",
    _JadwalApiUrl: "",
    _SermonListApiUrl: "",
    _SermonApiUrl: "",
    _BaseApiurl: "",
    _HiddenCategoryIds: "",
    _SermonInlineStyle: "",
    _GriiAudioKuUrl: '',
    _HasOthersKULink: '',
    _LiveFeedGriisKu: '',
    _GriiOthers: '',
    _GriiLocation: '',
    _GriiTwitter: '',
    _GriiInstagram: '',
    _GriiFacebook: '',
    _GriiPhone2: '',
    _GriiPhone1: '',
    _GriiEmail: '',
    _GriiAddress: '',
    _OfferingUrl: '',
    _YoutubeConfig: '',
    _GriiKuConfig: '',
    _ResourcesPage: '',
    _Reformed21: '',
    _Reformed21Audio: '',
    _PelitaYouth: '',
    _PelitaWanita: '',
    _PelitaCantatedeo: '',
    _HasPelita: '',
  };
  static RemoteConfigService? _instance;

  static RemoteConfigService getInstance() {
    _instance ??= RemoteConfigService(remoteConfig: FirebaseRemoteConfig.instance);
    return _instance!;
  }

  RemoteConfigService({required FirebaseRemoteConfig remoteConfig}) : _remoteConfig = remoteConfig;

  String get griiLocation => _remoteConfig.getString(_GriiLocation);
  String get griiTwitter => _remoteConfig.getString(_GriiTwitter);
  String get griiInstagram => _remoteConfig.getString(_GriiInstagram);
  String get griiFacebook => _remoteConfig.getString(_GriiFacebook);
  String get griiPhone1 => _remoteConfig.getString(_GriiPhone1);
  String get griiPhone2 => _remoteConfig.getString(_GriiPhone2);
  String get griiEmail => _remoteConfig.getString(_GriiEmail);
  String get griiAddress => _remoteConfig.getString(_GriiAddress);

  String get announceApiUrl => _remoteConfig.getString(_AnnouncementApiUrl);
  String get scheduleApiUrl => _remoteConfig.getString(_JadwalApiUrl);
  String get sermonListApiUrl => _remoteConfig.getString(_SermonListApiUrl);
  String get sermonApiUrl => _remoteConfig.getString(_SermonApiUrl);
  String get baseApiUrl => _remoteConfig.getString(_BaseApiurl);
  String get sermonInlineStyle => _remoteConfig.getString(_SermonInlineStyle);

  String get griiAudioKULink => _remoteConfig.getString(_GriiAudioKuUrl);
  String get reformed21Audio => _remoteConfig.getString(_Reformed21Audio);

  String get liveFeedKu => _remoteConfig.getString(_LiveFeedGriisKu);
  String get oferringUrl => _remoteConfig.getString(_OfferingUrl);

  String get pelitaYouthUrl => _remoteConfig.getString(_PelitaYouth);
  String get pelitaWanitaUrl => _remoteConfig.getString(_PelitaWanita);
  String get pelitaCantatedeoUrl => _remoteConfig.getString(_PelitaCantatedeo);

  bool get hasOthersKULink => _remoteConfig.getBool(_HasOthersKULink);
  bool get hasPelitaUrl => _remoteConfig.getBool(_HasPelita);

  RemoteModel get griiYoutube => RemoteModel.fromJsonString(_remoteConfig.getString(_YoutubeConfig));
  RemoteModel get griiKULink => RemoteModel.fromJsonString(_remoteConfig.getString(_GriiKuConfig));

  RemoteModel get reformed21 => RemoteModel.fromJsonString(_remoteConfig.getString(_Reformed21));
  List<RemoteModel> get griiOthers => RemoteModel.fromJsonList(_remoteConfig.getString(_GriiOthers));
  List<RemoteModel> get resourcesPage => RemoteModel.fromJsonList(_remoteConfig.getString(_ResourcesPage));

  List<int> get hiddenCategoryIds {
    String categoryStringVal = _remoteConfig.getString(_HiddenCategoryIds).replaceAll(";", ",").trim();
    if (categoryStringVal.endsWith(",")) {
      categoryStringVal = categoryStringVal.substring(0, categoryStringVal.length - 1);
    }

    if (categoryStringVal.startsWith(",")) {
      categoryStringVal = categoryStringVal.substring(1, categoryStringVal.length);
    }
    return categoryStringVal.split(',').map((e) => int.parse(e)).toList();
  }

  Future fetch() async {
    try {
      await _remoteConfig.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(seconds: 10),
      ));
      await _remoteConfig.setDefaults(defaultValues);
      await _remoteConfig.fetchAndActivate();
    } on FirebaseException catch (e) {
      logger.log('Remote config fetch throttled: ${e.message}');
    } catch (e) {
      logger.log('Unable to fetch remote config. Cached or default values will be used');
    }
  }
}
