import 'package:careo_new/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:careo_new/services/agora_service.dart';

class VideoCallScreen extends StatefulWidget {
  final String channelName;

  const VideoCallScreen({Key? key, required this.channelName})
      : super(key: key);

  @override
  _VideoCallScreenState createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  RtcEngine? _engine;
  bool isJoined = false;
  bool isMuted = false;
  bool isVideoEnabled = true;
  int? remoteUid;
  String? agoraToken;

  @override
  void initState() {
    super.initState();
    _initializeAgora();
  }

  Future<void> _initializeAgora() async {
    // Fetch the token from the backend
    ApiService apiService = ApiService();
    String? token = await apiService.fetchAgoraToken(widget.channelName);

    if (token == null || token.isEmpty) {
      print("❌ Failed to retrieve Agora token!");
      return;
    }

    setState(() => agoraToken = token);

    _engine = createAgoraRtcEngine();
    await _engine!.initialize(
      const RtcEngineContext(
        appId: "c42dc544cc2b44abbec5ac1986d6a072",
        channelProfile: ChannelProfileType.channelProfileCommunication,
      ),
    );

    _engine!.registerEventHandler(
      RtcEngineEventHandler(
        onJoinChannelSuccess: (RtcConnection connection, int elapsed) {
          print("✅ Joined channel: ${connection.channelId}");
          setState(() => isJoined = true);
        },
        onUserJoined: (RtcConnection connection, int uid, int elapsed) {
          print("🎥 Remote user joined: $uid");
          setState(() => remoteUid = uid);
        },
        onUserOffline:
            (RtcConnection connection, int uid, UserOfflineReasonType reason) {
          print("🚪 Remote user left: $uid");
          setState(() => remoteUid = null);
        },
      ),
    );

    await _engine!.enableVideo();
    await _engine!.startPreview();

    await _engine!.joinChannel(
      token: agoraToken!,
      channelId: widget.channelName,
      uid: 0,
      options: const ChannelMediaOptions(),
    );
  }

  void _toggleMute() {
    setState(() => isMuted = !isMuted);
    _engine?.muteLocalAudioStream(isMuted);
  }

  void _toggleVideo() {
    setState(() => isVideoEnabled = !isVideoEnabled);
    _engine?.muteLocalVideoStream(!isVideoEnabled);
  }

  void _switchCamera() {
    _engine?.switchCamera(); // Switch between front and back cameras
  }

  void _endCall() async {
    await _engine?.leaveChannel();
    await _engine?.release();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Video Call: ${widget.channelName}")),
      body: Center(
        child: isJoined
            ? Stack(
                children: [
                  // Remote video feed
                  remoteUid != null
                      ? AgoraVideoView(
                          controller: VideoViewController.remote(
                            rtcEngine: _engine!,
                            canvas: VideoCanvas(uid: remoteUid!),
                            connection:
                                RtcConnection(channelId: widget.channelName),
                          ),
                        )
                      : const Center(child: Text("Waiting for remote user...")),

                  // Local video feed (bottom right corner)
                  Positioned(
                    bottom: 20,
                    right: 20,
                    width: 100,
                    height: 150,
                    child: AgoraVideoView(
                      controller: VideoViewController(
                        rtcEngine: _engine!,
                        canvas: const VideoCanvas(uid: 0),
                      ),
                    ),
                  ),

                  // Call Controls
                  Positioned(
                    bottom: 30,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Mute/Unmute Button
                        IconButton(
                          onPressed: _toggleMute,
                          icon: Icon(
                            isMuted ? Icons.mic_off : Icons.mic,
                            color: Colors.black,
                          ),
                          iconSize: 30,
                          color: Colors.white,
                          padding: EdgeInsets
                              .zero, // Remove padding to prevent overlap
                        ),

                        // Video On/Off Button
                        IconButton(
                          onPressed: _toggleVideo,
                          icon: Icon(
                            isVideoEnabled
                                ? Icons.videocam
                                : Icons.videocam_off,
                            color: Colors.black,
                          ),
                          iconSize: 30,
                          color: Colors.white,
                          padding: EdgeInsets
                              .zero, // Remove padding to prevent overlap
                        ),

                        // Switch Camera Button
                        IconButton(
                          onPressed: _switchCamera,
                          icon: Icon(
                            Icons.switch_camera,
                            color: Colors.black,
                          ),
                          iconSize: 30,
                          color: Colors.white,
                          padding: EdgeInsets
                              .zero, // Remove padding to prevent overlap
                        ),

                        // End Call Button
                        IconButton(
                          onPressed: _endCall,
                          icon: const Icon(Icons.call_end, color: Colors.black),
                          iconSize: 30,
                          color: Colors.white,
                          padding: EdgeInsets
                              .zero, // Remove padding to prevent overlap
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : const Text("Joining Call..."),
      ),
    );
  }

  @override
  void dispose() {
    _engine?.leaveChannel();
    _engine?.release();
    super.dispose();
  }
}
