// Full SebutCerdasPage with multiple saved recordings
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:just_audio/just_audio.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';

class SebutCerdasPage extends StatefulWidget {
  @override
  _SebutCerdasPageState createState() => _SebutCerdasPageState();
}

class _SebutCerdasPageState extends State<SebutCerdasPage> {
  List<Map<String, dynamic>> latihanList = [];

  final AudioPlayer examplePlayer = AudioPlayer();
  final FlutterSoundRecorder recorder = FlutterSoundRecorder();
  final FlutterSoundPlayer flutterSoundPlayer = FlutterSoundPlayer();

  Map<int, bool> exampleIsPlaying = {};
  Map<int, Duration> exampleDuration = {};
  Map<int, Duration> examplePosition = {};

  Map<int, bool> isRecording = {};
  Map<int, List<String>> recordedFilePaths = {};

  bool recorderInitialized = false;

  @override
  void initState() {
    super.initState();
    initAudio();
    loadLatihan();
  }

  Future<void> initAudio() async {
    await recorder.openRecorder();
    await flutterSoundPlayer.openPlayer();

    var status = await Permission.microphone.request();
    if (!status.isGranted) {
      print('Microphone permission denied');
      return;
    }

    recorderInitialized = true;

    examplePlayer.positionStream.listen((pos) {
      setState(() {
        for (int i in exampleIsPlaying.keys) {
          if (exampleIsPlaying[i] == true) {
            examplePosition[i] = pos;
          }
        }
      });
    });

    examplePlayer.durationStream.listen((dur) {
      setState(() {
        for (int i in exampleIsPlaying.keys) {
          if (exampleIsPlaying[i] == true && dur != null) {
            exampleDuration[i] = dur;
          }
        }
      });
    });

    examplePlayer.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed) {
        setState(() {
          exampleIsPlaying.updateAll((key, value) => false);
          examplePosition.updateAll((key, value) => Duration.zero);
        });
      }
    });
  }

  Future<void> loadLatihan() async {
    final snapshot = await FirebaseFirestore.instance.collection('sebutCerdas').get();
    latihanList = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();

    for (int i = 0; i < latihanList.length; i++) {
      exampleIsPlaying[i] = false;
      exampleDuration[i] = Duration.zero;
      examplePosition[i] = Duration.zero;
      isRecording[i] = false;
      recordedFilePaths[i] = [];
    }

    setState(() {});
  }

  Future<void> playExampleAudio(int index) async {
    String? audioUrl = latihanList[index]['audioAsset'];
    if (audioUrl == null || audioUrl.isEmpty) return;

    try {
      await examplePlayer.setUrl(audioUrl);
      await examplePlayer.play();
      setState(() => exampleIsPlaying[index] = true);
    } catch (e) {
      print('Error playing audio: $e');
    }
  }

  Future<void> startRecording(int index) async {
    if (!recorderInitialized) return;

    try {
      final dir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      String path = '${dir.path}/recording_${index}_$timestamp.m4a';

      await recorder.startRecorder(
        toFile: path,
        codec: Codec.aacMP4,
      );

      setState(() {
        isRecording[index] = true;
      });
    } catch (e) {
      print('Error starting recording: $e');
    }
  }

  Future<void> stopRecording(int index) async {
    if (!recorderInitialized) return;

    try {
      final localPath = await recorder.stopRecorder();
      if (localPath == null) return;

      final file = File(localPath);
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final ref = FirebaseStorage.instance.ref().child('rakaman_${index}_$timestamp.m4a');
      await ref.putFile(file);

      final downloadUrl = await ref.getDownloadURL();
      recordedFilePaths[index]?.add(downloadUrl);

      setState(() {
        isRecording[index] = false;
      });
    } catch (e) {
      print('Error stopping recording: $e');
    }
  }

  @override
  void dispose() {
    examplePlayer.dispose();
    flutterSoundPlayer.closePlayer();
    recorder.closeRecorder().then((_) => super.dispose());
  }

  @override
  Widget build(BuildContext context) {
    if (latihanList.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('Sebut Cerdas')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Sebut Cerdas'),
        backgroundColor: Color(0xFF3C7962),
      ),
      backgroundColor: Color(0xFFA0CFB5),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: latihanList.length,
        itemBuilder: (context, index) {
          final item = latihanList[index];
          final ayat = item['ayat'] ?? '';
          final hukum = item['hukum'] ?? '';

          return Container(
            margin: EdgeInsets.only(bottom: 20),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Text(
                    ayat,
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 8),
                Center(
                  child: Text(
                    'Hukum: $hukum',
                    style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 16),
                Text('Contoh Bacaan:', style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        exampleIsPlaying[index] == true ? Icons.pause : Icons.play_arrow,
                        size: 36,
                        color: Color(0xFF3C7962),
                      ),
                      onPressed: () => playExampleAudio(index),
                    ),
                    Text('Main contoh'),
                  ],
                ),
                Divider(),
                Text('Rakaman Saya:', style: TextStyle(fontWeight: FontWeight.bold)),
                ...List.generate(
                  recordedFilePaths[index]?.length ?? 0,
                      (i) => ListTile(
                    leading: Icon(Icons.play_circle_fill, color: Color(0xFF3C7962)),
                    title: Text('Rakaman ${i + 1}'),
                    onTap: () async {
                      try {
                        await flutterSoundPlayer.startPlayer(
                          fromURI: recordedFilePaths[index]![i],
                          codec: Codec.aacMP4,
                          whenFinished: () => setState(() {}),
                        );
                      } catch (e) {
                        print('Error playing saved recording: $e');
                      }
                    },
                  ),
                ),
                Row(
                  children: [
                    ElevatedButton.icon(
                      icon: Icon(Icons.mic),
                      label: Text(isRecording[index] == true ? 'Sedang Rakam...' : 'Rakam Suara'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isRecording[index] == true ? Colors.red : Color(0xFF3C7962),
                      ),
                      onPressed: isRecording[index] == true ? null : () => startRecording(index),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton.icon(
                      icon: Icon(Icons.stop),
                      label: Text('Henti'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                      onPressed: isRecording[index] == true ? () => stopRecording(index) : null,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
