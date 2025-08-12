import 'package:flutter/material.dart';
import 'curved_edges.dart';



class POSCurvedEdgeWidget extends StatelessWidget {
  const POSCurvedEdgeWidget({
    super.key,
    this.child,
  });

  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: POSCustomCurvedEdges(),
      child: child,
    );
  }
}
