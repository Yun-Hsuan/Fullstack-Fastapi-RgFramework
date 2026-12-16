/** Copyright year and social footer links (baseline destinations). */

import React from "react";
import { FaGithub, FaLinkedinIn } from "react-icons/fa";
import { FaXTwitter } from "react-icons/fa6";

import { t } from "../console_i18n_resolve/console_i18n_resolve";

type SocialLink = {
  icon: React.ComponentType<{ className?: string }>;
  href: string;
  label: string;
};

export function SiteFooter(): React.JSX.Element {
  const currentYear = new Date().getFullYear();
  const socialLinks: SocialLink[] = [
    {
      icon: FaGithub,
      href: "https://github.com/fastapi/fastapi",
      label: t("footer.github_label"),
    },
    {
      icon: FaXTwitter,
      href: "https://x.com/fastapi",
      label: "X",
    },
    {
      icon: FaLinkedinIn,
      href: "https://linkedin.com/company/fastapi",
      label: "LinkedIn",
    },
  ];

  return (
    <footer className="border-t border-border px-6 py-4">
      <div className="flex flex-col items-center justify-between gap-4 sm:flex-row">
        <p className="text-sm text-muted-foreground">
          {t("footer.copyright").replace("{year}", String(currentYear))}
        </p>
        <div className="flex items-center gap-4">
          {socialLinks.map(({ icon: Icon, href, label }) => (
            <a
              key={label}
              href={href}
              target="_blank"
              rel="noopener noreferrer"
              aria-label={label}
              className="text-muted-foreground transition-colors hover:text-foreground"
            >
              <Icon className="h-5 w-5" />
            </a>
          ))}
        </div>
      </div>
    </footer>
  );
}
