import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../utils/logger.dart';

class WebRTCCallService {
  late RTCPeerConnection _localPeerConnection;
  late MediaStream _localStream;
  MediaStream? _remoteStream;

  final RTCVideoRenderer localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer remoteRenderer = RTCVideoRenderer();

  Future<void> initialize({required bool useVideo}) async {
    try {
      await localRenderer.initialize();
      await remoteRenderer.initialize();

      final Map<String, dynamic> constraints = {
        'audio': true,
        'video': useVideo
            ? {
                'mandatory': {
                  'minWidth': 640,
                  'minHeight': 480,
                  'minFrameRate': 30,
                },
                'facingMode': 'user',
                'optional': [],
              }
            : false,
      };

      _localStream = await navigator.mediaDevices.getUserMedia(constraints);
      localRenderer.srcObject = _localStream;

      AppLogger.log('WebRTC initialized successfully');
    } catch (e) {
      AppLogger.error('Error initializing WebRTC: $e');
      rethrow;
    }
  }

  Future<void> createPeerConnection() async {
    try {
      final Map<String, dynamic> rtcConfiguration = {
        'iceServers': [
          {
            'urls': [
              'stun:stun.l.google.com:19302',
              'stun:stun1.l.google.com:19302',
              'stun:stun2.l.google.com:19302',
              'stun:stun3.l.google.com:19302',
              'stun:stun4.l.google.com:19302',
            ]
          }
        ]
      };

      _localPeerConnection = await createPeerConnection(rtcConfiguration);

      _localPeerConnection.onAddStream = (MediaStream stream) {
        AppLogger.log('Remote stream added');
        _remoteStream = stream;
        remoteRenderer.srcObject = stream;
      };

      _localPeerConnection.onRemoveStream = (MediaStream stream) {
        AppLogger.log('Remote stream removed');
        _remoteStream = null;
      };

      for (var track in _localStream.getTracks()) {
        await _localPeerConnection.addTrack(track, _localStream);
      }

      _localPeerConnection.onIceCandidate = (RTCIceCandidate candidate) {
        AppLogger.log('ICE candidate: $candidate');
        _onIceCandidate?.call(candidate);
      };

      AppLogger.log('Peer connection created');
    } catch (e) {
      AppLogger.error('Error creating peer connection: $e');
      rethrow;
    }
  }

  Future<RTCSessionDescription> createOffer() async {
    try {
      final offer = await _localPeerConnection.createOffer();
      await _localPeerConnection.setLocalDescription(offer);
      AppLogger.log('Offer created');
      return offer;
    } catch (e) {
      AppLogger.error('Error creating offer: $e');
      rethrow;
    }
  }

  Future<RTCSessionDescription> createAnswer() async {
    try {
      final answer = await _localPeerConnection.createAnswer();
      await _localPeerConnection.setLocalDescription(answer);
      AppLogger.log('Answer created');
      return answer;
    } catch (e) {
      AppLogger.error('Error creating answer: $e');
      rethrow;
    }
  }

  Future<void> setRemoteDescription(RTCSessionDescription description) async {
    try {
      await _localPeerConnection.setRemoteDescription(description);
      AppLogger.log('Remote description set');
    } catch (e) {
      AppLogger.error('Error setting remote description: $e');
      rethrow;
    }
  }

  Future<void> addIceCandidate(RTCIceCandidate candidate) async {
    try {
      await _localPeerConnection.addCandidate(candidate);
    } catch (e) {
      AppLogger.error('Error adding ICE candidate: $e');
    }
  }

  Future<void> stopCall() async {
    try {
      for (var track in _localStream.getTracks()) {
        await track.stop();
      }
      await _localPeerConnection.close();
      await localRenderer.dispose();
      await remoteRenderer.dispose();
      AppLogger.log('Call stopped');
    } catch (e) {
      AppLogger.error('Error stopping call: $e');
    }
  }

  Function(RTCIceCandidate)? _onIceCandidate;

  void setOnIceCandidateCallback(Function(RTCIceCandidate) callback) {
    _onIceCandidate = callback;
  }

  bool get hasRemoteStream => _remoteStream != null;
  MediaStream? get remoteStream => _remoteStream;
}
