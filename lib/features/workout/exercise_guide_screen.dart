import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/styles.dart';
import 'sensor_check_screen.dart';

class ExerciseGuideScreen extends StatefulWidget {
  final String exerciseName;

  const ExerciseGuideScreen({super.key, required this.exerciseName});

  @override
  State<ExerciseGuideScreen> createState() => _ExerciseGuideScreenState();
}

class _ExerciseGuideScreenState extends State<ExerciseGuideScreen> {
  late VideoPlayerController _controller;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    final videoUrl = _getVideoUrl(widget.exerciseName);
    _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
      ..initialize().then((_) {
        setState(() {});
      });
    _controller.setLooping(true);
  }

  String _getVideoUrl(String name) {
    switch (name) {
      case "데드리프트":
        return "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"; // Placeholder
      case "바벨 로우":
        return "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"; // Placeholder
      case "맨몸 스쿼트":
      case "스쿼트":
        return "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"; // Placeholder
      case "숄더프레스":
        return "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"; // Placeholder
      default:
        return "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4";
    }
  }

  String _getGuideImageUrl(String name) {
    switch (name) {
      case "데드리프트":
        return "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=1000&auto=format&fit=crop";
      case "바벨 로우":
        return "https://images.unsplash.com/photo-1526506118085-60ce8714f8c5?q=80&w=1000&auto=format&fit=crop";
      case "맨몸 스쿼트":
      case "스쿼트":
        return "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1000&auto=format&fit=crop";
      case "숄더프레스":
        return "https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5?q=80&w=1000&auto=format&fit=crop";
      default:
        return "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1000&auto=format&fit=crop";
    }
  }

  List<String> _getGuidePoints(String name) {
    switch (name) {
      case "데드리프트":
        return ["바벨을 몸에 최대한 밀착시키세요.", "등이 굽지 않게 중립을 유지하세요.", "발바닥 전체로 지면을 강하게 미세요."];
      case "바벨 로우":
        return ["상체를 45도 정도 숙여 고정하세요.", "팔꿈치를 옆구리 쪽으로 당기세요.", "견갑골(날개뼈)을 조이는 느낌에 집중하세요."];
      case "맨몸 스쿼트":
      case "스쿼트":
        return ["무릎이 발끝보다 너무 나가지 않게 하세요.", "엉덩이를 뒤로 빼면서 깊게 앉으세요.", "허리의 아치를 그대로 유지하세요."];
      case "숄더프레스":
        return ["덤벨/바벨을 수직으로 들어올리세요.", "어깨 근육의 긴장을 끝까지 유지하세요.", "팔꿈치가 너무 뒤로 빠지지 않게 하세요."];
      default:
        return ["정확한 자세를 유지하세요.", "부상에 주의하며 천천히 진행하세요.", "호흡을 멈추지 마세요."];
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlay() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        _showControls = true;
      } else {
        _controller.play();
        _showControls = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text("${widget.exerciseName} 가이드"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppStyles.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Player with Interaction
            GestureDetector(
              onTap: _togglePlay,
              child: Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppStyles.borderRadius),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      _controller.value.isInitialized
                          ? AspectRatio(
                              aspectRatio: _controller.value.aspectRatio,
                              child: VideoPlayer(_controller),
                            )
                          : const CircularProgressIndicator(color: AppColors.primary),
                      if (_showControls || !_controller.value.isPlaying)
                        Container(
                          color: Colors.black26,
                          child: Icon(
                            _controller.value.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                            size: 80,
                            color: AppColors.primary,
                          ),
                        ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Text(
                          widget.exerciseName,
                          style: const TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text("자세 미리보기", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20)),
            const SizedBox(height: 12),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppStyles.borderRadius),
                image: DecorationImage(
                  image: NetworkImage(_getGuideImageUrl(widget.exerciseName)),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text("주요 포인트", style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 20)),
            const SizedBox(height: 16),
            ..._getGuidePoints(widget.exerciseName).map((point) => _buildGuidePoint(point)),
            _buildGuidePoint("시선은 정면을 유지하세요."),
            const SizedBox(height: 32),
            _buildRecommendationCard(context),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SensorCheckScreen(exerciseName: widget.exerciseName)),
                );
              },
              child: const Text("이 운동 시작하기"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildGuidePoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppColors.primary, size: 22),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildRecommendationCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("추천 세트/반복", style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildRecommendItem("3-5", "세트"),
                Container(width: 1, height: 30, color: AppColors.textSecondary.withValues(alpha: 0.3)),
                _buildRecommendItem("8-12", "반복"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
        Text(label, style: const TextStyle(fontSize: 14, color: AppColors.textSecondary)),
      ],
    );
  }
}
