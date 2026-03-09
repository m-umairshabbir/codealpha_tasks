import 'package:flutter/material.dart';
import 'package:snipscholar/core/Config/route/route_names.dart';
import 'package:snipscholar/core/presentation/screens/aboutUs/about_us.dart';
import 'package:snipscholar/core/presentation/screens/authenticaion/signin/signin.dart';
import 'package:snipscholar/core/presentation/screens/collaborationScreen/collaboration_page.dart';
import 'package:snipscholar/core/presentation/screens/explain/explain.dart';
import 'package:snipscholar/core/presentation/screens/explanation/explanation.dart';
import 'package:snipscholar/core/presentation/screens/extension/extension_screen.dart';
import 'package:snipscholar/core/presentation/screens/faqScreen/faq_screen.dart';
import 'package:snipscholar/core/presentation/screens/landingPage/landing_screen.dart';
import 'package:snipscholar/core/presentation/screens/mySnippetScreen/my_snippets.dart';
import 'package:snipscholar/core/presentation/screens/splash/splash.dart';
import 'package:snipscholar/core/presentation/screens/summarize/summarize.dart';
import 'package:snipscholar/core/presentation/screens/testScreen/test_screen.dart';
import 'package:snipscholar/core/presentation/screens/userProfile/user_profile.dart';
import 'package:snipscholar/dummyDatabase/dummy_screen.dart';
import '../../presentation/screens/authenticaion/signup/signup.dart';
import '../../presentation/screens/contactUs/contact_us.dart';

class Routes{
  static Route<dynamic> onGenerateRoute(RouteSettings setting){
    switch(setting.name){
      case RouteNames.splashScreen:
        return MaterialPageRoute(builder: (context)=> const SplashScreen());
      case RouteNames.signUpScreen:
        return MaterialPageRoute(builder: (context)=>  SignUpScreen());
      case RouteNames.signInScreen:
        return MaterialPageRoute(builder: (context)=>  SignInScreen());
      case RouteNames.testScreen:
        return MaterialPageRoute(builder: (context)=>  TestScreen());
      case RouteNames.landingScreen:
        return MaterialPageRoute(builder: (context)=>  LandingScreen());
      case RouteNames.dummyScreen:
        return MaterialPageRoute(builder: (context)=>  DummyDataScreen());
      case RouteNames.aboutUsScreen:
        return MaterialPageRoute(builder: (context)=>  AboutUsScreen());
      case RouteNames.contactUsScreen:
        return MaterialPageRoute(builder: (context)=>  ContactUsScreen());
      case RouteNames.extensionScreen:
        return MaterialPageRoute(builder: (context)=>  SnippetForm());
      case RouteNames.mySnippetScreen:
        return MaterialPageRoute(builder: (context)=>  UserSnippetsScreen());
      case RouteNames.faqScreen:
        return MaterialPageRoute(builder: (context)=>  FAQScreen());
      case RouteNames.explainScreen:
        return MaterialPageRoute(builder: (context)=>  ExplanationScreen());
      case RouteNames.summaryScreen:
        return MaterialPageRoute(builder: (context)=> SummaryScreen());
      case RouteNames.userProfile:
        return MaterialPageRoute(builder: (context)=> UserProfileScreen());
      default:
        return MaterialPageRoute(builder: (context)=> const TestScreen());
    }
  }
}