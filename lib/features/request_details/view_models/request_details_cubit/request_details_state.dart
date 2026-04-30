part of 'request_details_cubit.dart';

@immutable
abstract class RequestDetailsState {}

class RequestDetailsInitial extends RequestDetailsState {}

class GetUserEmailLoading extends RequestDetailsState {}

class GetUserEmailSuccess extends RequestDetailsState {
  final String email;
  GetUserEmailSuccess(this.email);
}

class GetUserEmailFailed extends RequestDetailsState {
  final String errorMessage;
  GetUserEmailFailed(this.errorMessage);
}
