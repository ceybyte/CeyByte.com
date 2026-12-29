"use client";

import { useSearchParams } from "next/navigation";
import { useTranslations } from "next-intl";
import { AuthCard } from "./AuthCard";

export function AuthView({ locale, destination }: { locale: string; destination?: string }) {
  const searchParams = useSearchParams();
  const claimParam = searchParams.get("claim");
  const hasClaimContext = claimParam === "1" || claimParam === "true";
  const target = searchParams.get("redirect");
  const redirectParam = destination ?? (target?.startsWith("/" + locale + "/") ? target : undefined);
  const t = useTranslations("auth");

  return (
    <AuthCard
      locale={locale}
      hasClaimContext={!destination && hasClaimContext}
      redirectTo={redirectParam}
      compact={!!destination}
      copy={{
        signinTitle: t("title.signin"),
        signupTitle: t("title.signup"),
        claimContext: t("claim.context"),
        google: t("google"),
        googleError: t("googleError"),
        or: t("or"),
        emailLabel: t("email.label"),
        sendOtp: t("otp.send"),
        otpSent: t("otp.sent"),
        otpLabel: t("otp.label"),
        submit: t("submit"),
        switchToSignup: t("switch.toSignup"),
        switchToSignin: t("switch.toSignin"),
        invalidCode: t("error.invalid"),
        resend: t("otp.resend"),
        banned: t("error.banned"),
      }}
    />
  );
}
