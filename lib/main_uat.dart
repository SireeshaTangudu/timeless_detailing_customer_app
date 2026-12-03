import 'package:timeless_detailing_customer_app/core/config/app_config.dart';
import 'package:timeless_detailing_customer_app/main.dart';

void main() async {
  AppConfig.init(
    environment: Environment.uat,
    appName: 'Timeless Detailing UAT',
    baseUrl:
        'https://micahharipersad-timeless-detailing-staging-42550649.dev.odoo.com/odoo',
    db: 'micahharipersad-timeless-detailing-staging-42550649',
    privacyPolicyUrl:
        'https://micahharipersad-timeless-detailing.odoo.com/privacy-policy',
    termsUrl:
        'https://micahharipersad-timeless-detailing.odoo.com/terms-and-conditions',
    popiaUrl:
        'https://micahharipersad-timeless-detailing.odoo.com/privacy-policy',
  );
  await bootstrap();
}
