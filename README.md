# bds

# 🚀 Flutter Base Project

A production-ready Flutter base architecture built with:

- ✅ GetX (State Management + Routing + DI)
- ✅ Modular Feature-Based Structure
- ✅ Responsive UI (ScreenUtil + Custom Extensions)
- ✅ Centralized Theme & Color System
- ✅ Enterprise Validation Framework
- ✅ Media System (Camera, Gallery, File Picker, Crop, Compress)
- ✅ Global Feedback System (Snackbar, Dialog, Toast)
- ✅ Offline Detection
- ✅ Auto Token Refresh
- ✅ Retry Failed Requests
- ✅ Centralized API Wrapper
- ✅ Premium UI Components

---

## 📂 Project Structure
lib/
├── app/
│ ├── bindings/
│ ├── routes/
│ └── themes/
│
├── core/
│ ├── base/
│ ├── constants/
│ ├── helpers/
│ ├── network/
│ ├── services/
│ ├── utils/
│ └── widgets/
│
├── modules/
│ ├── splash/
│ └── auth/
│
└── shared/


cmd to generate folder str 


mkdir -p lib/app/{bindings,routes,themes} \
lib/core/{base,network,services,utils,helpers,constants,widgets} \
lib/data/{models,repositories,providers,local} \
lib/modules/{auth,dashboard,profile,splash} \
lib/shared/{components,extensions,enums}



touch lib/app/app.dart \
lib/app/routes/app_routes.dart \
lib/app/routes/app_pages.dart \
lib/app/themes/app_theme.dart \
lib/app/themes/app_colors.dart \
lib/app/themes/app_text_styles.dart \
lib/app/bindings/initial_binding.dart \
lib/core/network/api_client.dart \
lib/core/network/api_interceptor.dart \
lib/core/utils/app_logger.dart \
lib/core/services/storage_service.dart


