import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/campus_companion.dart';

/// Floating Campus Companion launcher + chat panel, available app-wide.
class AssistantLauncher extends ConsumerStatefulWidget {
  const AssistantLauncher({super.key});

  @override
  ConsumerState<AssistantLauncher> createState() => _AssistantLauncherState();
}

class _AssistantLauncherState extends ConsumerState<AssistantLauncher>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    if (_open) {
      _anim.forward();
    } else {
      _anim.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Positioned(
      right: 20,
      bottom: 20,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizeTransition(
            sizeFactor: _anim,
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _AssistantPanel(
                width: wide ? 400 : MediaQuery.sizeOf(context).width - 40,
                onClose: _toggle,
              ),
            ),
          ),
          FloatingActionButton.small(
            heroTag: 'assistant',
            onPressed: _toggle,
            backgroundColor: Theme.of(context).colorScheme.surface,
            foregroundColor: Theme.of(context).colorScheme.onSurface,
            elevation: 4,
            child: _open
                ? const Icon(Icons.close)
                : const CampusCompanion(
                    pose: MascotPose.idle,
                    size: 34,
                    animate: true,
                  ),
          ),
        ],
      ),
    );
  }
}

class _AssistantPanel extends ConsumerStatefulWidget {
  const _AssistantPanel({required this.width, required this.onClose});

  final double width;
  final VoidCallback onClose;

  @override
  ConsumerState<_AssistantPanel> createState() => _AssistantPanelState();
}

class _AssistantPanelState extends ConsumerState<_AssistantPanel> {
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _speech = SpeechToText();
  final _tts = FlutterTts();
  bool _listening = false;
  bool _speaking = false;
  bool _speechAvailable = false;
  bool _ttsAvailable = true;
  String _interim = '';

  @override
  void initState() {
    super.initState();
    _initSpeech();
    _initTts();
  }

  Future<void> _initSpeech() async {
    try {
      _speechAvailable = await _speech.initialize(
        onError: (_) => setState(() => _listening = false),
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            setState(() => _listening = false);
          }
        },
      );
    } catch (_) {
      _speechAvailable = false;
    }
    if (mounted) setState(() {});
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(0.5);
      _tts.setCompletionHandler(() {
        if (mounted) setState(() => _speaking = false);
      });
    } catch (_) {
      _ttsAvailable = false;
    }
  }

  Future<void> _toggleMic() async {
    if (_listening) {
      await _speech.stop();
      setState(() => _listening = false);
      return;
    }
    if (!_speechAvailable) {
      _showSnack('Voice input is not available on this device.');
      return;
    }
    setState(() => _interim = '');
    await _speech.listen(
      onResult: (result) {
        setState(() => _interim = result.recognizedWords);
        if (result.finalResult && result.recognizedWords.trim().isNotEmpty) {
          _send(result.recognizedWords);
        }
      },
      listenOptions: SpeechListenOptions(
        partialResults: true,
        cancelOnError: true,
      ),
    );
    setState(() => _listening = true);
  }

  Future<void> _speak(String text) async {
    if (!_ttsAvailable) return;
    setState(() => _speaking = true);
    await _tts.speak(text);
  }

  Future<void> _send([String? text]) async {
    final message = (text ?? _input.text).trim();
    if (message.isEmpty) return;
    _input.clear();
    await _speech.stop();
    setState(() {
      _listening = false;
      _interim = '';
    });
    final before = ref.read(assistantProvider).messages.length;
    await ref.read(assistantProvider.notifier).send(message);
    final state = ref.read(assistantProvider);
    if (state.messages.length > before) {
      final last = state.messages.last;
      if (last.role == 'assistant' &&
          !last.content.contains('could not respond')) {
        _speak(last.content);
      }
    }
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _speech.stop();
    _tts.stop();
    super.dispose();
  }

  static const _suggestions = [
    'How do I report an issue?',
    'Which category should I pick?',
    'What do the report statuses mean?',
  ];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(assistantProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Speak new assistant replies once.
    ref.listen(assistantProvider, (prev, next) {
      if (next.messages.length > (prev?.messages.length ?? 0)) {
        final last = next.messages.last;
        if (last.role == 'assistant') _scrollToBottom();
      }
    });

    return Material(
      elevation: 12,
      borderRadius: BorderRadius.circular(22),
      color: isDark ? CivicColors.darkCard : CivicColors.lightSurface,
      child: Container(
        width: widget.width,
        height: 520,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isDark ? CivicColors.darkBorder : CivicColors.lightBorder,
          ),
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isDark
                        ? CivicColors.darkBorder
                        : CivicColors.lightBorder,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const CampusCompanion(
                    pose: MascotPose.idle,
                    size: 38,
                    animate: true,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Campus Companion',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(
                          state.providerConfigured
                              ? 'AI assistant'
                              : 'Built-in guidance mode',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Stop speaking',
                    onPressed: _speaking
                        ? () {
                            _tts.stop();
                            setState(() => _speaking = false);
                          }
                        : null,
                    icon: Icon(
                      _speaking ? Icons.volume_up : Icons.volume_off_outlined,
                      size: 18,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Clear chat',
                    onPressed: () =>
                        ref.read(assistantProvider.notifier).clear(),
                    icon: const Icon(Icons.delete_outline, size: 18),
                  ),
                  IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(Icons.close, size: 18),
                  ),
                ],
              ),
            ),
            // Messages
            Expanded(
              child: state.messages.isEmpty
                  ? _buildEmpty(context)
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.all(14),
                      itemCount: state.messages.length,
                      itemBuilder: (_, i) => _Bubble(
                        message: state.messages[i],
                      ),
                    ),
            ),
            if (state.isSending)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: _TypingIndicator(),
                ),
              ),
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  state.error!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 12,
                  ),
                ),
              ),
            // Voice status / interim transcript
            if (_listening || _interim.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                color: CivicColors.statusInProgress.withValues(alpha: 0.08),
                child: Row(
                  children: [
                    const Icon(
                      Icons.mic,
                      size: 16,
                      color: CivicColors.statusInProgress,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _interim.isEmpty ? 'Listening…' : _interim,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            // Input
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  IconButton(
                    tooltip: _listening ? 'Stop listening' : 'Voice input',
                    onPressed: _toggleMic,
                    icon: Icon(
                      _listening ? Icons.mic : Icons.mic_none,
                      color: _listening
                          ? CivicColors.statusInProgress
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _input,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: const InputDecoration(
                        hintText: 'Ask about reporting…',
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton.filled(
                    onPressed: state.isSending ? null : () => _send(),
                    icon: const Icon(Icons.send, size: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Center(
          child: CampusCompanion(pose: MascotPose.help, size: 72),
        ),
        const SizedBox(height: 12),
        Text(
          'Hi! I am your Campus Companion. Ask me how to report an issue, '
          'which category to choose, or what report statuses mean.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        for (final s in _suggestions)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton(
              onPressed: () => _send(s),
              style: OutlinedButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
              child: Text(s, style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message});

  final AssistantMessage message;

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == 'user';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser
              ? CivicColors.primary
              : isDark
              ? CivicColors.darkSurface
              : const Color(0xFFF0F2F5),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: Text(
          message.content,
          style: TextStyle(
            color: isUser
                ? Colors.white
                : Theme.of(context).colorScheme.onSurface,
            fontSize: 13.5,
            height: 1.5,
          ),
        ),
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CampusCompanion(pose: MascotPose.processing, size: 28),
        const SizedBox(width: 8),
        SizedBox(
          width: 56,
          height: 14,
          child: _WaveDots(),
        ),
      ],
    );
  }
}

class _WaveDots extends StatefulWidget {
  @override
  State<_WaveDots> createState() => _WaveDotsState();
}

class _WaveDotsState extends State<_WaveDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < 3; i++)
              Container(
                width: 6,
                height: 6 + 6 * ((i + _c.value * 3) % 1.0),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        );
      },
    );
  }
}
