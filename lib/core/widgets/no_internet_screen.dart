
import '../../exports.dart';

class NoInternetScreen extends StatelessWidget {
  final VoidCallback? onRetry;

  const NoInternetScreen({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AppContainer(
          width: 85.wp,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wifi_off, size: 50.spx, color: Colors.red),
              SizedBox(height: 2.hp),
              Text(
                "No Internet Connection",
                style: TextStyle(
                  fontSize: 18.spx,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 1.hp),
              Text(
                "Please check your connection and try again.",
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 3.hp),
              AppButton(
                text: "Retry",
                onTap: onRetry ?? () {},
              )
            ],
          ),
        ),
      ),
    );
  }
}
