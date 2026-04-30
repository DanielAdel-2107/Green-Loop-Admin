import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:green_loop_admin/core/di/dependancy_injection.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'request_details_state.dart';

class RequestDetailsCubit extends Cubit<RequestDetailsState> {
  RequestDetailsCubit() : super(RequestDetailsInitial());

  Future<void> getUserEmail(String userId) async {
    emit(GetUserEmailLoading());
    try {
      final response = await getIt<SupabaseClient>()
          .from('customerss')
          .select('email')
          .eq('id', userId)
          .single();
      
      final email = response['email'] as String?;
      emit(GetUserEmailSuccess(email ?? "Not Assign"));
    } catch (e) {
      emit(GetUserEmailFailed(e.toString()));
    }
  }
}
