import 'package:get/get.dart';

enum ViewState { idle, loading, error, success }

class BaseViewModel extends GetxController {
  final Rx<ViewState> _state = ViewState.idle.obs;
  final RxString _errorMessage = ''.obs;
  final RxString _errorCode = ''.obs; 

  ViewState get state => _state.value;
  String get errorMessage => _errorMessage.value;
  String get errorCode => _errorCode.value;

  bool get isLoading => _state.value == ViewState.loading;
  bool get isError => _state.value == ViewState.error;
  bool get isIdle => _state.value == ViewState.idle;
  bool get isSuccess => _state.value == ViewState.success;

  void setState(ViewState viewState) {
    _state.value = viewState;
  }

  void setError(String message, {String? code}) {
    _errorMessage.value = message;
    
    if (code != null) {
      _errorCode.value = code;
      
      if (code == 'POST_RETURNED_CONFLICT') {
      }
    }
    
    _state.value = ViewState.error;
  }

  void setLoading() {
    _state.value = ViewState.loading;
  }

  void setIdle() {
    _state.value = ViewState.idle;
  }

  void setSuccess() {
    _state.value = ViewState.success;
  }
}