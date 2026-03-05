import 'package:flutter/foundation.dart';
import '../models/track_data.dart';

class TrackProvider with ChangeNotifier {
  TrackData? _currentTrack;
  List<TrackData> _trackHistory = [];

  TrackData? get currentTrack => _currentTrack;
  List<TrackData> get trackHistory => _trackHistory;

  void updateTrackData(TrackData data) {
    _currentTrack = data;
    _trackHistory.add(data);
    if (_trackHistory.length > 100) {
      _trackHistory.removeAt(0);
    }
    notifyListeners();
  }
}
