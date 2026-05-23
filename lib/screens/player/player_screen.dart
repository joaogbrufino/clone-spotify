import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../services/player_service.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  @override
  void initState() {
    super.initState();
    PlayerService.instance.setPlayerScreenActive(true);
  }

  @override
  void dispose() {
    PlayerService.instance.setPlayerScreenActive(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final player = PlayerService.instance;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: player,
          builder: (context, _) {
            if (!player.hasSong) {
              return const Center(
                child: Text(
                  'Nenhuma música tocando',
                  style: TextStyle(color: Colors.white),
                ),
              );
            }
            return _PlayerBody(player: player);
          },
        ),
      ),
    );
  }
}

class _PlayerBody extends StatelessWidget {
  final PlayerService player;
  const _PlayerBody({required this.player});

  String _format(Duration d) {
    final m = d.inMinutes.toString();
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _handleSwipe(DragEndDetails details) {
    final velocity = details.primaryVelocity ?? 0;
    if (velocity < -300) {
      player.next();
    } else if (velocity > 300) {
      player.previous();
    }
  }

  @override
  Widget build(BuildContext context) {
    final song = player.currentSong!;
    final hasCover = song.coverUrl != null && song.coverUrl!.isNotEmpty;

    return GestureDetector(
      onHorizontalDragEnd: _handleSwipe,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'TOCANDO DE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                      Text(
                        player.contextName.isEmpty
                            ? 'Reprodução'
                            : player.contextName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: hasCover
                    ? Image.network(
                        song.coverUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.card,
                          child: const Icon(
                            Icons.album,
                            color: Colors.white24,
                            size: 80,
                          ),
                        ),
                      )
                    : Container(
                        color: AppColors.card,
                        child: const Icon(
                          Icons.album,
                          color: Colors.white24,
                          size: 80,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        song.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        song.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 8),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 6,
                ),
                overlayShape: const RoundSliderOverlayShape(
                  overlayRadius: 14,
                ),
              ),
              child: Slider(
                value: player.progress,
                activeColor: Colors.white,
                inactiveColor: Colors.white24,
                onChanged: player.seekTo,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _format(player.position),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
                Text(
                  _format(player.duration),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: const Icon(Icons.shuffle, color: Colors.white),
                  onPressed: () {},
                ),
                IconButton(
                  iconSize: 36,
                  icon: Icon(
                    Icons.skip_previous,
                    color: player.hasPrevious
                        ? Colors.white
                        : Colors.white38,
                  ),
                  onPressed: player.hasPrevious ? player.previous : null,
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    iconSize: 40,
                    icon: Icon(
                      player.isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.black,
                    ),
                    onPressed: player.togglePlay,
                  ),
                ),
                IconButton(
                  iconSize: 36,
                  icon: Icon(
                    Icons.skip_next,
                    color: player.hasNext ? Colors.white : Colors.white38,
                  ),
                  onPressed: player.hasNext ? player.next : null,
                ),
                IconButton(
                  icon: const Icon(Icons.repeat, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
