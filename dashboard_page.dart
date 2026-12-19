import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../data/demo_data.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final cross = width > 1500
        ? 4
        : width > 800
        ? 3
        : width > 540
        ? 2
        : 1;
    return SingleChildScrollView(
      padding: EdgeInsets.all(width < 700 ? 16 : 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Good morning, Alex',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.navy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Here is what is happening at LUNA CARE today.',
                      style: TextStyle(color: AppTheme.muted),
                    ),
                  ],
                ),
              ),
              if (width > 600)
                FilledButton.icon(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('New appointment'),
                ),
            ],
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: cross,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: cross == 1 ? 2.5 : 1.75,
            children: const [
              _MetricCard(
                'Total patients',
                '1,284',
                '+8.2%',
                Icons.people_alt_outlined,
                Color(0xFF246BFD),
              ),
              _MetricCard(
                'Total doctors',
                '48',
                '+3.1%',
                Icons.medical_services_outlined,
                Color(0xFF12A594),
              ),
              _MetricCard(
                'Appointments',
                '156',
                '+12.5%',
                Icons.calendar_month_outlined,
                Color(0xFF8B5CF6),
              ),
              _MetricCard(
                'Available beds',
                '42',
                '-2.4%',
                Icons.bed_outlined,
                Color(0xFFE99A36),
              ),
            ],
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (_, c) {
              if (c.maxWidth < 950) {
                return Column(
                  children: [
                    const _RevenueCard(),
                    const SizedBox(height: 18),
                    const _AppointmentsCard(),
                  ],
                );
              }
              return const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: _RevenueCard()),
                  SizedBox(width: 18),
                  Expanded(flex: 4, child: _AppointmentsCard()),
                ],
              );
            },
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (_, c) {
              if (c.maxWidth < 950) {
                return const Column(
                  children: [
                    _DepartmentCard(),
                    SizedBox(height: 18),
                    _ActivityCard(),
                  ],
                );
              }
              return const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: _DepartmentCard()),
                  SizedBox(width: 18),
                  Expanded(flex: 4, child: _ActivityCard()),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title, value, change;
  final IconData icon;
  final Color color;
  const _MetricCard(this.title, this.value, this.change, this.icon, this.color);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .10),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: change.startsWith('+')
                      ? const Color(0xFFEAF8F2)
                      : const Color(0xFFFFF1E5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  change,
                  style: TextStyle(
                    color: change.startsWith('+')
                        ? const Color(0xFF29966F)
                        : const Color(0xFFC96D2A),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                title,
                style: const TextStyle(color: AppTheme.muted, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RevenueCard extends StatelessWidget {
  const _RevenueCard();
  @override
  Widget build(BuildContext context) {
    return _Card(
      title: 'Revenue overview',
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Text('This week  ▾', style: TextStyle(fontSize: 12)),
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Text(
                '\$84,260',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              SizedBox(width: 8),
              Text(
                '+12.8%',
                style: TextStyle(
                  color: AppTheme.green,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: CustomPaint(
              painter: _LineChartPainter(),
              size: Size.infinite,
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mon',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              Text(
                'Tue',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              Text(
                'Wed',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              Text(
                'Thu',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              Text(
                'Fri',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              Text(
                'Sat',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
              Text(
                'Sun',
                style: TextStyle(fontSize: 11, color: AppTheme.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()
      ..color = AppTheme.border
      ..strokeWidth = 1;
    for (var i = 0; i < 5; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final points = [.58, .48, .66, .55, .72, .63, .82, .68, .88, .78, .92, .84];
    final path = Path();
    for (var i = 0; i < points.length; i += 2) {
      final x = i / 10 * size.width;
      final y = size.height * (1 - points[i]);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    final paint = Paint()
      ..color = AppTheme.blue
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AppointmentsCard extends StatelessWidget {
  const _AppointmentsCard();
  @override
  Widget build(BuildContext context) {
    return _Card(
      title: 'Upcoming appointments',
      trailing: TextButton(onPressed: () {}, child: const Text('View all')),
      child: Column(
        children: DemoData.appointments
            .take(4)
            .map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF1FF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        a['time']!.split(' ')[0],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppTheme.blue,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a['patient']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            a['type']!,
                            style: const TextStyle(
                              color: AppTheme.muted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _StatusChip(a['status']!),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _DepartmentCard extends StatelessWidget {
  const _DepartmentCard();
  @override
  Widget build(BuildContext context) {
    const departments = [
      ['Cardiology', '124', '82%', Color(0xFF246BFD)],
      ['Neurology', '86', '68%', Color(0xFF8B5CF6)],
      ['Orthopedics', '72', '74%', Color(0xFF12A594)],
      ['Pediatrics', '98', '61%', Color(0xFFE99A36)],
    ];
    return _Card(
      title: 'Department overview',
      trailing: TextButton(onPressed: () {}, child: const Text('View report')),
      child: Column(
        children: departments
            .map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: (d[3] as Color).withValues(alpha: .10),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        Icons.apartment_rounded,
                        color: d[3] as Color,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d[0] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 5),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value:
                                  double.parse(
                                    (d[2] as String).replaceAll('%', ''),
                                  ) /
                                  100,
                              minHeight: 5,
                              color: d[3] as Color,
                              backgroundColor: const Color(0xFFF0F3F7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      d[1] as String,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'patients',
                      style: TextStyle(color: AppTheme.muted, fontSize: 10),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard();
  @override
  Widget build(BuildContext context) {
    const activities = [
      [
        'New patient admitted',
        'Olivia Martin • Bed 204',
        'assets/images/photo5.jpg',
      ],
      [
        'Lab report completed',
        'Blood panel • PT-1001',
        'assets/images/photo1.jpg',
      ],
      ['Payment received', 'INV-2048 • \$1,240', 'assets/images/photo2.jpg'],
      [
        'Appointment confirmed',
        'Noah Williams • 10:30 AM',
        'assets/images/photo6.jpg',
      ],
    ];
    return _Card(
      title: 'Recent activity',
      trailing: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.more_horiz),
      ),
      child: Column(
        children: activities
            .map(
              (a) => Padding(
                padding: const EdgeInsets.only(bottom: 13),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(9),
                      child: Image.asset(
                        a[2],
                        width: 42,
                        height: 42,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a[0],
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            a[1],
                            style: const TextStyle(
                              color: AppTheme.muted,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final String title;
  final Widget trailing, child;
  const _Card({
    required this.title,
    required this.trailing,
    required this.child,
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppTheme.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
            ),
            trailing,
          ],
        ),
        const SizedBox(height: 16),
        child,
      ],
    ),
  );
}

class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip(this.status);
  @override
  Widget build(BuildContext context) {
    final ok =
        status == 'Confirmed' ||
        status == 'Paid' ||
        status == 'Completed' ||
        status == 'Available' ||
        status == 'On Duty' ||
        status == 'Active';
    final warn =
        status == 'Pending' ||
        status == 'In Progress' ||
        status == 'Observation' ||
        status == 'In Clinic';
    final color = ok
        ? const Color(0xFF29966F)
        : warn
        ? const Color(0xFFC88721)
        : const Color(0xFFC84C4C);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
