import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:testinmodul/core/constants/app_constants.dart';
import 'package:testinmodul/core/widgets/common_widgets.dart';
import 'package:testinmodul/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:testinmodul/features/dashboard/presentation/widgets/dashboard_widget.dart';
import 'package:testinmodul/features/dosen/presentation/pages/dosen_page.dart';
import 'package:testinmodul/features/mahasiswa/presentation/pages/mahasiswa_page.dart';
import 'package:testinmodul/features/mahasiswa_aktif/presentation/pages/mahasiswa_aktif_page.dart';
import 'package:testinmodul/features/profile/presentation/pages/profile_page.dart';


class DashboardPage extends ConsumerWidget {
  const DashboardPage({Key? key}) : super(key: key);

  // get icon
  IconData _getIconForStat(String title) {
    switch (title) {
      case 'Total Mahasiswa':
        return Icons.school_rounded;
      case 'Mahasiswa Aktif':
        return Icons.person_outline_rounded;
      case 'Profile':
        return Icons.workspace_premium_rounded;
      case 'Dosen':
        return Icons.people_outline_rounded;
      default:
        return Icons.analytics_outlined;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final dashboardState = ref.watch(dashboardNotifierProvider);
    final selectedIndex = ref.watch(selectedStatIndexProvider);

    return Scaffold(
      body: dashboardState.when(

        loading: () => const LoadingWidget(),

        error: (error, stack) => CustomErrorWidget(
          message: 'Gagal memuat data: ${error.toString()}',
          onRetry: () {
            ref.read(dashboardNotifierProvider.notifier).refresh();
          },
        ),

        data: (dashboardData) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.read(dashboardNotifierProvider.notifier).refresh();
            },

            child: CustomScrollView(
              slivers: [

                /// HEADER DASHBOARD
                SliverToBoxAdapter(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Theme.of(context).primaryColor,
                          Theme.of(context).primaryColor.withBlue(220),
                        ],
                      ),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(context)
                              .primaryColor
                              .withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// HEADER TEXT
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Selamat Datang 👋',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      dashboardData.userName,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: -0.5,
                                      ),
                                    ),
                                  ],
                                ),

                                /// ICON PROFILE
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius:
                                    BorderRadius.circular(16),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.person_outline,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {},
                                  ),
                                )
                              ],
                            ),

                            const SizedBox(height: 20),

                            /// LAST UPDATE
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius:
                                BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_rounded,
                                    size: 16,
                                    color:
                                    Colors.white.withOpacity(0.9),
                                  ),

                                  const SizedBox(width: 8),

                                  Text(
                                    'Update: ${dashboardData.lastUpdate}',
                                    style: TextStyle(
                                      color: Colors.white
                                          .withOpacity(0.9),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                /// STAT CARD GRID
                SliverPadding(
                  padding: const EdgeInsets.all(24),

                  sliver: SliverGrid(
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                    ),

                    delegate: SliverChildBuilderDelegate(
                          (context, index) {

                        final stat = dashboardData.stats[index];

                        return ModernStatCard(
                          stats: stat,
                          icon: _getIconForStat(stat.title),
                          gradientColors: AppConstants.dashboardGradients[
                          index %
                              AppConstants.dashboardGradients
                                  .length],
                          isSelected: selectedIndex == index,

                          onTap: () {

                            ref
                                .read(selectedStatIndexProvider.notifier)
                                .state = index;

                            final statTitle = stat.title;

                            Widget? targetPage;

                            switch (statTitle) {
                              case 'Total Mahasiswa':
                                targetPage = MahasiswaPage();
                                break;

                              case 'Mahasiswa Aktif':
                                targetPage = MahasiswaAktifPage();
                                break;

                              case 'Dosen':
                                targetPage = DosenPage();
                                break;

                              case 'Profile':
                                targetPage = ProfilePage();
                                break;
                            }

                            if (targetPage != null) {
                              Navigator.push(
                                context,
                                _createRoute(targetPage),
                              );
                            }
                          },
                        );
                      },
                      childCount: dashboardData.stats.length,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  /// custom slide transition waktu pindah page
  Route _createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,

      transitionsBuilder:
          (context, animation, secondaryAnimation, child) {

        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;

        const curve = Curves.easeInOutCubic;

        var tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: curve));

        var offsetAnimation = animation.drive(tween);

        return SlideTransition(
          position: offsetAnimation,
          child: child,
        );
      },

      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  /// convert tanggal update
  String _formatDate(DateTime date) {

    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}, ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}