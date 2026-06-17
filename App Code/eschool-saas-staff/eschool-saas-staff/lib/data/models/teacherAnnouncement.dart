import 'package:eschool_saas_staff/data/models/studyMaterial.dart';
import 'package:eschool_saas_staff/utils/utils.dart';

class TeacherAnnouncementClass {
  TeacherAnnouncementClass({
    required this.id,
    required this.announcementId,
    required this.classSectionId,
    required this.classSubjectId,
  });

  late final int id;
  late final int announcementId;
  late final int classSectionId;
  late final int? classSubjectId;

  TeacherAnnouncementClass.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    announcementId = json['announcement_id'] ?? 0;
    classSectionId = json['class_section_id'] ?? 0;
    classSubjectId = json['class_subject_id'];
  }
}

class TeacherAnnouncement {
  TeacherAnnouncement({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.announcementClass,
  });
  late final int id;
  late final DateTime createdAt;
  late final String title;
  late final String description;
  late final List<StudyMaterial> files;
  late final List<TeacherAnnouncementClass> announcementClass;

  TeacherAnnouncement.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    title = json['title'] ?? "";
    createdAt = json['created_at'] == null
        ? DateTime.now()
        : Utils.parseDateSafely(json['created_at']) ?? DateTime.now();
    description = json['description'] ?? "";
    files = ((json['file'] ?? []) as List)
        .map((file) => StudyMaterial.fromJson(Map.from(file)))
        .toList();
    announcementClass = ((json['announcement_class'] ?? []) as List)
        .map((ac) => TeacherAnnouncementClass.fromJson(Map.from(ac)))
        .toList();
  }
}