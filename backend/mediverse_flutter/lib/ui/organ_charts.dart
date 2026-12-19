import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import 'state.dart';
import 'theme.dart';

const _primary = {'liver': 'alt_level', 'heart': 'lvef'};
const _names = {'body': 'Body', 'heart': 'Heart', 'liver': 'Liver'};

/// Body · Heart · Liver cards with the reported values over time (no score).
class OrganCards extends ConsumerWidget {
  const OrganCards({super.key, required this.patientId});
  final int patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trends = ref.watch(trendsProvider(patientId));
    return trends.when(
      loading: () => const Center(child: LinearProgressIndicator()),
      error: (e, _) => Center(child: Text(errorText(e))),
      data: (list) {
        OrganTrend? t(String o) => list.where((x) => x.organ == o).firstOrNull;
        const organs = ['body', 'heart', 'liver'];
        return LayoutBuilder(
          builder: (context, c) {
            // Phones: cards keep a readable width and scroll sideways.
            if (c.maxWidth < 720) {
              return ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: organs.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) => SizedBox(
                  width: 260,
                  child: _OrganCard(organ: organs[i], trend: t(organs[i])),
                ),
              );
            }
            return Row(
              children: [
                for (final organ in organs) ...[
                  Expanded(
                    child: _OrganCard(organ: organ, trend: t(organ)),
                  ),
                  if (organ != 'liver') const SizedBox(width: 12),
                ],
              ],
            );
          },
        );
      },
    );
  }
}

class _OrganCard extends ConsumerWidget {
  const _OrganCard({required this.organ, required this.trend});
  final String organ;
  final OrganTrend? trend;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = organColor(organ);
    final selected = ref.watch(modeProvider) == organ;
    // Primary measurement (ALT, LVEF) if reported, else whatever was reported first.
    final series =
        trend?.series.where((s) => s.code == _primary[organ]).firstOrNull ??
        trend?.series.firstOrNull;
    final last = series?.points.lastOrNull;
    final descriptor = trend?.descriptors.lastOrNull;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(MV.radius),
        side: BorderSide(
          color: selected ? color.withValues(alpha: 0.7) : MV.line,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          ref.read(focusProvider.notifier).set(null);
          ref.read(modeProvider.notifier).set(organ);
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(organIcon(organ), size: 18, color: color),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      _names[organ]!,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Pill('${trend?.reportCount ?? 0} reports'),
                  const Spacer(),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    tooltip: 'All measurements',
                    icon: const Icon(
                      Icons.open_in_full,
                      size: 16,
                      color: MV.muted,
                    ),
                    onPressed: trend == null
                        ? null
                        : () => showOrganChartSheet(context, trend!),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              if (series != null && last != null)
                Text.rich(
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  TextSpan(
                    children: [
                      TextSpan(
                        text: series.label,
                        style: const TextStyle(color: MV.muted, fontSize: 12),
                      ),
                      TextSpan(
                        text:
                            '  ${fmtNum(last.value)}${series.unit == '%' ? '%' : ' ${series.unit}'}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextSpan(
                        text: '  ${fmtShort(last.date)}',
                        style: const TextStyle(color: MV.muted, fontSize: 11),
                      ),
                    ],
                  ),
                )
              else
                Text(
                  descriptor?.label ??
                      (organ == 'body'
                          ? 'No body-wide findings reported'
                          : 'No measurements yet'),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              const SizedBox(height: 6),
              Expanded(
                child: series != null && series.points.length > 1
                    ? Sparkline(series: series, color: color)
                    : _DescriptorStrip(trend: trend, color: color),
              ),
              if (series != null && descriptor != null)
                Text(
                  'Latest description: ${descriptor.label}',
                  style: const TextStyle(color: MV.muted, fontSize: 11),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DescriptorStrip extends StatelessWidget {
  const _DescriptorStrip({required this.trend, required this.color});
  final OrganTrend? trend;
  final Color color;
  @override
  Widget build(BuildContext context) {
    final d = trend?.descriptors ?? const <DescriptorPoint>[];
    if (d.isEmpty) return const SizedBox.shrink();
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        for (final p in d.reversed.take(4))
          Padding(
            padding: const EdgeInsets.only(right: 6, top: 4),
            child: Align(
              alignment: Alignment.topLeft,
              child: Pill('${fmtShort(p.date)} · ${p.label}', color: color),
            ),
          ),
      ],
    );
  }
}

double _x(DateTime d) => d.millisecondsSinceEpoch / 86400000.0;

LineChartData _chartData(TrendSeries s, Color color, {bool full = false}) {
  final spots = [for (final p in s.points) FlSpot(_x(p.date), p.value)];
  final ys = spots.map((p) => p.y).toList();
  var minY = ys.reduce((a, b) => a < b ? a : b),
      maxY = ys.reduce((a, b) => a > b ? a : b);
  if (s.refLow != null && full) minY = minY < s.refLow! ? minY : s.refLow!;
  if (s.refHigh != null && full) maxY = maxY > s.refHigh! ? maxY : s.refHigh!;
  final pad = (maxY - minY).abs() < 1e-6 ? 1.0 : (maxY - minY) * 0.18;
  // Reported values here are never negative; don't pad the axis below zero.
  final low = minY >= 0 && minY - pad < 0 ? 0.0 : minY - pad;
  return LineChartData(
    minY: low,
    maxY: maxY + pad,
    gridData: FlGridData(
      show: full,
      drawVerticalLine: false,
      getDrawingHorizontalLine: (_) =>
          const FlLine(color: MV.line, strokeWidth: 1),
    ),
    borderData: FlBorderData(show: false),
    titlesData: FlTitlesData(
      show: full,
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: full,
          reservedSize: 38,
          // Auto min/max labels collide with the nearest interval label.
          getTitlesWidget: (v, meta) => v == meta.min || v == meta.max
              ? const SizedBox.shrink()
              : Text(
                  fmtNum(v),
                  style: const TextStyle(fontSize: 10, color: MV.muted),
                ),
        ),
      ),
    ),
    rangeAnnotations: RangeAnnotations(
      horizontalRangeAnnotations: [
        if (s.refLow != null && s.refHigh != null)
          HorizontalRangeAnnotation(
            y1: s.refLow!,
            y2: s.refHigh!,
            color: MV.current.withValues(alpha: 0.07),
          ),
      ],
    ),
    lineTouchData: LineTouchData(
      enabled: full,
      touchTooltipData: LineTouchTooltipData(
        getTooltipColor: (_) => MV.surface2,
        getTooltipItems: (spots) => [
          for (final sp in spots)
            LineTooltipItem(
              '${fmtNum(sp.y)} ${s.unit}\n${fmtDate(DateTime.fromMillisecondsSinceEpoch((sp.x * 86400000).round(), isUtc: true))}',
              const TextStyle(color: MV.text, fontSize: 11),
            ),
        ],
      ),
    ),
    lineBarsData: [
      LineChartBarData(
        spots: spots,
        isCurved: true,
        preventCurveOverShooting: true,
        color: color,
        barWidth: 2.4,
        dotData: FlDotData(
          show: true,
          getDotPainter: (spot, _, _, i) => FlDotCirclePainter(
            radius: i == spots.length - 1 ? 3.6 : 2.2,
            color: i == spots.length - 1 ? MV.current : color,
            strokeWidth: 0,
          ),
        ),
        belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              color.withValues(alpha: 0.28),
              color.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    ],
  );
}

class Sparkline extends StatelessWidget {
  const Sparkline({super.key, required this.series, required this.color});
  final TrendSeries series;
  final Color color;
  @override
  Widget build(BuildContext context) => LineChart(_chartData(series, color));
}

void showOrganChartSheet(BuildContext context, OrganTrend trend) {
  final color = organColor(trend.organ);
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => FractionallySizedBox(
      heightFactor: 0.86,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
        children: [
          Row(
            children: [
              Icon(organIcon(trend.organ), color: color),
              const SizedBox(width: 8),
              Text(
                '${_names[trend.organ]} — reported values over time',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Values are shown exactly as reported. The shaded band is the reference range printed on the reports. '
            'This is not a health score and does not say whether anything is better or worse.',
            style: TextStyle(color: MV.muted, height: 1.4),
          ),
          const SizedBox(height: 16),
          for (final s in trend.series)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            s.label,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(width: 8),
                          Pill(s.unit),
                          if (s.refLow != null && s.refHigh != null) ...[
                            const SizedBox(width: 6),
                            Pill(
                              'ref ${fmtNum(s.refLow!)}–${fmtNum(s.refHigh!)}',
                              color: MV.current,
                            ),
                          ],
                          const Spacer(),
                          Text(
                            '${s.points.length} values',
                            style: const TextStyle(
                              color: MV.muted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 170,
                        child: LineChart(_chartData(s, color, full: true)),
                      ),
                      Text(
                        '${fmtDate(s.points.first.date)} → ${fmtDate(s.points.last.date)}',
                        style: const TextStyle(color: MV.muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (trend.descriptors.isNotEmpty) ...[
            Text(
              'Reported descriptions',
              style: Theme.of(ctx).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            const Text(
              'Different descriptions over time do not by themselves establish clinical progression.',
              style: TextStyle(color: MV.muted, fontSize: 12),
            ),
            const SizedBox(height: 8),
            for (final d in trend.descriptors.reversed)
              ListTile(
                dense: true,
                leading: Icon(Icons.circle, size: 10, color: color),
                title: Text(d.label),
                trailing: Text(
                  fmtDate(d.date),
                  style: const TextStyle(color: MV.muted),
                ),
              ),
          ],
          if (trend.series.isEmpty && trend.descriptors.isEmpty)
            const Text('No reported values for this organ yet.'),
        ],
      ),
    ),
  );
}
