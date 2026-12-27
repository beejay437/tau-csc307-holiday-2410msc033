import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/course.dart';
import '../models/degree_band.dart';
import '../services/cgpa_calculator.dart';
import '../theme/app_theme.dart';
import '../widgets/section_block.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _unitsController = TextEditingController();
  final List<Course> _courses = [];
  String _grade = 'A';

  // Keeps your courses when you switch to the converter tab and back.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _nameController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  void _addCourse() {
    // Runs both validators. If either fails, the error shows under the field.
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _courses.add(
        Course(
          name: _nameController.text.trim().toUpperCase(),
          units: int.parse(_unitsController.text.trim()),
          grade: _grade,
        ),
      );
    });

    _nameController.clear();
    _unitsController.clear();
    _formKey.currentState?.reset();
    FocusScope.of(context).unfocus();
  }

  void _removeCourse(int index) {
    setState(() => _courses.removeAt(index));
  }

  void _clearAll() {
    setState(() => _courses.clear());
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final p = AppPalette.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 48),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SummaryBand(
                cgpa: calculateCgpa(_courses),
                units: totalUnits(_courses),
                points: totalQualityPoints(_courses),
                courseCount: _courses.length,
              ),
              const SizedBox(height: 36),
              SectionBlock(title: 'Add a course', child: _buildForm(p)),
              const SizedBox(height: 36),
              SectionBlock(
                title: _courses.isEmpty
                    ? 'Courses'
                    : 'Courses (${_courses.length})',
                trailing: _courses.isEmpty
                    ? null
                    : TextButton(
                        onPressed: _clearAll,
                        style: TextButton.styleFrom(foregroundColor: p.ink),
                        child: const Text(
                          'Clear all',
                          style: TextStyle(
                            fontFamily: AppText.mono,
                            fontSize: 13,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                child: _courses.isEmpty
                    ? Text(
                        'No courses yet. Add one above.',
                        style: TextStyle(color: p.muted, fontSize: 16),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < _courses.length; i++)
                            _CourseRow(
                              course: _courses[i],
                              onRemove: () => _removeCourse(i),
                            ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm(AppPalette p) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _nameController,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.characters,
            decoration: AppTheme.fieldDecoration(
              context,
              label: 'Course code',
              hint: 'e.g. MTH 301',
            ),
            validator: validateCourseName,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _unitsController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [LengthLimitingTextInputFormatter(2)],
                  decoration: AppTheme.fieldDecoration(
                    context,
                    label: 'Credit units',
                    hint: '0 to 10',
                  ),
                  validator: validateCreditUnits,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: InputDecorator(
                  decoration: AppTheme.fieldDecoration(context, label: 'Grade'),
                  isEmpty: false,
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _grade,
                      isDense: true,
                      isExpanded: true,
                      dropdownColor: p.surface,
                      style: TextStyle(
                        fontFamily: AppText.mono,
                        fontSize: 16,
                        color: p.ink,
                      ),
                      items: [
                        for (final grade in gradeLetters)
                          DropdownMenuItem<String>(
                            value: grade,
                            child: Text('$grade (${gradePoints[grade]})'),
                          ),
                      ],
                      onChanged: (value) {
                        if (value != null) setState(() => _grade = value);
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _addCourse,
            style: FilledButton.styleFrom(
              backgroundColor: p.accent,
              foregroundColor: p.onAccent,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
                side: BorderSide(color: p.ink, width: 1.5),
              ),
              textStyle: const TextStyle(
                fontFamily: AppText.display,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            child: const Text('Add course'),
          ),
        ],
      ),
    );
  }
}

/// The big orange block with the CGPA, total units, total quality points and
/// a ruler that shows which class of degree the CGPA falls in.
class _SummaryBand extends StatelessWidget {
  const _SummaryBand({
    required this.cgpa,
    required this.units,
    required this.points,
    required this.courseCount,
  });

  final double? cgpa;
  final int units;
  final int points;
  final int courseCount;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final value = cgpa;

    // Round first so the number and the class of degree always agree.
    final rounded = value == null ? null : double.parse(value.toStringAsFixed(2));

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: p.accent,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: p.ink, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your CGPA',
                      style: TextStyle(
                        fontFamily: AppText.mono,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: p.onAccent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      rounded == null ? '0.00' : rounded.toStringAsFixed(2),
                      style: TextStyle(
                        fontFamily: AppText.display,
                        fontSize: 76,
                        fontWeight: FontWeight.w700,
                        height: 1.0,
                        color: p.onAccent,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      rounded == null
                          ? (courseCount == 0
                              ? 'Add a course to begin'
                              : 'Add a course with credit units')
                          : degreeClass(rounded),
                      style: TextStyle(
                        fontFamily: AppText.mono,
                        fontSize: 13,
                        color: p.onAccent,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _Stat(label: 'Units', value: '$units', color: p.onAccent),
                  const SizedBox(height: 12),
                  _Stat(label: 'Points', value: '$points', color: p.onAccent),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          _ClassRuler(
            activeIndex: rounded == null ? null : degreeBandIndex(rounded),
          ),
        ],
      ),
    );
  }
}

/// A ruler drawn to scale from 0 to 5, one segment per class of degree. The
/// segment your CGPA falls in is filled in.
class _ClassRuler extends StatelessWidget {
  const _ClassRuler({required this.activeIndex});

  final int? activeIndex;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);

    return Container(
      height: 32,
      decoration: BoxDecoration(
        border: Border.all(color: p.ink, width: 1.5),
        borderRadius: BorderRadius.circular(3),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(1.5),
        child: Row(
          children: [
            for (var i = 0; i < degreeBands.length; i++)
              Expanded(
                // Segment width is proportional to the size of the band.
                flex: ((degreeBands[i].max - degreeBands[i].min) * 100).round(),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == activeIndex ? p.ink : Colors.transparent,
                    border: i == 0
                        ? null
                        : Border(left: BorderSide(color: p.ink, width: 1.5)),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      degreeBands[i].label,
                      style: TextStyle(
                        fontFamily: AppText.mono,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: i == activeIndex ? p.background : p.onAccent,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: TextStyle(fontFamily: AppText.mono, fontSize: 12, color: color),
        ),
        Text(
          value,
          style: TextStyle(
            fontFamily: AppText.display,
            fontSize: 32,
            fontWeight: FontWeight.w700,
            height: 1.0,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _CourseRow extends StatelessWidget {
  const _CourseRow({required this.course, required this.onRemove});

  final Course course;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final unitWord = course.units == 1 ? 'unit' : 'units';
    final detail = course.units == 0
        ? '0 units \u00B7 not counted in CGPA'
        : '${course.units} $unitWord \u00B7 grade point ${course.gradePoint}';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: p.border)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: p.accent,
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              course.grade,
              style: TextStyle(
                fontFamily: AppText.display,
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: p.onAccent,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: p.ink,
                  ),
                ),
                Text(
                  detail,
                  style: TextStyle(
                    fontFamily: AppText.mono,
                    fontSize: 12,
                    color: p.muted,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRemove,
            tooltip: 'Remove ${course.name}',
            icon: Icon(Icons.delete_outline, color: p.ink),
          ),
        ],
      ),
    );
  }
}
