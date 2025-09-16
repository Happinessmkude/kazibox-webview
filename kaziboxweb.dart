import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class Kaziboxweb extends StatefulWidget {
  const Kaziboxweb.kaziBoxWeb({super.key});

  @override
  State<Kaziboxweb> createState() => _KaziboxwebState();
}

class _KaziboxwebState extends State<Kaziboxweb> {
  double _progress = 0;
  late InAppWebViewController inAppWebViewController;
  @override
  Widget build(BuildContext context) {
    return /*WillPopScope(
        onWillPop:()async{
          var isLastPage =await inAppWebViewController.canGoBack();
          if(isLastPage){
            inAppWebViewController.goBack();{
              return false;
        }
          }
          return true;
        },*/
      PopScope(
          canPop: false, // Prevents default back navigation
          onPopInvoked: (bool didPop) {
            if (didPop) return; // If already popped, do nothing
            // Custom logic to execute when a back attempt occurs
            // (e.g., show an exit confirmation dialog)
            //_showExitDialog(context);
          },
      child:SafeArea
        (child:Scaffold(
        body: Stack(
          children: [
            InAppWebView(
                initialUrlRequest: URLRequest(
                    url: WebUri('https://kazibox.co.tz'))
                ,
                onWebViewCreated: (InAppWebViewController controller){
                  inAppWebViewController=controller;
                },
                onProgressChanged: (InAppWebViewController controller, int progress){
                  setState(() {
                    _progress=progress/100;
                  });
                }
            ),

            _progress<1? Center(
              child: CircularProgressIndicator(
                value: _progress,
              ),
            ):SizedBox()
          ],
        ),
      )));}}