import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../client.dart';

/// Persists and exposes the user's theme preference.
final themeModeProvider = StateNotifierProvider<ThemeModeController, ThemeMode>(
  (ref) => ThemeModeController(),
);

class ThemeModeController extends StateNotifier<ThemeMode> {
  ThemeModeController() : super(ThemeMode.system) {
    _load();
  }

  static const _key = 'civiclens_theme_mode';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_key);
    if (value != null) {
      state = switch (value) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      };
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      mode == ThemeMode.light
          ? 'light'
          : mode == ThemeMode.dark
          ? 'dark'
          : 'system',
    );
  }
}

/// Whether onboarding has been completed.
final onboardingCompletedProvider =
    StateNotifierProvider<OnboardingController, bool>(
      (ref) => OnboardingController(),
    );

class OnboardingController extends StateNotifier<bool> {
  OnboardingController() : super(false) {
    _load();
  }

  static const _key = 'civiclens_onboarding_done';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(_key) ?? false;
  }

  Future<void> complete() async {
    state = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
  }
}

/// Live authentication state, driven by the Serverpod session manager.
final isAuthenticatedProvider = StateProvider<bool>((ref) {
  return client.auth.isAuthenticated;
});

/// Auth state must be kept in sync by listening to the session manager —
/// call [syncAuthState] once at app start and remove the listener on dispose.
void syncAuthState(void Function() setState) {
  setState();
  client.auth.authInfoListenable.addListener(setState);
}

/// Aggregate report statistics from the backend.
final reportStatsProvider = FutureProvider<ReportStats>((ref) async {
  return client.report.getReportStats();
});

/// Reports explorer state: filters + paginated results.
class ReportsQuery {
  const ReportsQuery({
    this.category,
    this.status,
    this.search = '',
    this.sortNewest = true,
    this.offset = 0,
    this.limit = 20,
  });

  final ReportCategory? category;
  final ReportStatus? status;
  final String search;
  final bool sortNewest;
  final int offset;
  final int limit;

  ReportsQuery copyWith({
    ReportCategory? Function()? category,
    ReportStatus? Function()? status,
    String? search,
    bool? sortNewest,
    int? offset,
    int? limit,
  }) {
    return ReportsQuery(
      category: category != null ? category() : this.category,
      status: status != null ? status() : this.status,
      search: search ?? this.search,
      sortNewest: sortNewest ?? this.sortNewest,
      offset: offset ?? this.offset,
      limit: limit ?? this.limit,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ReportsQuery &&
      other.category == category &&
      other.status == status &&
      other.search == search &&
      other.sortNewest == sortNewest &&
      other.offset == offset &&
      other.limit == limit;

  @override
  int get hashCode =>
      Object.hash(category, status, search, sortNewest, offset, limit);
}

final reportsQueryProvider = StateProvider<ReportsQuery>((ref) {
  return const ReportsQuery();
});

final reportsProvider = FutureProvider<List<Report>>((ref) async {
  final query = ref.watch(reportsQueryProvider);
  return client.report.getReports(
    category: query.category,
    status: query.status,
    search: query.search.isEmpty ? null : query.search,
    offset: query.offset,
    limit: query.limit,
  );
});

/// Reports created by the signed-in user.
final myReportsProvider = FutureProvider<List<Report>>((ref) async {
  if (!client.auth.isAuthenticated) return const [];
  return client.report.getMyReports();
});

final reportDetailProvider = FutureProvider.family<Report?, int>((
  ref,
  id,
) async {
  return client.report.getReport(id);
});

// ---------------------------------------------------------------------------
// Campus Companion assistant
// ---------------------------------------------------------------------------

class AssistantMessage {
  const AssistantMessage({
    required this.role,
    required this.content,
    this.providerConfigured = true,
  });

  final String role; // 'user' | 'assistant'
  final String content;
  final bool providerConfigured;
}

class AssistantState {
  const AssistantState({
    this.messages = const [],
    this.isSending = false,
    this.error,
    this.providerConfigured = true,
  });

  final List<AssistantMessage> messages;
  final bool isSending;
  final String? error;
  final bool providerConfigured;

  AssistantState copyWith({
    List<AssistantMessage>? messages,
    bool? isSending,
    String? error,
    bool clearError = false,
    bool? providerConfigured,
  }) {
    return AssistantState(
      messages: messages ?? this.messages,
      isSending: isSending ?? this.isSending,
      error: clearError ? null : error ?? this.error,
      providerConfigured: providerConfigured ?? this.providerConfigured,
    );
  }
}

class AssistantController extends StateNotifier<AssistantState> {
  AssistantController() : super(const AssistantState());

  Future<void> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || state.isSending) return;

    final history = [
      for (final m in state.messages.take(20))
        AssistantChatMessage(role: m.role, content: m.content),
    ];

    state = state.copyWith(
      messages: [
        ...state.messages,
        const AssistantMessage(role: 'user', content: ''),
      ],
      isSending: true,
      clearError: true,
    );
    // Replace placeholder with actual text.
    state = state.copyWith(
      messages: [
        ...state.messages.sublist(0, state.messages.length - 1),
        AssistantMessage(role: 'user', content: trimmed),
      ],
    );

    try {
      final reply = await client.assistant.chat(
        message: trimmed,
        history: history,
      );
      state = state.copyWith(
        messages: [
          ...state.messages,
          AssistantMessage(
            role: 'assistant',
            content: reply.reply,
            providerConfigured: reply.providerConfigured,
          ),
        ],
        isSending: false,
        providerConfigured: reply.providerConfigured,
      );
    } catch (e) {
      state = state.copyWith(
        isSending: false,
        error:
            'The Campus Companion could not respond right now. '
            'Please try again.',
      );
    }
  }

  void clear() {
    state = const AssistantState();
  }
}

final assistantProvider =
    StateNotifierProvider<AssistantController, AssistantState>(
      (ref) => AssistantController(),
    );
