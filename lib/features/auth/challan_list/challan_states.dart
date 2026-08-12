import 'package:flutter/material.dart';

class ChallanEmptyState extends StatelessWidget {
  final bool isIncoming;

  const ChallanEmptyState({super.key, required this.isIncoming});

  @override
  Widget build(BuildContext context) {
    final color =
    isIncoming ? const Color(0xFF1A7F64) : const Color(0xFF1A4FA0);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isIncoming
                  ? Icons.move_to_inbox_outlined
                  : Icons.outbox_outlined,
              size: 42,
              color: color.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'No ${isIncoming ? 'Incoming' : 'Outgoing'} Challans',
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF222222),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'No records found for the selected\nwarehouse and exhibition.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}

class ChallanErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ChallanErrorState({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.wifi_off_rounded,
                size: 42, color: Colors.redAccent),
          ),
          const SizedBox(height: 16),
          const Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF222222),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }
}

class ChallanLoadingState extends StatelessWidget {
  final bool isIncoming;

  const ChallanLoadingState({super.key, required this.isIncoming});

  @override
  Widget build(BuildContext context) {
    final color =
    isIncoming ? const Color(0xFF1A7F64) : const Color(0xFF1A4FA0);
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      itemCount: 4,
      itemBuilder: (_, __) => Container(
        margin: const EdgeInsets.only(bottom: 14),
        height: 180,
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.1)),
        ),
        child: const _ShimmerBox(),
      ),
    );
  }
}

class _ShimmerBox extends StatefulWidget {
  const _ShimmerBox();

  @override
  State<_ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<_ShimmerBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey.withOpacity(0.05),
              Colors.grey.withOpacity(0.15 * _anim.value + 0.05),
              Colors.grey.withOpacity(0.05),
            ],
          ),
        ),
      ),
    );
  }
}