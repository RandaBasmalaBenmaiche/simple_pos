import 'package:bloc/bloc.dart';
import 'package:simple_pos/services/local_database/dbFactory.dart';

enum AppMode { online, offline }

/// The online/offline switch, remembered across launches. Its effect on sync
/// is applied by the root listener in main.dart, not here.
class ModeCubit extends Cubit<AppMode> {
  ModeCubit([super.initial = AppMode.online]);

  static const _metaKey = 'app_mode';

  /// The mode saved by the last [setMode]; online when never set.
  static Future<AppMode> loadSaved() async {
    final stored = await DBfactory.getMetaValue(_metaKey);
    return stored == AppMode.offline.name ? AppMode.offline : AppMode.online;
  }

  void setMode(AppMode mode) {
    emit(mode);
    DBfactory.setMetaValue(_metaKey, mode.name);
  }
}
