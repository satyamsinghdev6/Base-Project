import '../../exports.dart';
import '../services/connectivity_service.dart';
import '../utils/app_error_handler.dart';

enum ViewState { idle, loading, success, empty, error }

abstract class BaseController extends GetxController {
  final Rx<ViewState> _state = ViewState.idle.obs;
  final RxString errorMessage = ''.obs;

  ViewState get state => _state.value;

  bool get isLoading => _state.value == ViewState.loading;
  bool get isError => _state.value == ViewState.error;
  bool get isEmpty => _state.value == ViewState.empty;

  void setLoading() => _state.value = ViewState.loading;

  void setSuccess() => _state.value = ViewState.success;

  void setEmpty() => _state.value = ViewState.empty;

  void setError(String message) {
    errorMessage.value = message;
    _state.value = ViewState.error;
  }

  /// Safe API wrapper
  Future<void> callApi({
    required Future Function() apiCall,
  }) async {
    final connectivity = Get.find<ConnectivityService>();

    if (!connectivity.isOnline.value) {
      AppErrorHandler.handle("No internet connection");
      return;
    }

    try {
      setLoading();
      await apiCall();
      setSuccess();
    } catch (e) {
      setError(e.toString());
      AppErrorHandler.handle(e.toString());
    }
  }

}
