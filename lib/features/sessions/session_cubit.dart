import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:first_app/features/sessions/session_storage.dart';

class SessionState {
  const SessionState({this.name});
  final String? name;
  bool get isAuthenticated => name != null;

}

class SessionCubit extends Cubit<SessionState> {
  SessionCubit(this._storage) : super(const SessionState());

  final SessionStorage _storage;

  Future<void> signIn({required String token, required String name}) async{
    await _storage.save(token: token, name: name);
    emit(SessionState(name: name));
  }

  Future<void> logout()async{
    await _storage.clear();
    emit(const SessionState());
  }
}