import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://api.taskio.digital";

  // ===============================
  // TEST
  // ===============================
  static Future<void> testApi() async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/v1/tasks"),
      );

      print("TEST STATUS: ${response.statusCode}");
      print("TEST RESPONSE: ${response.body}");
    } catch (e) {
      print("TEST ERROR: $e");
    }
  }

  // ===============================
  // HEADERS
  // ===============================
  static Map<String, String> baseHeader() {
    return {
      "Content-Type": "application/json",
    };
  }

  static Map<String, String> authHeader(String token) {
    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    };
  }

  static Uri _uri(
      String path, {
        Map<String, String>? queryParameters,
      }) {
    return Uri.parse("$baseUrl$path").replace(queryParameters: queryParameters);
  }

  static Map<String, String> _cleanQuery(Map<String, dynamic?> query) {
    final result = <String, String>{};

    query.forEach((key, value) {
      if (value == null) return;
      final text = value.toString().trim();
      if (text.isEmpty) return;
      result[key] = text;
    });

    return result;
  }

  static Map<String, dynamic> _body({
    Map<String, dynamic?>? fields,
  }) {
    final result = <String, dynamic>{};

    fields?.forEach((key, value) {
      if (value != null) {
        result[key] = value;
      }
    });

    return result;
  }

  static Future<Map<String, dynamic>?> _getJson(
      String path,
      String token, {
        Map<String, String>? queryParameters,
      }) async {
    try {
      final response = await http.get(
        _uri(path, queryParameters: queryParameters),
        headers: authHeader(token),
      );

      print("GET $path STATUS: ${response.statusCode}");
      print("GET $path BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("GET $path ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> _postJson(
      String path,
      String token, {
        Map<String, String>? queryParameters,
        Map<String, dynamic>? body,
      }) async {
    try {
      final response = await http.post(
        _uri(path, queryParameters: queryParameters),
        headers: authHeader(token),
        body: body == null ? null : jsonEncode(body),
      );

      print("POST $path STATUS: ${response.statusCode}");
      print("POST $path BODY: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("POST $path ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> _patchJson(
      String path,
      String token, {
        Map<String, String>? queryParameters,
        Map<String, dynamic>? body,
      }) async {
    try {
      final response = await http.patch(
        _uri(path, queryParameters: queryParameters),
        headers: authHeader(token),
        body: body == null ? null : jsonEncode(body),
      );

      print("PATCH $path STATUS: ${response.statusCode}");
      print("PATCH $path BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("PATCH $path ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> _putJson(
      String path,
      String token, {
        Map<String, String>? queryParameters,
        Map<String, dynamic>? body,
      }) async {
    try {
      final response = await http.put(
        _uri(path, queryParameters: queryParameters),
        headers: authHeader(token),
        body: body == null ? null : jsonEncode(body),
      );

      print("PUT $path STATUS: ${response.statusCode}");
      print("PUT $path BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("PUT $path ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> _deleteJson(
      String path,
      String token, {
        Map<String, String>? queryParameters,
        Map<String, dynamic>? body,
      }) async {
    try {
      final response = await http.delete(
        _uri(path, queryParameters: queryParameters),
        headers: authHeader(token),
        body: body == null ? null : jsonEncode(body),
      );

      print("DELETE $path STATUS: ${response.statusCode}");
      print("DELETE $path BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("DELETE $path ERROR: $e");
      return null;
    }
  }

  // ===============================
  // AUTH
  // ===============================
  static Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        _uri("/v1/auth/login"),
        headers: baseHeader(),
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      print("LOGIN STATUS: ${response.statusCode}");
      print("LOGIN RESPONSE: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("LOGIN ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getMe(String token) async {
    return _getJson("/v1/auth/me", token);
  }

  static Future<Map<String, dynamic>?> register({
    required String orgName,
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String timezone,
  }) async {
    try {
      final response = await http.post(
        _uri("/v1/auth/register"),
        headers: baseHeader(),
        body: jsonEncode({
          "orgName": orgName,
          "email": email,
          "password": password,
          "firstName": firstName,
          "lastName": lastName,
          "timezone": timezone,
        }),
      );

      print("REGISTER STATUS: ${response.statusCode}");
      print("REGISTER RESPONSE: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("REGISTER ERROR: $e");
      return null;
    }
  }

  // ===============================
  // PROJECTS
  // ===============================
  static Future<List<dynamic>?> getProjects(String token) async {
    try {
      final response = await http.get(
        _uri("/v1/projects"),
        headers: authHeader(token),
      );

      print("PROJECTS STATUS: ${response.statusCode}");
      print("PROJECTS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }

      return null;
    } catch (e) {
      print("PROJECTS ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getProjectBoard(
      String token,
      String projectId,
      ) async {
    return _getJson("/v1/projects/$projectId/board", token);
  }

  static Future<List<dynamic>?> getProjectSprints(
      String token,
      String projectId,
      ) async {
    try {
      final response = await http.get(
        _uri("/v1/projects/$projectId/sprints"),
        headers: authHeader(token),
      );

      print("PROJECT SPRINTS STATUS: ${response.statusCode}");
      print("PROJECT SPRINTS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }

      return null;
    } catch (e) {
      print("PROJECT SPRINTS ERROR: $e");
      return null;
    }
  }
  // ===============================
  // PROJECT DETAILS / MANAGEMENT
  // ===============================

  static Future<Map<String, dynamic>?> getProjectById(
      String token,
      String projectId,
      ) async {
    return _getJson("/v1/projects/$projectId", token);
  }

  static Future<Map<String, dynamic>?> getProjectOverview(
      String token,
      String projectId,
      ) async {
    return _getJson("/v1/projects/$projectId/overview", token);
  }

  static Future<Map<String, dynamic>?> getProjectStats(
      String token,
      String projectId,
      ) async {
    return _getJson("/v1/projects/$projectId/stats", token);
  }

  static Future<List<dynamic>?> getProjectMembers(
      String token,
      String projectId,
      ) async {
    try {
      final response = await http.get(
        _uri("/v1/projects/$projectId/members"),
        headers: authHeader(token),
      );

      print("PROJECT MEMBERS STATUS: ${response.statusCode}");
      print("PROJECT MEMBERS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }

      return null;
    } catch (e) {
      print("PROJECT MEMBERS ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getProjectKanban(
      String token,
      String projectId,
      ) async {
    return _getJson("/v1/projects/$projectId/kanban", token);
  }

  static Future<Map<String, dynamic>?> createProject(
      String token, {
        required String name,
        String? description,
        String? startDate,
        String? targetDate,
        List<String>? teamIds,
        List<String>? memberUserIds,
        List<String>? excludedMemberUserIds,
        String? managerUserId,
        String? color,
        int? estimatedHours,
      }) async {
    return _postJson(
      "/v1/projects",
      token,
      body: _body(fields: {
        "name": name,
        "description": description,
        "startDate": startDate,
        "targetDate": targetDate,
        "teamIds": teamIds,
        "memberUserIds": memberUserIds,
        "excludedMemberUserIds": excludedMemberUserIds,
        "managerUserId": managerUserId,
        "color": color,
        "estimatedHours": estimatedHours,
      }),
    );
  }

  static Future<Map<String, dynamic>?> updateProject(
      String token,
      String projectId, {
        String? name,
        String? description,
        String? status,
        String? startDate,
        String? targetDate,
        List<String>? teamIds,
        List<String>? memberUserIds,
        List<String>? excludedMemberUserIds,
        String? managerUserId,
        String? ownerUserId,
        String? color,
        int? estimatedHours,
        bool? isArchived,
      }) async {
    return _patchJson(
      "/v1/projects/$projectId",
      token,
      body: _body(fields: {
        "name": name,
        "description": description,
        "status": status,
        "startDate": startDate,
        "targetDate": targetDate,
        "teamIds": teamIds,
        "memberUserIds": memberUserIds,
        "excludedMemberUserIds": excludedMemberUserIds,
        "managerUserId": managerUserId,
        "ownerUserId": ownerUserId,
        "color": color,
        "estimatedHours": estimatedHours,
        "isArchived": isArchived,
      }),
    );
  }

  static Future<Map<String, dynamic>?> archiveProject(
      String token,
      String projectId,
      ) async {
    return _postJson("/v1/projects/$projectId/archive", token);
  }

  static Future<Map<String, dynamic>?> unarchiveProject(
      String token,
      String projectId,
      ) async {
    return _postJson("/v1/projects/$projectId/unarchive", token);
  }

  // ===============================
  // TASKS
  // ===============================
  static Future<List<dynamic>?> getTasks(
      String token, {
        String? projectId,
        String? assigneeId,
        String? status,
        String? priority,
        String? sprintId,
        bool? inBacklog,
        String? label,
        int page = 1,
        int limit = 25,
        bool? archived,
      }) async {
    try {
      final response = await http.get(
        _uri(
          "/v1/tasks",
          queryParameters: _cleanQuery({
            "projectId": projectId,
            "assigneeId": assigneeId,
            "status": status,
            "priority": priority,
            "sprintId": sprintId,
            "inBacklog": inBacklog,
            "label": label,
            "page": page,
            "limit": limit,
            "archived": archived,
          }),
        ),
        headers: authHeader(token),
      );

      print("TASKS STATUS: ${response.statusCode}");
      print("TASKS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }
      return null;
    } catch (e) {
      print("TASKS ERROR: $e");
      return null;
    }
  }

  static Future<List<dynamic>?> getArchivedTasks(
      String token, {
        required String projectId,
        String? assigneeId,
        String? status,
        String? priority,
        String? sprintId,
        String? label,
        int page = 1,
        int limit = 25,
      }) async {
    try {
      final response = await http.get(
        _uri(
          "/v1/tasks/archived",
          queryParameters: _cleanQuery({
            "projectId": projectId,
            "assigneeId": assigneeId,
            "status": status,
            "priority": priority,
            "sprintId": sprintId,
            "label": label,
            "page": page,
            "limit": limit,
          }),
        ),
        headers: authHeader(token),
      );

      print("ARCHIVED TASKS STATUS: ${response.statusCode}");
      print("ARCHIVED TASKS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }
      return null;
    } catch (e) {
      print("ARCHIVED TASKS ERROR: $e");
      return null;
    }
  }

  static Future<List<dynamic>?> searchTasks(
      String token, {
        required String projectId,
        String? rwql,
        String? q,
        String? status,
        String? assigneeId,
        String? versionId,
        int page = 1,
        int limit = 25,
        String? orderBy,
      }) async {
    try {
      final response = await http.get(
        _uri(
          "/v1/tasks/search",
          queryParameters: _cleanQuery({
            "projectId": projectId,
            "rwql": rwql,
            "q": q,
            "status": status,
            "assigneeId": assigneeId,
            "versionId": versionId,
            "page": page,
            "limit": limit,
            "orderBy": orderBy,
          }),
        ),
        headers: authHeader(token),
      );

      print("TASK SEARCH STATUS: ${response.statusCode}");
      print("TASK SEARCH BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }
      return null;
    } catch (e) {
      print("TASK SEARCH ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getTaskById(
      String token,
      String id,
      ) async {
    return _getJson("/v1/tasks/$id", token);
  }

  static Future<Map<String, dynamic>?> createTask(
      String token,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/tasks", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateTask(
      String token,
      String id,
      Map<String, dynamic> body,
      ) async {
    return _patchJson("/v1/tasks/$id", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateTaskPut(
      String token,
      String id,
      Map<String, dynamic> body,
      ) async {
    return _putJson("/v1/tasks/$id", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateTaskAlias(
      String token,
      String id,
      Map<String, dynamic> body,
      ) async {
    return _patchJson("/v1/tasks/$id/update", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateTaskStatus(
      String token,
      String id,
      String status, {
        String? resolution,
        String? comment,
        String? transitionNote,
      }) async {
    return _patchJson("/v1/tasks/$id/status", token, body: {
      "status": status,
      "resolution": resolution,
      "comment": comment,
      "transitionNote": transitionNote,
    });
  }

  static Future<Map<String, dynamic>?> updateTaskRank(
      String token,
      String id, {
        required int rank,
        String? sprintId,
        String? expectedUpdatedAt,
      }) async {
    return _patchJson("/v1/tasks/$id/rank", token, body: {
      "rank": rank,
      "sprintId": sprintId,
      "expectedUpdatedAt": expectedUpdatedAt,
    });
  }

  static Future<Map<String, dynamic>?> reorderTask(
      String token,
      String id, {
        required String columnId,
        required int position,
        String? expectedUpdatedAt,
      }) async {
    return _patchJson("/v1/tasks/$id/reorder", token, body: {
      "columnId": columnId,
      "position": position,
      "expectedUpdatedAt": expectedUpdatedAt,
    });
  }

  static Future<Map<String, dynamic>?> moveTaskPosition(
      String token,
      String id, {
        required String columnId,
        required int position,
        String? expectedUpdatedAt,
      }) async {
    return _patchJson("/v1/tasks/$id/position", token, body: {
      "columnId": columnId,
      "position": position,
      "expectedUpdatedAt": expectedUpdatedAt,
    });
  }

  static Future<Map<String, dynamic>?> bulkUpdateTasks(
      String token, {
        required List<String> issueIds,
        Map<String, dynamic>? updates,
      }) async {
    return _postJson("/v1/tasks/bulk", token, body: {
      "issueIds": issueIds,
      "updates": updates ?? {},
    });
  }

  static Future<Map<String, dynamic>?> archiveTask(
      String token,
      String id,
      ) async {
    return _postJson("/v1/tasks/$id/archive", token);
  }

  static Future<Map<String, dynamic>?> unarchiveTask(
      String token,
      String id,
      ) async {
    return _postJson("/v1/tasks/$id/unarchive", token);
  }

  static Future<Map<String, dynamic>?> deleteTask(
      String token,
      String id,
      ) async {
    return _deleteJson("/v1/tasks/$id", token);
  }

  static Future<Map<String, dynamic>?> getTaskActivity(
      String token,
      String id,
      ) async {
    return _getJson("/v1/tasks/$id/activity", token);
  }

  static Future<Map<String, dynamic>?> getTaskHistory(
      String token,
      String id,
      ) async {
    return _getJson("/v1/tasks/$id/history", token);
  }

  // ===============================
  // COMMENTS
  // ===============================
  static Future<Map<String, dynamic>?> addTaskComment(
      String token,
      String taskId,
      String content,
      ) async {
    return _postJson("/v1/tasks/$taskId/comments", token, body: {
      "content": content,
    });
  }

  static Future<Map<String, dynamic>?> editTaskComment(
      String token,
      String taskId,
      String commentId,
      String content,
      ) async {
    return _putJson("/v1/tasks/$taskId/comments/$commentId", token, body: {
      "content": content,
    });
  }

  static Future<Map<String, dynamic>?> deleteTaskComment(
      String token,
      String taskId,
      String commentId,
      ) async {
    return _deleteJson("/v1/tasks/$taskId/comments/$commentId", token);
  }

  // ===============================
  // WORKLOGS
  // ===============================
  static Future<Map<String, dynamic>?> addWorklog(
      String token,
      String taskId, {
        required int timeSpent,
        String? comment,
        String? loggedDate,
        String source = "manual",
      }) async {
    return _postJson("/v1/tasks/$taskId/worklogs", token, body: {
      "timeSpent": timeSpent,
      "comment": comment,
      "loggedDate": loggedDate,
      "source": source,
    });
  }

  static Future<List<dynamic>?> getWorklogs(
      String token,
      String taskId,
      ) async {
    try {
      final response = await http.get(
        _uri("/v1/tasks/$taskId/worklogs"),
        headers: authHeader(token),
      );

      print("WORKLOGS STATUS: ${response.statusCode}");
      print("WORKLOGS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
        return [items];
      }
      return null;
    } catch (e) {
      print("WORKLOGS ERROR: $e");
      return null;
    }
  }

  // ===============================
  // ASSIGNEE / DEPENDENCIES / WATCHERS / LINKS
  // ===============================
  static Future<Map<String, dynamic>?> assignTask(
      String token,
      String taskId, {
        String? assigneeId,
      }) async {
    return _patchJson("/v1/tasks/$taskId/assignee", token, body: {
      if (assigneeId != null) "assigneeId": assigneeId,
    });
  }

  static Future<Map<String, dynamic>?> addDependency(
      String token,
      String taskId,
      String depId,
      ) async {
    return _postJson("/v1/tasks/$taskId/dependencies", token, body: {
      "depId": depId,
    });
  }

  static Future<Map<String, dynamic>?> removeDependency(
      String token,
      String taskId,
      String depId,
      ) async {
    return _deleteJson("/v1/tasks/$taskId/dependencies/$depId", token);
  }

  static Future<Map<String, dynamic>?> addWatcher(
      String token,
      String taskId,
      String watchUserId,
      ) async {
    return _postJson("/v1/tasks/$taskId/watchers", token, body: {
      "watchUserId": watchUserId,
    });
  }

  static Future<Map<String, dynamic>?> removeWatcher(
      String token,
      String taskId,
      String watchUserId,
      ) async {
    return _deleteJson("/v1/tasks/$taskId/watchers/$watchUserId", token);
  }

  static Future<Map<String, dynamic>?> addIssueLink(
      String token,
      String taskId,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/tasks/$taskId/links", token, body: body);
  }

  static Future<Map<String, dynamic>?> removeIssueLink(
      String token,
      String taskId,
      String linkId,
      ) async {
    return _deleteJson("/v1/tasks/$taskId/links/$linkId", token);
  }

  // ===============================
  // ATTACHMENTS
  // ===============================
  static Future<Map<String, dynamic>?> uploadTaskAttachment(
      String token,
      String taskId,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/tasks/$taskId/attachments", token, body: body);
  }

  static Future<Map<String, dynamic>?> removeTaskAttachment(
      String token,
      String taskId,
      String attachId,
      ) async {
    return _deleteJson("/v1/tasks/$taskId/attachments/$attachId", token);
  }

  static Future<Map<String, dynamic>?> downloadTaskAttachment(
      String token,
      String taskId,
      String attachId,
      ) async {
    return _getJson("/v1/tasks/$taskId/attachments/$attachId/download", token);
  }

  // ===============================
  // STATS
  // ===============================
  static Future<Map<String, dynamic>?> getTaskStats(
      String token, {
        required String startDate,
        required String endDate,
        required String timezone,
        bool compareToPrevious = false,
        String? userId,
        String scope = "assigned_to",
      }) async {
    return _getJson("/v1/tasks/stats", token, queryParameters: _cleanQuery({
      "startDate": startDate,
      "endDate": endDate,
      "timezone": timezone,
      "compareToPrevious": compareToPrevious,
      "userId": userId,
      "scope": scope,
    }));
  }

  static Future<Map<String, dynamic>?> getSprintStats(
      String token, {
        required String projectId,
        required String sprintId,
      }) async {
    return _getJson("/v1/tasks/sprint-stats", token, queryParameters: {
      "projectId": projectId,
      "sprintId": sprintId,
    });
  }

  // ===============================
  // NOTIFICATIONS
  // ===============================
  static Future<List<Map<String, dynamic>>?> getNotifications(
      String token,
      ) async {
    try {
      final response = await http.get(
        _uri("/v1/notifications"),
        headers: authHeader(token),
      );

      print("NOTIFICATIONS LIST STATUS: ${response.statusCode}");
      print("NOTIFICATIONS LIST BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];

        if (items is List) {
          return items
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList();
        }
      }

      return null;
    } catch (e) {
      print("NOTIFICATIONS LIST ERROR: $e");
      return null;
    }
  }

  static Future<int> getUnreadNotificationsCount(String token) async {
    try {
      final response = await http.get(
        _uri("/v1/notifications/unread-count"),
        headers: authHeader(token),
      );

      print("NOTIFICATION COUNT STATUS: ${response.statusCode}");
      print("NOTIFICATION COUNT BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final notif = data["data"];

        if (notif is int) return notif;
        if (notif is num) return notif.toInt();

        if (notif is Map<String, dynamic>) {
          if (notif["count"] is int) return notif["count"] as int;
          if (notif["unreadCount"] is int) return notif["unreadCount"] as int;
          if (notif["read"] is bool) return notif["read"] == false ? 1 : 0;
        }
      }

      return 0;
    } catch (e) {
      print("NOTIFICATION COUNT ERROR: $e");
      return 0;
    }
  }

  static Future<Map<String, dynamic>?> markAllNotificationsRead(
      String token,
      ) async {
    return _postJson("/v1/notifications/mark-all-read", token);
  }

  static Future<Map<String, dynamic>?> dismissNotification(
      String token,
      String id,
      ) async {
    return _patchJson("/v1/notifications/$id/dismiss", token);
  }

  static Future<Map<String, dynamic>?> getNotificationPreferences(
      String token,
      ) async {
    return _getJson("/v1/notifications/preferences", token);
  }

  static Future<Map<String, dynamic>?> updateNotificationPreferences(
      String token,
      Map<String, dynamic> payload,
      ) async {
    return _patchJson("/v1/notifications/preferences", token, body: payload);
  }
// ===============================
// CHAT / CHANNELS / MESSAGES / VOICE
// ===============================

  static Future<List<dynamic>?> _getListJson(
      String path,
      String token, {
        Map<String, String>? queryParameters,
      }) async {
    try {
      final response = await http.get(
        _uri(path, queryParameters: queryParameters),
        headers: authHeader(token),
      );

      print("GET $path STATUS: ${response.statusCode}");
      print("GET $path BODY: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded is Map<String, dynamic>) {
          final data = decoded["data"];
          if (data is List) return data;
          if (data != null) return [data];
        }
      }

      return null;
    } catch (e) {
      print("GET $path ERROR: $e");
      return null;
    }
  }

  static Future<List<dynamic>?> getChannels(String token) async {
    return _getListJson("/v1/channels", token);
  }

  static Future<Map<String, dynamic>?> getChannelById(
      String token,
      String channelId,
      ) async {
    return _getJson("/v1/channels/$channelId", token);
  }

  static Future<Map<String, dynamic>?> createChannel(
      String token,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/channels", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateChannel(
      String token,
      String channelId, {
        String? name,
        String? description,
      }) async {
    return _putJson("/v1/channels/$channelId", token, body: {
      "name": name,
      "description": description,
    });
  }

  static Future<Map<String, dynamic>?> archiveChannel(
      String token,
      String channelId,
      ) async {
    return _deleteJson("/v1/channels/$channelId", token);
  }

  static Future<Map<String, dynamic>?> addChannelMember(
      String token,
      String channelId,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/channels/$channelId/members", token, body: body);
  }

  static Future<Map<String, dynamic>?> removeChannelMember(
      String token,
      String channelId,
      String targetUserId,
      ) async {
    return _deleteJson(
      "/v1/channels/$channelId/members/$targetUserId",
      token,
    );
  }

  static Future<Map<String, dynamic>?> markChannelRead(
      String token,
      String channelId,
      ) async {
    return _postJson("/v1/channels/$channelId/read", token);
  }

  static Future<List<dynamic>?> getPinnedMessages(
      String token,
      String channelId,
      ) async {
    return _getListJson("/v1/channels/$channelId/pinned", token);
  }

  static Future<Map<String, dynamic>?> toggleChannelMute(
      String token,
      String channelId,
      ) async {
    return _putJson("/v1/channels/$channelId/mute", token, body: {});
  }

  static Future<Map<String, dynamic>?> getOrCreateDmChannel(
      String token,
      String targetUserId,
      ) async {
    return _getJson("/v1/channels/dm/$targetUserId", token);
  }

  static Future<List<dynamic>?> getChannelMessages(
      String token,
      String channelId,
      ) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/v1/channels/$channelId/messages"),
        headers: {
          "Authorization": "Bearer $token",
        },
      );

      print("GET /v1/channels/$channelId/messages STATUS: ${response.statusCode}");
      print("GET /v1/channels/$channelId/messages BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return data["data"]["messages"];
      }
    } catch (e) {
      print("GET CHANNEL MESSAGES ERROR: $e");
    }

    return [];
  }
  static Future<Map<String, dynamic>?> sendChannelMessage(
      String token,
      String channelId,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/channels/$channelId/messages", token, body: body);
  }

  static Future<Map<String, dynamic>?> uploadChannelMessage(
      String token,
      String channelId,
      String filePath, {
        String? parentId,
      }) async {
    try {
      final request = http.MultipartRequest(
        "POST",
        _uri("/v1/channels/$channelId/messages/upload"),
      );

      request.headers.addAll(authHeader(token));
      request.files.add(
        await http.MultipartFile.fromPath("file", filePath),
      );

      if (parentId != null && parentId.trim().isNotEmpty) {
        request.fields["parentId"] = parentId.trim();
      }

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);

      print("UPLOAD MESSAGE STATUS: ${response.statusCode}");
      print("UPLOAD MESSAGE BODY: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }

      return null;
    } catch (e) {
      print("UPLOAD MESSAGE ERROR: $e");
      return null;
    }
  }

  static Uri getChatAttachmentDownloadUrl(
      String messageId,
      String attachmentId,
      ) {
    return _uri("/v1/messages/$messageId/attachments/$attachmentId/download");
  }

  static Future<List<dynamic>?> getMessageReplies(
      String token,
      String messageId,
      ) async {
    return _getListJson("/v1/messages/$messageId/replies", token);
  }

  static Future<List<dynamic>?> searchMessages(
      String token, {
        Map<String, String>? queryParameters,
      }) async {
    return _getListJson(
      "/v1/messages/search",
      token,
      queryParameters: queryParameters,
    );
  }

  static Future<Map<String, dynamic>?> editMessage(
      String token,
      String messageId,
      Map<String, dynamic> body,
      ) async {
    return _putJson("/v1/messages/$messageId", token, body: body);
  }

  static Future<Map<String, dynamic>?> deleteMessage(
      String token,
      String messageId,
      ) async {
    return _deleteJson("/v1/messages/$messageId", token);
  }

  static Future<Map<String, dynamic>?> toggleMessageReaction(
      String token,
      String messageId,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/messages/$messageId/reactions", token, body: body);
  }

  static Future<Map<String, dynamic>?> pinMessage(
      String token,
      String messageId,
      ) async {
    return _postJson("/v1/messages/$messageId/pin", token);
  }

  static Future<Map<String, dynamic>?> unpinMessage(
      String token,
      String messageId,
      ) async {
    return _deleteJson("/v1/messages/$messageId/pin", token);
  }

  static Future<Map<String, dynamic>?> createVoiceRoom(
      String token,
      String channelId,
      ) async {
    return _postJson("/v1/channels/$channelId/voice", token);
  }

  static Future<Map<String, dynamic>?> leaveAllVoiceSessions(
      String token,
      ) async {
    return _postJson("/v1/voice/leave-all", token);
  }

  static Future<List<dynamic>?> getVoiceActivity(String token) async {
    return _getListJson("/v1/voice/activity", token);
  }

  static Future<Map<String, dynamic>?> joinVoiceRoom(
      String token,
      String roomId,
      ) async {
    return _postJson("/v1/voice/$roomId/join", token);
  }

  static Future<Map<String, dynamic>?> leaveVoiceRoom(
      String token,
      String roomId,
      ) async {
    return _postJson("/v1/voice/$roomId/leave", token);
  }

  static Future<Map<String, dynamic>?> deleteVoiceRoom(
      String token,
      String roomId,
      ) async {
    return _deleteJson("/v1/voice/$roomId", token);
  }

  static Future<List<dynamic>?> getVoiceParticipants(
      String token,
      String roomId,
      ) async {
    return _getListJson("/v1/voice/$roomId/participants", token);
  }

  static Future<Map<String, dynamic>?> muteVoiceParticipant(
      String token,
      String roomId,
      String targetId,
      ) async {
    return _postJson("/v1/voice/$roomId/mute/$targetId", token);
  }

  static Future<Map<String, dynamic>?> reportVoiceDiagnostics(
      String token,
      String roomId,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/voice/$roomId/diagnostics", token, body: body);
  }

  static Future<Map<String, dynamic>?> startDmVoiceCall(
      String token,
      String targetUserId,
      ) async {
    return _postJson("/v1/voice/dm/$targetUserId", token);
  }
  // ===============================
  // TIME / ATTENDANCE / SESSION
  // ===============================
  static Future<Map<String, dynamic>?> checkIn(
      String token, {
        String timezone = "Africa/Cairo",
        double? lat,
        double? lng,
        int? accuracyM,
        String? deviceInfo,
        bool force = false,
        String? overrideReason,
      }) async {
    return _postJson(
      "/v1/time/checkin",
      token,
      body: _body(fields: {
        "timezone": timezone,
        "lat": lat,
        "lng": lng,
        "accuracyM": accuracyM,
        "deviceInfo": deviceInfo,
        "force": force,
        "overrideReason": overrideReason,
      }),
    );
  }

  static Future<Map<String, dynamic>?> checkOut(
      String token, {
        String timezone = "Africa/Cairo",
        double? lat,
        double? lng,
        int? accuracyM,
        String? deviceInfo,
        bool force = false,
        String? overrideReason,
      }) async {
    return _postJson(
      "/v1/time/checkout",
      token,
      body: _body(fields: {
        "timezone": timezone,
        "lat": lat,
        "lng": lng,
        "accuracyM": accuracyM,
        "deviceInfo": deviceInfo,
        "force": force,
        "overrideReason": overrideReason,
      }),
    );
  }

  static Future<Map<String, dynamic>?> getAttendanceMe(String token) async {
    return _getJson("/v1/time/attendance/me", token);
  }

  static Future<Map<String, dynamic>?> getCheckinRequirementsMe(
      String token,
      ) async {
    return _getJson("/v1/time/checkin-requirements/me", token);
  }

  static Future<Map<String, dynamic>?> getCheckinRequirements(
      String token,
      ) async {
    return getCheckinRequirementsMe(token);
  }

  static Future<List<dynamic>?> getActiveCheckins(String token) async {
    try {
      final response = await http.get(
        _uri("/v1/time/active-checkins"),
        headers: authHeader(token),
      );

      print("ACTIVE CHECKINS STATUS: ${response.statusCode}");
      print("ACTIVE CHECKINS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }

      return null;
    } catch (e) {
      print("ACTIVE CHECKINS ERROR: $e");
      return null;
    }
  }

  static Future<List<dynamic>?> getActiveCheckinsList(String token) async {
    return getActiveCheckins(token);
  }

  static Future<Map<String, dynamic>?> startBreak(
      String token, {
        String breakType = "short_break",
        String? notes,
      }) async {
    return _postJson("/v1/time/break/start", token, body: _body(fields: {
      "breakType": breakType,
      "notes": notes,
    }));
  }

  static Future<Map<String, dynamic>?> endBreak(String token) async {
    return _postJson("/v1/time/break/end", token);
  }

  static Future<Map<String, dynamic>?> validateSession(String token) async {
    return _getJson("/v1/time/session/validate", token);
  }

  static Future<Map<String, dynamic>?> correctSession(
      String token,
      Map<String, dynamic> body,
      ) async {
    return _postJson("/v1/time/session/correct", token, body: body);
  }

  static Future<Map<String, dynamic>?> getTodaySummary(String token) async {
    return _getJson("/v1/time/summary/today", token);
  }

  static Future<Map<String, dynamic>?> getBreaks(
      String token, {
        Map<String, String>? queryParameters,
      }) async {
    return _getJson("/v1/time/breaks", token, queryParameters: queryParameters);
  }

  static Future<Map<String, dynamic>?> getTimeline(
      String token, {
        Map<String, String>? queryParameters,
      }) async {
    return _getJson("/v1/time/timeline", token, queryParameters: queryParameters);
  }

  static Future<List<dynamic>?> getSessions(
      String token, {
        Map<String, String>? queryParameters,
      }) async {
    try {
      final response = await http.get(
        _uri("/v1/time/sessions", queryParameters: queryParameters),
        headers: authHeader(token),
      );

      print("SESSIONS STATUS: ${response.statusCode}");
      print("SESSIONS BODY: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final items = data["data"];
        if (items is List) return items;
      }

      return null;
    } catch (e) {
      print("SESSIONS ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> updateMe(
      String token, {
        String? email,
        String? firstName,
        String? lastName,
        String? department,
        String? jobTitle,
        String? phone,
        String? timezone,
        String? avatarUrl,
      }) async {
    try {
      final body = <String, dynamic>{
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "department": department,
        "jobTitle": jobTitle,
        "phone": phone,
        "timezone": timezone,
        "avatarUrl": avatarUrl,
      }..removeWhere((key, value) => value == null || value.toString().trim().isEmpty);

      final response = await http.patch(
        Uri.parse("$baseUrl/v1/auth/me"),
        headers: authHeader(token),
        body: jsonEncode(body),
      );

      print("PATCH /v1/auth/me STATUS: ${response.statusCode}");
      print("PATCH /v1/auth/me BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print("UPDATE ME ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> uploadMyAvatar(
      String token,
      String filePath,
      ) async {
    try {
      final request = http.MultipartRequest(
        "POST",
        Uri.parse("$baseUrl/v1/auth/me/avatar"),
      );

      request.headers["Authorization"] = "Bearer $token";
      request.files.add(await http.MultipartFile.fromPath("avatar", filePath));

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);

      print("POST /v1/auth/me/avatar STATUS: ${response.statusCode}");
      print("POST /v1/auth/me/avatar BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print("UPLOAD MY AVATAR ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> deleteMyAvatar(String token) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/v1/auth/me/avatar"),
        headers: authHeader(token),
      );

      print("DELETE /v1/auth/me/avatar STATUS: ${response.statusCode}");
      print("DELETE /v1/auth/me/avatar BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print("DELETE MY AVATAR ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> changePassword(
      String token, {
        required String currentPassword,
        required String newPassword,
      }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/v1/auth/change-password"),
        headers: authHeader(token),
        body: jsonEncode({
          "currentPassword": currentPassword,
          "newPassword": newPassword,
        }),
      );

      print("POST /v1/auth/change-password STATUS: ${response.statusCode}");
      print("POST /v1/auth/change-password BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print("CHANGE PASSWORD ERROR: $e");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> getMyOrganization(String token) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/v1/organizations/me"),
        headers: authHeader(token),
      );

      print("GET /v1/organizations/me STATUS: ${response.statusCode}");
      print("GET /v1/organizations/me BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print("GET MY ORGANIZATION ERROR: $e");
      return null;
    }
  }
  // ===============================
  // TASK TIMERS
  // ===============================
  static Future<Map<String, dynamic>?> startTaskTimerByPath(
      String token,
      String taskId,
      ) async {
    return _postJson("/v1/time/task/$taskId/start", token);
  }

  static Future<Map<String, dynamic>?> startTaskTimerByBody(
      String token,
      String taskId,
      ) async {
    return _postJson("/v1/time/task-timer/start", token, body: {
      "taskId": taskId,
    });
  }

  static Future<Map<String, dynamic>?> pauseTaskTimerByPath(
      String token,
      String taskId,
      ) async {
    return _postJson("/v1/time/task/$taskId/pause", token);
  }

  static Future<Map<String, dynamic>?> pauseTaskTimerByBody(
      String token,
      String taskId,
      ) async {
    return _postJson("/v1/time/task-timer/pause", token, body: {
      "taskId": taskId,
    });
  }

  static Future<Map<String, dynamic>?> resumeTaskTimerByPath(
      String token,
      String taskId,
      ) async {
    return _postJson("/v1/time/task/$taskId/resume", token);
  }

  static Future<Map<String, dynamic>?> resumeTaskTimerByBody(
      String token,
      String taskId,
      ) async {
    return _postJson("/v1/time/task-timer/resume", token, body: {
      "taskId": taskId,
    });
  }

  static Future<Map<String, dynamic>?> stopTaskTimerByPath(
      String token,
      String taskId, {
        String? notes,
      }) async {
    return _postJson("/v1/time/task/$taskId/stop", token, body: {
      "notes": notes,
    });
  }

  static Future<Map<String, dynamic>?> stopTaskTimerByBody(
      String token,
      String taskId, {
        String? notes,
      }) async {
    return _postJson("/v1/time/task-timer/stop", token, body: {
      "taskId": taskId,
      "notes": notes,
    });
  }

  // ===============================
  // ACTIVITY
  // ===============================
  static Future<Map<String, dynamic>?> getTodayActivity(
      String token, {
        String timezone = "Africa/Cairo",
      }) async {
    return _getJson(
      "/v1/activity/me/today",
      token,
      queryParameters: {"timezone": timezone},
    );
  }

  static Future<Map<String, dynamic>?> getMyTodayActivity(
      String token, {
        String timezone = "Africa/Cairo",
      }) async {
    return getTodayActivity(token, timezone: timezone);
  }

  static Future<Map<String, dynamic>?> getActivityMeApps(
      String token, {
        String timezone = "Africa/Cairo",
        String? startDate,
        String? endDate,
      }) async {
    return _getJson(
      "/v1/activity/me/apps",
      token,
      queryParameters: _cleanQuery({
        "timezone": timezone,
        "startDate": startDate,
        "endDate": endDate,
      }),
    );
  }

  // ===============================
  // DASHBOARD
  // ===============================
  static Future<Map<String, dynamic>?> getDashboard(String token) async {
    return _getJson("/v1/dashboard/employee", token);
  }

  // ===============================
  // MEETINGS
  // ===============================
  static Future<List<dynamic>?> getMeetings(String token) async {
    return _getListJson("/v1/meetings", token);
  }

  static Future<Map<String, dynamic>?> getMeetingById(String token, String id) async {
    return _getJson("/v1/meetings/$id", token);
  }

  static Future<Map<String, dynamic>?> createMeeting(String token, Map<String, dynamic> body) async {
    return _postJson("/v1/meetings", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateMeeting(String token, String id, Map<String, dynamic> body) async {
    return _patchJson("/v1/meetings/$id", token, body: body);
  }

  static Future<Map<String, dynamic>?> deleteMeeting(String token, String id) async {
    return _deleteJson("/v1/meetings/$id", token);
  }

  static Future<Map<String, dynamic>?> joinMeeting(String token, String id, {String? passcode}) async {
    final body = passcode != null ? {"passcode": passcode} : null;
    return _postJson("/v1/meetings/$id/join", token, body: body);
  }

  static Future<Map<String, dynamic>?> leaveMeeting(String token, String id) async {
    return _postJson("/v1/meetings/$id/leave", token);
  }

  static Future<Map<String, dynamic>?> endMeeting(String token, String id) async {
    return _postJson("/v1/meetings/$id/end", token);
  }

  // ===============================
  // NOTION PAGES
  // ===============================
  static Future<List<dynamic>?> getNotionPages(String token) async {
    return _getListJson("/v1/notion/pages", token);
  }

  static Future<Map<String, dynamic>?> getNotionPageById(String token, String id) async {
    return _getJson("/v1/notion/pages/$id", token);
  }

  static Future<Map<String, dynamic>?> createNotionPage(String token, Map<String, dynamic> body) async {
    return _postJson("/v1/notion/pages", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateNotionPage(String token, String id, Map<String, dynamic> body) async {
    return _patchJson("/v1/notion/pages/$id", token, body: body);
  }

  static Future<Map<String, dynamic>?> deleteNotionPage(String token, String id) async {
    return _deleteJson("/v1/notion/pages/$id", token);
  }

  static Future<Map<String, dynamic>?> saveNotionBlocks(String token, String id, List<dynamic> blocks) async {
    return _putJson("/v1/notion/pages/$id/blocks", token, body: {"blocks": blocks});
  }

  static Future<List<dynamic>?> getNotionComments(String token, String id) async {
    return _getListJson("/v1/notion/pages/$id/comments", token);
  }

  static Future<Map<String, dynamic>?> addNotionComment(String token, String id, Map<String, dynamic> body) async {
    return _postJson("/v1/notion/pages/$id/comments", token, body: body);
  }

  // ===============================
  // TEAMS
  // ===============================
  static Future<List<dynamic>?> getTeams(String token) async {
    return _getListJson("/v1/teams", token);
  }

  static Future<Map<String, dynamic>?> createTeam(String token, Map<String, dynamic> body) async {
    return _postJson("/v1/teams", token, body: body);
  }

  static Future<Map<String, dynamic>?> updateTeam(String token, String id, Map<String, dynamic> body) async {
    return _patchJson("/v1/teams/$id", token, body: body);
  }

  static Future<Map<String, dynamic>?> deleteTeam(String token, String id) async {
    return _deleteJson("/v1/teams/$id", token);
  }

  // ===============================
  // USERS
  // ===============================
  static Future<List<dynamic>?> getUsers(String token) async {
    return _getListJson("/v1/users", token);
  }

  static Future<Map<String, dynamic>?> getUserById(String token, String id) async {
    return _getJson("/v1/users/$id", token);
  }

  // ===============================
  // REPORTS / MANAGER DASHBOARD
  // ===============================
  static Future<Map<String, dynamic>?> getManagerDashboard(String token) async {
    return _getJson("/v1/reports/manager-dashboard", token);
  }

  // ===============================
  // APP CLASSIFICATIONS
  // ===============================
  static Future<Map<String, dynamic>?> getAppClassifications(String token) async {
    return _getJson("/v1/app-classifications", token);
  }

  static Future<Map<String, dynamic>?> createAppClassification(
      String token, Map<String, dynamic> body) async {
    return _postJson("/v1/app-classifications", token, body: body);
  }

  static Future<Map<String, dynamic>?> bulkCreateAppClassifications(
      String token, List<Map<String, dynamic>> rules) async {
    return _postJson("/v1/app-classifications/bulk", token, body: {"rules": rules});
  }

  static Future<Map<String, dynamic>?> updateAppClassification(
      String token, String id, Map<String, dynamic> body) async {
    return _putJson("/v1/app-classifications/$id", token, body: body);
  }

  static Future<Map<String, dynamic>?> deleteAppClassification(
      String token, String id) async {
    return _deleteJson("/v1/app-classifications/$id", token);
  }

  // ===============================
  // MANAGER & ADDITIONAL ACTIVITY
  // ===============================
  static Future<Map<String, dynamic>?> getManagerActivity(
      String token, {
        int? page,
        int? limit,
      }) async {
    return _getJson(
      "/v1/activity",
      token,
      queryParameters: _cleanQuery({
        "page": page,
        "limit": limit,
      }),
    );
  }

  static Future<Map<String, dynamic>?> getUserTodayActivity(
      String token,
      String userId, {
        String timezone = "Africa/Cairo",
      }) async {
    return _getJson(
      "/v1/activity/$userId/today",
      token,
      queryParameters: {"timezone": timezone},
    );
  }

  static Future<Map<String, dynamic>?> getUserAppsActivity(
      String token,
      String userId, {
        String timezone = "Africa/Cairo",
        String? startDate,
        String? endDate,
      }) async {
    return _getJson(
      "/v1/activity/$userId/apps",
      token,
      queryParameters: _cleanQuery({
        "timezone": timezone,
        "startDate": startDate,
        "endDate": endDate,
      }),
    );
  }

  // ===============================
  // SCREENSHOTS
  // ===============================
  static Future<Map<String, dynamic>?> uploadScreenshot(
      String token, {
        required List<int> fileBytes,
        required String filename,
        required String capturedAt,
        required String windowTitle,
        required String checksum,
      }) async {
    try {
      final uri = Uri.parse("$baseUrl/v1/screenshots/upload");
      final request = http.MultipartRequest("POST", uri)
        ..headers.addAll({
          "Authorization": "Bearer $token",
          "accept": "application/json",
        })
        ..fields["capturedAt"] = capturedAt
        ..fields["windowTitle"] = windowTitle
        ..fields["checksum"] = checksum
        ..files.add(
          http.MultipartFile.fromBytes(
            "screenshot",
            fileBytes,
            filename: filename,
          ),
        );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print("POST /v1/screenshots/upload STATUS: ${response.statusCode}");
      print("POST /v1/screenshots/upload BODY: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
    } catch (e) {
      print("POST /v1/screenshots/upload ERROR: $e");
    }
    return null;
  }

  static Future<Map<String, dynamic>?> listScreenshots(
      String token, {
        int? page,
        int? limit,
      }) async {
    return _getJson(
      "/v1/screenshots",
      token,
      queryParameters: _cleanQuery({
        "page": page,
        "limit": limit,
      }),
    );
  }

  static Future<Map<String, dynamic>?> serveScreenshotUrl(
      String token,
      String path,
    ) async {
    return _getJson(
      "/v1/screenshots/serve",
      token,
      queryParameters: {"path": path},
    );
  }

  static Future<Map<String, dynamic>?> reconcileScreenshots(String token) async {
    return _postJson("/v1/screenshots/reconcile-minio", token);
  }

  static Future<Map<String, dynamic>?> getScreenshotThumbnail(
      String token,
      String id,
    ) async {
    return _getJson("/v1/screenshots/$id/thumbnail", token);
  }

  static Future<Map<String, dynamic>?> getScreenshotMetadata(
      String token,
      String id,
    ) async {
    return _getJson("/v1/screenshots/$id", token);
  }

  static Future<Map<String, dynamic>?> deleteScreenshot(
      String token,
      String id,
    ) async {
    return _deleteJson("/v1/screenshots/$id", token);
  }
}