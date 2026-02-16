import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/dashboard/dashboard_view.dart';
import '../features/field_operations/field_operations_view.dart';
import '../features/training/training_list_view.dart';
import '../features/profile/profile_menu_view.dart';
import '../features/settings/settings_view.dart';
import '../features/inspection/inspection_form_view.dart';
import '../features/inspection/inspection_preview_view.dart';
import '../features/inspection/inspection_select_view.dart';
import '../features/risk/risk_list_view.dart';
import '../features/risk/risk_matrix_view.dart';
import '../features/reporting/accident_report_view.dart';
import '../features/reporting/near_miss_view.dart';
import '../features/reporting/root_cause_view.dart';
import '../features/permit/permit_view.dart';
import '../features/permit/permit_approval_view.dart';
import '../features/assets/qr_scanner_view.dart';
import '../features/assets/asset_detail_view.dart';
import '../features/assets/ppe_assignment_view.dart';
import '../features/assets/health_records_view.dart';
import '../features/compliance/company_hub_view.dart';
import '../features/compliance/compliance_calendar_view.dart';
import '../features/compliance/document_detail_view.dart';
import '../features/compliance/documents_hub_view.dart';
import '../features/training/exam_view.dart';
import '../features/training/toolbox_view.dart';
import '../features/reporting/sos_view.dart';
import '../features/utilities/fit_to_work_view.dart';
import '../features/utilities/visitor_pass_view.dart';
import '../features/utilities/assembly_point_view.dart';
import '../features/utilities/feedback_wall_view.dart';
import '../features/utilities/emergency_plans_view.dart';
import '../features/ai/ai_chat_view.dart';
import '../features/utilities/shift_handover_view.dart';
import '../features/utilities/noise_meter_view.dart';
import '../features/utilities/notifications_view.dart';
import 'app_shell.dart';

final goRouterProvider = Provider<GoRouter>((_) {
  return GoRouter(
    initialLocation: '/app/dashboard',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(
            navigationShell: navigationShell,
            showTopBar: navigationShell.currentIndex != 0,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/dashboard',
                pageBuilder: (context, state) => _fadePage(
                  const DashboardView(),
                  state,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/field',
                pageBuilder: (context, state) => _fadePage(
                  const FieldOperationsView(),
                  state,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/training',
                pageBuilder: (context, state) => _fadePage(
                  const TrainingListView(),
                  state,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/app/profile',
                pageBuilder: (context, state) => _fadePage(
                  const ProfileMenuView(),
                  state,
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) => _fadePage(const SettingsView(), state),
      ),
      GoRoute(
        path: '/inspection/select',
        pageBuilder: (context, state) => _fadePage(const InspectionSelectView(), state),
      ),
      GoRoute(
        path: '/inspection/form/:category',
        pageBuilder: (context, state) {
          final category = Uri.decodeComponent(
            state.pathParameters['category'] ?? 'General',
          );
          return _fadePage(InspectionFormView(category: category), state);
        },
      ),
      GoRoute(
        path: '/inspection/preview',
        pageBuilder: (context, state) => _fadePage(const InspectionPreviewView(), state),
      ),
      GoRoute(
        path: '/company-hub',
        pageBuilder: (context, state) => _fadePage(const CompanyHubView(), state),
      ),
      GoRoute(
        path: '/documents-hub',
        pageBuilder: (context, state) => _fadePage(const DocumentsHubView(), state),
      ),
      GoRoute(
        path: '/documents/detail',
        pageBuilder: (context, state) => _fadePage(const DocumentDetailView(), state),
      ),
      GoRoute(
        path: '/compliance-calendar',
        pageBuilder: (context, state) => _fadePage(const ComplianceCalendarView(), state),
      ),
      GoRoute(
        path: '/risk/list',
        pageBuilder: (context, state) => _fadePage(const RiskListView(), state),
      ),
      GoRoute(
        path: '/risk/matrix',
        pageBuilder: (context, state) => _fadePage(const RiskMatrixView(), state),
      ),
      GoRoute(
        path: '/accident-report',
        pageBuilder: (context, state) => _fadePage(const AccidentReportView(), state),
      ),
      GoRoute(
        path: '/near-miss',
        pageBuilder: (context, state) => _fadePage(const NearMissView(), state),
      ),
      GoRoute(
        path: '/root-cause',
        pageBuilder: (context, state) => _fadePage(const RootCauseView(), state),
      ),
      GoRoute(
        path: '/permit',
        pageBuilder: (context, state) => _fadePage(const PermitView(), state),
      ),
      GoRoute(
        path: '/permit-approval',
        pageBuilder: (context, state) => _fadePage(const PermitApprovalView(), state),
      ),
      GoRoute(
        path: '/qr-scanner',
        pageBuilder: (context, state) => _fadePage(const QrScannerView(), state),
      ),
      GoRoute(
        path: '/asset/detail',
        pageBuilder: (context, state) => _fadePage(const AssetDetailView(), state),
      ),
      GoRoute(
        path: '/ppe-assignment',
        pageBuilder: (context, state) => _fadePage(const PpeAssignmentView(), state),
      ),
      GoRoute(
        path: '/health-records',
        pageBuilder: (context, state) => _fadePage(const HealthRecordsView(), state),
      ),
      GoRoute(
        path: '/exam',
        pageBuilder: (context, state) => _fadePage(const ExamView(), state),
      ),
      GoRoute(
        path: '/toolbox',
        pageBuilder: (context, state) => _fadePage(const ToolboxView(), state),
      ),
      GoRoute(
        path: '/sos',
        pageBuilder: (context, state) => _fadePage(const SosView(), state),
      ),
      GoRoute(
        path: '/fit-to-work',
        pageBuilder: (context, state) => _fadePage(const FitToWorkView(), state),
      ),
      GoRoute(
        path: '/visitor-pass',
        pageBuilder: (context, state) => _fadePage(const VisitorPassView(), state),
      ),
      GoRoute(
        path: '/assembly-point',
        pageBuilder: (context, state) => _fadePage(const AssemblyPointView(), state),
      ),
      GoRoute(
        path: '/emergency-plans',
        pageBuilder: (context, state) => _fadePage(const EmergencyPlansView(), state),
      ),
      GoRoute(
        path: '/feedback-wall',
        pageBuilder: (context, state) => _fadePage(const FeedbackWallView(), state),
      ),
      GoRoute(
        path: '/ai/chat',
        pageBuilder: (context, state) => _fadePage(const AiChatView(), state),
      ),
      GoRoute(
        path: '/shift-handover',
        pageBuilder: (context, state) => _fadePage(const ShiftHandoverView(), state),
      ),
      GoRoute(
        path: '/noise-meter',
        pageBuilder: (context, state) => _fadePage(const NoiseMeterView(), state),
      ),
      GoRoute(
        path: '/notifications',
        pageBuilder: (context, state) => _fadePage(const NotificationsView(), state),
      ),
    ],
  );
});

CustomTransitionPage<void> _fadePage(Widget child, GoRouterState state) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      );
    },
  );
}
