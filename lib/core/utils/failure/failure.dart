import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

abstract class Failures {
  final String message;

  Failures({required this.message});
}
class StripeFailure extends Failures {
  StripeFailure({required super.message});

  factory StripeFailure.fromStripeException(StripeException e) {
    switch (e.error.code) {
      case FailureCode.Canceled:
        return StripeFailure(message: 'Payment was canceled');
      case FailureCode.Timeout:
        return StripeFailure(message: 'Payment timed out');
      case FailureCode.Failed:
      case FailureCode.Unknown:
        return StripeFailure(
          message:
          e.error.localizedMessage ?? e.error.message ?? 'Payment failed',
        );
    }
  }
}
class CacheFailure extends Failures {
  CacheFailure({required super.message});
}

class NetworkFailure extends Failures {
  NetworkFailure({required super.message});
}

class ServerFailure extends Failures {
  ServerFailure({required super.message});

  factory ServerFailure.fromDioException(DioException dio) {
    switch (dio.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(message: 'Connection Timeout');
      case DioExceptionType.sendTimeout:
        return ServerFailure(message: 'Send Timeout');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(message: 'Receive Timeout');
      case DioExceptionType.badCertificate:
        return ServerFailure(message: 'Bad Certificate');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dio.response!.statusCode!,
          dio.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(message: 'Request Cancelled');
      case DioExceptionType.connectionError:
        return ServerFailure(message: 'Connection Error');
      case DioExceptionType.unknown:
        return ServerFailure(message: 'Unknown Error');
      case DioExceptionType.transformTimeout:
        return ServerFailure(message: 'Transform Timeout');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 404) {
      return ServerFailure(
        message: 'Your Request was not found please try again later',
      );
    } else if (statusCode == 500) {
      return ServerFailure(
        message: 'There is an error in the server please try again later',
      );
    } else if (statusCode == 401 || statusCode == 400 || statusCode == 403) {
      return ServerFailure(message: response['error']['message']);
    } else {
      return ServerFailure(
        message: 'There are some errors please try again later',
      );
    }
  }
}

