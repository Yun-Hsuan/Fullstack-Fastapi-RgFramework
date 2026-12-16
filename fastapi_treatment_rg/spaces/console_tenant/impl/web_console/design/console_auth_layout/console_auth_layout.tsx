/** AuthLayout chrome: split panel, brand logo, Appearance, footer. */

import React from "react";

import { AppearanceMenu } from "../console_appearance_menu/console_appearance_menu";
import { BrandLogo } from "../console_brand_logo/console_brand_logo";
import { SiteFooter } from "../console_site_footer/console_site_footer";

export type AuthLayoutProps = {
  children: React.ReactNode;
};

export function AuthLayout(props: AuthLayoutProps): React.JSX.Element {
  return (
    <div className="grid min-h-svh lg:grid-cols-2">
      <div className="relative hidden items-center justify-center bg-muted dark:bg-zinc-900 lg:flex">
        <BrandLogo variant="full" className="h-16" asLink={false} />
      </div>
      <div className="flex flex-col gap-4 p-6 md:p-10">
        <div className="flex justify-end">
          <AppearanceMenu variant="auth" />
        </div>
        <div className="flex flex-1 items-center justify-center">
          <div className="w-full max-w-xs">{props.children}</div>
        </div>
        <SiteFooter />
      </div>
    </div>
  );
}
