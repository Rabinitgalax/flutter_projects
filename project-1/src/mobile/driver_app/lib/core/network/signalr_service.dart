import 'package:signalr_netcore/signalr_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:driver_app/core/constants/app_constants.dart';

final signalRServiceProvider = Provider<SignalRService>((ref) {
  return SignalRService();
});

class SignalRService {
  late HubConnection _hubConnection;

  Future<void> init(String token) async {
    _hubConnection = HubConnectionBuilder()
        .withUrl(
          "${AppConstants.baseUrl.replaceAll('/api', '')}/rideHub",
          options: HttpConnectionOptions(
            accessTokenFactory: () async => token,
          )
        )
        .build();

    _hubConnection.onclose(({error}) => print("SignalR Connection Closed"));

    try {
      await _hubConnection.start();
      print("SignalR Connected (Driver)");
    } catch (e) {
      print("SignalR Connection Error: $e");
    }
  }

  void on(String methodName, void Function(List<Object?>?) method) {
    _hubConnection.on(methodName, method);
  }

  Future<void> invoke(String methodName, {List<Object>? args}) async {
    await _hubConnection.invoke(methodName, args: args);
  }
}
