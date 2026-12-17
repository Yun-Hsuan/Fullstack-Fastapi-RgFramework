"""Outbound email adapter: capture sink always; SMTP when SMTP_HOST is set."""

from __future__ import annotations

import os
import smtplib
from dataclasses import dataclass, field
from email.message import EmailMessage


@dataclass
class MailSink:
    messages: list[dict[str, str]] = field(default_factory=list)

    def clear(self) -> None:
        self.messages.clear()


_DEFAULT_SINK = MailSink()


def get_default_sink() -> MailSink:
    return _DEFAULT_SINK


def _smtp_deliver(email_to: str, subject: str, html_content: str) -> None:
    host = os.environ.get("SMTP_HOST") or ""
    if not host:
        return
    from_addr = os.environ.get("EMAILS_FROM_EMAIL") or "noreply@example.com"
    port = int(os.environ.get("SMTP_PORT") or "1025")
    msg = EmailMessage()
    msg["Subject"] = subject
    msg["From"] = from_addr
    msg["To"] = email_to
    msg.set_content(html_content, subtype="html")
    with smtplib.SMTP(host, port, timeout=10) as smtp:
        smtp.send_message(msg)


def send_mail(
    email_to: str,
    subject: str,
    html_content: str,
    sink: MailSink | None = None,
) -> None:
    explicit_sink = sink is not None
    target = sink if explicit_sink else _DEFAULT_SINK
    target.messages.append(
        {
            "email_to": email_to,
            "subject": subject,
            "html_content": html_content,
        }
    )
    # Explicit capture sinks (tests) skip SMTP; default sink still delivers when SMTP_HOST set.
    if not explicit_sink:
        _smtp_deliver(email_to, subject, html_content)


def build_new_account_email(
    project_name: str,
    email: str,
    password: str,
    frontend_host: str,
) -> tuple[str, str]:
    """Daylight inline template (not baseline Jinja). Domain notify owns HTML."""
    subject = f"{project_name} - New account for user {email}"
    html = (
        f"<html><body><p>{project_name} new account for {email}</p>"
        f"<p>Password: {password}</p>"
        f'<p><a href="{frontend_host}">Open app</a></p></body></html>'
    )
    return subject, html
