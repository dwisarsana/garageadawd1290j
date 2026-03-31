import 'package:flutter/cupertino.dart';
import '../models/garage_project_model.dart';
import '../services/shared_preferences_service.dart';

class GarageProvider with ChangeNotifier {
  final SharedPreferencesService _prefsService = SharedPreferencesService();

  List<GarageProject> _projects = [];
  GarageProject? _lastProject;
  String _appearanceMode = 'Industrial Dark';
  String _animationMode = 'Balanced';
  bool _hapticEnabled = true;
  bool _isLoading = false;
  int _currentTabIndex = 0;

  List<GarageProject> get projects => _projects;
  int get currentTabIndex => _currentTabIndex;

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }
  GarageProject? get lastProject => _lastProject;
  String get appearanceMode => _appearanceMode;
  String get animationMode => _animationMode;
  bool get hapticEnabled => _hapticEnabled;
  bool get isLoading => _isLoading;

  GarageProvider() {
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    _projects = await _prefsService.getProjects();
    _lastProject = await _prefsService.getLastProject();
    _appearanceMode = await _prefsService.getAppearanceMode();
    _animationMode = await _prefsService.getAnimationMode();
    _hapticEnabled = await _prefsService.getHapticFeedback();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveProject(GarageProject project) async {
    await _prefsService.saveProject(project);
    _projects.insert(0, project);
    _lastProject = project;
    notifyListeners();
  }

  Future<void> deleteProject(String id) async {
    await _prefsService.deleteProject(id);
    _projects.removeWhere((p) => p.id == id);
    if (_lastProject?.id == id) {
      _lastProject = _projects.isNotEmpty ? _projects.first : null;
    }
    notifyListeners();
  }

  Future<void> setAppearanceMode(String mode) async {
    _appearanceMode = mode;
    await _prefsService.setAppearanceMode(mode);
    notifyListeners();
  }

  Future<void> setAnimationMode(String mode) async {
    _animationMode = mode;
    await _prefsService.setAnimationMode(mode);
    notifyListeners();
  }

  Future<void> setHapticEnabled(bool enabled) async {
    _hapticEnabled = enabled;
    await _prefsService.setHapticFeedback(enabled);
    notifyListeners();
  }

  Future<void> resetAll() async {
    await _prefsService.clearAll();
    _projects = [];
    _lastProject = null;
    _appearanceMode = 'Industrial Dark';
    _animationMode = 'Balanced';
    _hapticEnabled = true;
    notifyListeners();
  }
}
