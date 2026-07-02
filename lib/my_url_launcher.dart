import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MyUrlLauncher extends StatefulWidget {
  const MyUrlLauncher({super.key});

  @override
  State<MyUrlLauncher> createState() => _MyUrlLauncherState();
}

class _MyUrlLauncherState extends State<MyUrlLauncher> {
  Future<void> openBrowser(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> Call(String number) async {
    final Uri calluri = Uri(scheme: 'tel', path: '$number');
    if (await canLaunchUrl(calluri)) {
      await launchUrl(calluri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Center(
            child: TextButton(
              onPressed: () {
                openBrowser("https://pub.dev/packages/url_launcher");
              },
              child: Text("https://pub.dev/packages/url_launcher"),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Call("9876543210");
            },
            label: Text("call"),
            icon: Icon(Icons.call),
          ),
        ],
      ),
    );
  }
}

/*
ios:::

   <key>LSApplicationQueriesSchemes</key>
    <array>
      <string>sms</string>
      <string>tel</string>
      <string>mailto</string>
    </array>
android:::
    <queries>
        <!-- If your app checks for SMS support -->
        <intent>
            <action android:name="android.intent.action.VIEW" />
            <data android:scheme="sms" />
        </intent>
        <!-- If your app checks for call support -->
        <intent>
            <action android:name="android.intent.action.VIEW" />
            <data android:scheme="tel" />
        </intent>
        <!-- If your app checks for mail support -->
        <intent>
            <action android:name="android.intent.action.VIEW" />
            <data android:scheme="mailto" />
        </intent>
        <!-- If your application checks for inAppBrowserView launch mode support -->
        <intent>
            <action android:name="android.support.customtabs.action.CustomTabsService" />
        </intent>
    </queries>



 */
