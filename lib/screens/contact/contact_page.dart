import 'package:flutter/material.dart';
import 'package:irec_sydney_app/models/constants.dart';
import 'package:irec_sydney_app/screens/contact/contact_card.dart';
import 'package:irec_sydney_app/service_locator.dart';
import 'package:irec_sydney_app/services/remote_config_svc.dart';
import 'package:irec_sydney_app/widgets/grii_appbar.dart';
import 'package:irec_sydney_app/models/remote_model.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({Key? key}) : super(key: key);

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final List contactItems = [
    {'title': 'Lokasi', 'exp': true},
    {'title': 'Telepon', 'exp': false},
    {'title': 'Email', 'exp': false},
    {'title': 'Media Sosial', 'exp': false}
  ];
  final RemoteConfigService _remoteSvc = svc<RemoteConfigService>();

  @override
  Widget build(BuildContext context) {
    RemoteModel youtube = _remoteSvc.griiYoutube;
    return Scaffold(
        appBar: const GriiAppBar(title: Text('Kontak GRII Sydney')),
        body: SafeArea(
          right: false,
          child: Theme(
            data: Theme.of(context).copyWith(cardColor: const Color(0xffd0d0d0)),
            child: SingleChildScrollView(
              child: ExpansionPanelList(
                  animationDuration: const Duration(seconds: 1),
                  expandedHeaderPadding: EdgeInsets.zero,
                  dividerColor: Colors.white,
                  expansionCallback: (int index, bool expanded) {
                    setState(() {
                      if (expanded) {
                        contactItems[index]['exp'] = false;
                      } else {
                        for (var i = 0; i < contactItems.length; i++) {
                          contactItems[i]['exp'] =
                              i == index ? !expanded : expanded;
                        }
                      }
                    });
                  },
                  children: [
                    buildPanel(context,
                        index: 0,
                        body: ContactCard(
                            title: _remoteSvc.griiAddress,
                            icons: [
                              ContactIcon(
                                  icon: const IconData(0xf279,
                                      fontFamily: Font.FaR),
                                  actionUrl: _remoteSvc.griiLocation)
                            ])),
                    buildPanel(context,
                        index: 1,
                        body: Column(children: [
                          ContactCard(
                              title: _remoteSvc.griiPhone1,
                              icons: [
                                ContactIcon(
                                    icon: const IconData(0xf879,
                                        fontFamily: Font.FaS),
                                    actionUrl:
                                        'tel://${_remoteSvc.griiPhone1}'),
                                ContactIcon(
                                    icon: const IconData(0xf7cd,
                                        fontFamily: Font.FaS),
                                    actionUrl: 'sms:${_remoteSvc.griiPhone2}')
                              ]),
                          const Divider(height: 1),
                          ContactCard(
                              title: _remoteSvc.griiPhone1,
                              icons: [
                                ContactIcon(
                                    icon: const IconData(0xf879,
                                        fontFamily: Font.FaS),
                                    actionUrl:
                                        'tel://${_remoteSvc.griiPhone2}'),
                                ContactIcon(
                                    icon: const IconData(0xf7cd,
                                        fontFamily: Font.FaS),
                                    actionUrl: 'sms:${_remoteSvc.griiPhone2}')
                              ]),
                        ])),
                    buildPanel(context,
                        index: 2,
                        body: ContactCard(
                            title: _remoteSvc.griiEmail,
                            icons: [
                              ContactIcon(
                                  icon: const IconData(0xf0e0,
                                      fontFamily: Font.FaR),
                                  actionUrl: 'mailto:${_remoteSvc.griiEmail}')
                            ])),
                    buildPanel(context,
                        index: 3,
                        body: ContactCard(title: '', imageOnly: true, icons: [
                          ContactIcon(
                              icon:
                                  const IconData(0xf39e, fontFamily: Font.FaB),
                              actionUrl: _remoteSvc.griiFacebook),
                          ContactIcon(
                              icon:
                                  const IconData(0xf099, fontFamily: Font.FaB),
                              actionUrl: _remoteSvc.griiTwitter),
                          ContactIcon(
                              icon:
                                  const IconData(0xf16d, fontFamily: Font.FaB),
                              actionUrl: _remoteSvc.griiInstagram),
                          ContactIcon(
                              icon:
                                  const IconData(0xf167, fontFamily: Font.FaB),
                              actionUrl: youtube.feedUrl,
                              visible: youtube.visible)
                        ])),
                  ]),
            ),
          ),
        ));
  }

  ExpansionPanel buildPanel(BuildContext context, {required int index, required Widget body}) {
    return ExpansionPanel(
        canTapOnHeader: true,
        headerBuilder: (context, expanded) {
          return ListTile(
              dense: true,
              title: Text(contactItems[index]['title'],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Colors.black)));
        },
        body: body,
        isExpanded: contactItems[index]['exp']);
  }
}
