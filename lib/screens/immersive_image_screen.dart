import 'package:flutter/material.dart';
import 'package:immersive_image/screens/provider/immersive_image_provider.dart';
import 'package:immersive_image/screens/widgets/image_shimmer.dart';
import 'package:immersive_image/screens/widgets/image_widget.dart';
import 'package:provider/provider.dart';

class ImmersiveImageScreen extends StatefulWidget {
  const ImmersiveImageScreen({super.key});

  @override
  State<ImmersiveImageScreen> createState() => _ImmersiveImageScreen();
}

class _ImmersiveImageScreen extends State<ImmersiveImageScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _controller.repeat();
    _controller.stop();

    Future.microtask(
      () => Provider.of<ImmersiveImageProvider>(
        context,
        listen: false,
      ).loadImage(_controller),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ImmersiveImageProvider>();

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 1000),
        color: provider.backgroundColor,
        child: Stack(
          children: [
            Container(
              color: Colors.black.withValues(alpha: 0.2),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50.0),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 2000),
                    switchInCurve: Curves.easeIn,
                    switchOutCurve: Curves.easeOut,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: const Offset(1, 15),
                          ),
                        ],
                      ),
                      child: AspectRatio(
                        key: ValueKey(provider.imageUrl),
                        aspectRatio: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: provider.isLoading && provider.imageUrl == null
                              ? ImageShimmer()
                              : ImageWidget(imageUrl: provider.imageUrl!),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                ElevatedButton.icon(
                  onPressed: provider.isLoading
                      ? null
                      : () {
                          provider.loadImage(_controller);
                        },
                  icon: RotationTransition(
                    turns: _controller,
                    child: const Icon(Icons.refresh),
                  ),
                  label: const Text('Another'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
