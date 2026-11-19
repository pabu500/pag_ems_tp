import 'package:buff_helper/pag_helper/pag_app_context_list.dart';
import 'package:buff_helper/pag_helper/def_helper/dh_page_route.dart';
import 'package:buff_helper/pag_helper/model/ems/mdl_pag_tenant.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pag_ems_tp/app_context/ems/billing_manager/wgt_billing_manager_home.dart';

import 'meter_manger/wgt_meter_manager_home.dart';

class WgtAppContextEms extends StatelessWidget {
  const WgtAppContextEms({
    super.key,
    this.pageRoute,
    this.selectedTenant,
    this.height = 600,
    this.width = 1000,
  });

  final double height;
  final double width;
  final PagPageRoute? pageRoute;
  final MdlPagTenant? selectedTenant;

  @override
  Widget build(BuildContext context) {
    return getRoutePage();
  }

  Widget getRoutePage() {
    switch (pageRoute) {
      case PagPageRoute.meterManager:
        return WgtMeterManagerHome(
          selectedTenant: selectedTenant,
          pagAppContext: appCtxEms,
          height: height,
          width: width,
        );
      case PagPageRoute.billingManager:
        return WgtBillingManagerHome(
            pagAppContext: appCtxEms, selectedTenant: selectedTenant);
      default:
        return WgtBillingManagerHome(
            pagAppContext: appCtxEms, selectedTenant: selectedTenant);
    }
  }
}
