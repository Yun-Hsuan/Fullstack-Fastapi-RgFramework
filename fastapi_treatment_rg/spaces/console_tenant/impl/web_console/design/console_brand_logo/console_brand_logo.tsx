/** Theme-aware FastAPI logo and icon images. */

import React from "react";
import { Link } from "@tanstack/react-router";

import { useTheme } from "../console_theme_provider/console_theme_provider";
import { cn } from "../console_style_merge/console_style_merge";

const LOGO_DARK_TEXT = "/assets/images/fastapi-logo.svg";
const LOGO_LIGHT_TEXT = "/assets/images/fastapi-logo-light.svg";
const ICON_DARK = "/assets/images/fastapi-icon.svg";
const ICON_LIGHT = "/assets/images/fastapi-icon-light.svg";

export type BrandLogoProps = {
  variant?: "full" | "icon" | "responsive";
  className?: string;
  asLink?: boolean;
};

export function BrandLogo(props: BrandLogoProps): React.JSX.Element {
  const variant = props.variant ?? "full";
  const asLink = props.asLink ?? true;
  const className = props.className ?? "";
  const { resolvedTheme } = useTheme();
  const isDark = resolvedTheme === "dark";
  const fullLogo = isDark ? LOGO_LIGHT_TEXT : LOGO_DARK_TEXT;
  const iconLogo = isDark ? ICON_LIGHT : ICON_DARK;

  const content =
    variant === "responsive" ? (
      <>
        <img
          src={fullLogo}
          alt="FastAPI"
          className={cn(
            "h-6 w-auto group-data-[collapsible=icon]:hidden",
            className,
          )}
        />
        <img
          src={iconLogo}
          alt="FastAPI"
          className={cn(
            "size-5 hidden group-data-[collapsible=icon]:block",
            className,
          )}
        />
      </>
    ) : (
      <img
        src={variant === "full" ? fullLogo : iconLogo}
        alt="FastAPI"
        className={cn(
          variant === "full" ? "h-6 w-auto" : "size-5",
          className,
        )}
      />
    );

  if (!asLink) {
    return <>{content}</>;
  }

  return (
    <Link to="/" className="inline-flex items-center">
      {content}
    </Link>
  );
}
