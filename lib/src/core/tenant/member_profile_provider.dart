import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member_app/src/core/data/member_repository.dart';
import 'package:gym_member_app/src/core/supabase/supabase_client_provider.dart';
import 'package:gym_member_app/src/core/tenant/member_context_provider.dart';
import 'package:gym_member_app/src/core/tenant/member_profile.dart';

final memberProfileProvider = FutureProvider<MemberProfile?>((ref) async {
  ref.watch(authStateProvider);
  final client = ref.watch(supabaseClientProvider);
  if (client.auth.currentUser == null) return null;
  return ref.watch(memberRepositoryProvider).myProfile();
});
