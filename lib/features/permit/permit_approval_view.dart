import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class PermitApprovalView extends StatefulWidget {
  const PermitApprovalView({super.key});

  @override
  State<PermitApprovalView> createState() => _PermitApprovalViewState();
}

class _PermitApprovalViewState extends State<PermitApprovalView> {
  final List<String> _permits = [
    'Permit Request #1023',
    'Permit Request #1024',
    'Permit Request #1025',
  ];
  io.Socket? _socket;

  @override
  void initState() {
    super.initState();
    _initSocket();
  }

  @override
  void dispose() {
    _socket?.dispose();
    super.dispose();
  }

  void _initSocket() {
    _socket = io.io(
      'https://api.example.com',
      io.OptionBuilder().setTransports(['websocket']).build(),
    );
    _socket?.on('permit:new', (data) {
      setState(() => _permits.insert(0, 'New Permit Request'));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Permit Approvals')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.permitApproval,
        child: ListView.builder(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          itemCount: _permits.length,
          itemBuilder: (context, index) {
            final permit = _permits[index];
            return Dismissible(
              key: ValueKey(permit),
              background: _buildActionBackground('Approve', Theme.of(context).colorScheme.primary),
              secondaryBackground: _buildActionBackground('Reject', Theme.of(context).colorScheme.error),
              onDismissed: (direction) {
                HapticFeedback.selectionClick();
                setState(() => _permits.removeAt(index));
              },
              child: ListTile(
                title: Text(permit),
                subtitle: Text('Pending', style: TextStyle(color: context.textSecondary)),
                trailing: Icon(Icons.chevron_right, color: context.textSecondary),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildActionBackground(String label, Color color) {
    return Container(
      alignment: label == 'Approve' ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      color: color.withAlpha(51),
      child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600)),
    );
  }
}
