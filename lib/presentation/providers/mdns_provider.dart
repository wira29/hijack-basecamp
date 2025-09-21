import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:multicast_dns/multicast_dns.dart';

final esp32HostProvider = FutureProvider<String?>((ref) async {
  final mdns = MDnsClient();
  await mdns.start();
  String? host;
  try {
    await for (final PtrResourceRecord ptr in mdns.lookup<PtrResourceRecord>(
      ResourceRecordQuery.serverPointer("_ws._tcp.local"),
    )) {
      await for (final SrvResourceRecord srv in mdns.lookup<SrvResourceRecord>(
        ResourceRecordQuery.service(ptr.domainName),
      )) {
        await for (final IPAddressResourceRecord ip in mdns
            .lookup<IPAddressResourceRecord>(
              ResourceRecordQuery.addressIPv4(srv.target),
            )) {
          host = ip.address.address;
          break;
        }
      }
    }
  } finally {
    mdns.stop();
  }
  return host;
});
