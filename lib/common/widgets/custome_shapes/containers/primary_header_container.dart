import 'package:flutter/material.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/common/widgets/custome_shapes/containers/circular_container.dart';
import '../curved_edges/curved_edges_widget.dart';


class POSPrimaryHeaderContainer extends StatelessWidget {
  const POSPrimaryHeaderContainer({
    super.key, required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return POSCurvedEdgeWidget(
      child: Container(
        color: POSColors.primary,
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.2, ///========== 20% of screen height ============
          child: Stack(
            children: [

              Positioned(
                  top: -150,
                  right: -250,
                  child: POSCircularContainer(
                    backGroundColor: POSColors.textWhite.withOpacity(0.1),)
              ),
              Positioned(
                  top: 180,
                  right: -300,
                  child: POSCircularContainer(
                    backGroundColor: POSColors.textWhite.withOpacity(0.1),)
              ),

                child,
            ],
          ),
        ),
      ),
    );
  }
}
