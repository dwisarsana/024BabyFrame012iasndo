import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/baby_frame_project_model.dart';
import '../mock/mock_data.dart';

class SharedPreferencesService {
  static const String _projectsKey = 'baby_frame_projects';
  static const String _lastProjectKey = 'baby_frame_last_project';
  static const String _settingsKey = 'baby_frame_settings';

  Future<void> saveProject(BabyFrameProject project) async {
    final prefs = await SharedPreferences.getInstance();

    // Save to list
    final List<String> projectsJson = prefs.getStringList(_projectsKey) ?? [];

    // Check if exists and update or add
    int index = projectsJson.indexWhere((jsonStr) {
      final p = BabyFrameProject.fromJson(jsonStr);
      return p.id == project.id;
    });

    if (index != -1) {
      projectsJson[index] = project.toJson();
    } else {
      projectsJson.add(project.toJson());
    }

    await prefs.setStringList(_projectsKey, projectsJson);

    // Save as last project
    await prefs.setString(_lastProjectKey, project.toJson());
  }

  static const String _isFirstRunKey = 'baby_frame_is_first_run';

  Future<List<BabyFrameProject>> getProjects() async {
    final prefs = await SharedPreferences.getInstance();
    final isFirstRun = prefs.getBool(_isFirstRunKey) ?? true;

    if (isFirstRun) {
      await prefs.setBool(_isFirstRunKey, false);
      // Seed mock data on first run
      for (var project in MockData.historyProjects) {
        await saveProject(project);
      }
      return MockData.historyProjects;
    }

    final List<String> projectsJson = prefs.getStringList(_projectsKey) ?? [];
    return projectsJson.map((jsonStr) => BabyFrameProject.fromJson(jsonStr)).toList();
  }

  Future<BabyFrameProject?> getLastProject() async {
    final prefs = await SharedPreferences.getInstance();
    final String? projectJson = prefs.getString(_lastProjectKey);

    if (projectJson == null) {
      return MockData.lastProject;
    }

    return BabyFrameProject.fromJson(projectJson);
  }

  Future<void> deleteProject(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> projectsJson = prefs.getStringList(_projectsKey) ?? [];

    projectsJson.removeWhere((jsonStr) {
      final p = BabyFrameProject.fromJson(jsonStr);
      return p.id == id;
    });

    await prefs.setStringList(_projectsKey, projectsJson);

    // Update last project if it was deleted
    final String? lastProjectJson = prefs.getString(_lastProjectKey);
    if (lastProjectJson != null) {
      final lastProject = BabyFrameProject.fromJson(lastProjectJson);
      if (lastProject.id == id) {
        if (projectsJson.isNotEmpty) {
           await prefs.setString(_lastProjectKey, projectsJson.last);
        } else {
           await prefs.remove(_lastProjectKey);
        }
      }
    }
  }

  Future<void> saveSettings(Map<String, dynamic> settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_settingsKey, json.encode(settings));
  }

  Future<Map<String, dynamic>> getSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final String? settingsJson = prefs.getString(_settingsKey);
    if (settingsJson == null) {
      return {
        'appearance_mode': 'Baby Dream',
        'animation_mode': 'Balanced',
        'haptic_feedback': true,
      };
    }
    return json.decode(settingsJson);
  }

  Future<void> resetAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
