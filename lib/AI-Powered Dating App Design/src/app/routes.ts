import { createBrowserRouter } from "react-router";
import SplashScreen from "./screens/SplashScreen";
import OnboardingScreen from "./screens/OnboardingScreen";
import LoginScreen from "./screens/LoginScreen";
import SignupScreen from "./screens/SignupScreen";
import OTPScreen from "./screens/OTPScreen";
import ForgotPasswordScreen from "./screens/ForgotPasswordScreen";
import ProfileSetupScreen from "./screens/ProfileSetupScreen";
import HomeScreen from "./screens/HomeScreen";
import SwipeScreen from "./screens/SwipeScreen";
import CompatibilityScreen from "./screens/CompatibilityScreen";
import ChatScreen from "./screens/ChatScreen";
import StoriesScreen from "./screens/StoriesScreen";
import ReelsScreen from "./screens/ReelsScreen";
import AIAssistantScreen from "./screens/AIAssistantScreen";
import NotificationsScreen from "./screens/NotificationsScreen";
import PremiumScreen from "./screens/PremiumScreen";
import UserProfileScreen from "./screens/UserProfileScreen";
import SettingsScreen from "./screens/SettingsScreen";

export const router = createBrowserRouter([
  {
    path: "/",
    Component: SplashScreen,
  },
  {
    path: "/onboarding",
    Component: OnboardingScreen,
  },
  {
    path: "/login",
    Component: LoginScreen,
  },
  {
    path: "/signup",
    Component: SignupScreen,
  },
  {
    path: "/otp",
    Component: OTPScreen,
  },
  {
    path: "/forgot-password",
    Component: ForgotPasswordScreen,
  },
  {
    path: "/profile-setup",
    Component: ProfileSetupScreen,
  },
  {
    path: "/home",
    Component: HomeScreen,
  },
  {
    path: "/swipe",
    Component: SwipeScreen,
  },
  {
    path: "/compatibility/:userId",
    Component: CompatibilityScreen,
  },
  {
    path: "/chat/:chatId",
    Component: ChatScreen,
  },
  {
    path: "/stories",
    Component: StoriesScreen,
  },
  {
    path: "/reels",
    Component: ReelsScreen,
  },
  {
    path: "/ai-assistant",
    Component: AIAssistantScreen,
  },
  {
    path: "/notifications",
    Component: NotificationsScreen,
  },
  {
    path: "/premium",
    Component: PremiumScreen,
  },
  {
    path: "/profile/:userId",
    Component: UserProfileScreen,
  },
  {
    path: "/settings",
    Component: SettingsScreen,
  },
]);
