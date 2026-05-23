import 'dart:async';
import 'package:flutter/foundation.dart';
import '../core/constants/mock_data.dart';
import '../models/song.dart';

class PlayerService extends ChangeNotifier {
  PlayerService._();
  static final PlayerService instance = PlayerService._();

  static const Duration _songDuration = Duration(seconds: 60);
  static const Duration _tick = Duration(milliseconds: 100);

  List<Song> _queue = [];
  int _currentIndex = -1;
  bool _isPlaying = false;
  double _progress = 0.0;
  String _contextName = '';
  bool _playerScreenActive = false;
  Timer? _ticker;

  Song? get currentSong =>
      _currentIndex >= 0 && _currentIndex < _queue.length
      ? _queue[_currentIndex]
      : null;
  bool get hasSong => currentSong != null;
  bool get isPlaying => _isPlaying;
  bool get isPlayerScreenActive => _playerScreenActive;
  double get progress => _progress;
  String get contextName => _contextName;
  bool get hasNext => _currentIndex < _queue.length - 1;
  bool get hasPrevious => _currentIndex > 0;
  Duration get position => _songDuration * _progress;
  Duration get duration => _songDuration;
  List<Song> get queue => List.unmodifiable(_queue);

  void setPlayerScreenActive(bool active) {
    if (_playerScreenActive == active) return;
    _playerScreenActive = active;
    notifyListeners();
  }

  void play(
    Song song, {
    required List<Song> queue,
    String contextName = '',
  }) {
    _queue = List.of(MockData.allSongs);
    _currentIndex = _findSongIndex(song);
    _contextName = contextName;
    _progress = 0;
    _isPlaying = true;
    _startTicker();
    notifyListeners();
  }

  int _findSongIndex(Song song) {
    final index = _queue.indexWhere(
      (s) => s.title == song.title && s.artist == song.artist,
    );
    return index >= 0 ? index : 0;
  }

  void togglePlay() {
    if (!hasSong) return;
    _isPlaying = !_isPlaying;
    if (_isPlaying) {
      _startTicker();
    } else {
      _stopTicker();
    }
    notifyListeners();
  }

  void next() {
    if (!_playerScreenActive || !hasNext) return;
    _currentIndex++;
    _progress = 0;
    _isPlaying = true;
    _startTicker();
    notifyListeners();
  }

  void previous() {
    if (!_playerScreenActive) return;

    if (_progress > 5 / _songDuration.inSeconds) {
      _progress = 0;
      notifyListeners();
      return;
    }
    if (!hasPrevious) return;
    _currentIndex--;
    _progress = 0;
    _isPlaying = true;
    _startTicker();
    notifyListeners();
  }

  void seekTo(double newProgress) {
    _progress = newProgress.clamp(0.0, 1.0);
    notifyListeners();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(_tick, (_) {
      _progress += _tick.inMilliseconds / _songDuration.inMilliseconds;
      if (_progress >= 1.0) {
        _progress = 1.0;
        _onSongCompleted();
      } else {
        notifyListeners();
      }
    });
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }

  void _onSongCompleted() {
    if (_playerScreenActive && hasNext) {
      _currentIndex++;
      _progress = 0;
      notifyListeners();
    } else {
      _isPlaying = false;
      _stopTicker();
      notifyListeners();
    }
  }
}
