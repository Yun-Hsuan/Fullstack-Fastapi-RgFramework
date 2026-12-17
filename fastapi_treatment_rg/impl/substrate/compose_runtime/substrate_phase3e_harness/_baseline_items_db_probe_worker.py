"""Baseline half of Part C probe; intended for Python 3.14 baseline venv."""

from __future__ import annotations

import json
import os
import sys
from pathlib import Path


def _is_pre_ping(sql: str) -> bool:
    return " ".join(sql.strip().lower().split()) == "select 1"


def main() -> int:
    out_json = Path(os.environ["PARTC_BASELINE_JSON"])
    out_sql = Path(os.environ["PARTC_BASELINE_SQL"])

    from sqlalchemy import event
    from sqlmodel import Session, SQLModel, delete
    from fastapi.testclient import TestClient

    from app.core.db import engine
    from app.main import app
    from app import crud
    from app.models import Item, ItemCreate, User, UserCreate

    sql_rows: list[tuple[str, str]] = []
    session_enters = {"n": 0}

    def before_cursor_execute(
        conn, cursor, statement, parameters, context, executemany
    ):
        sql_rows.append(("baseline", str(statement)))

    event.listen(engine, "before_cursor_execute", before_cursor_execute)

    original_enter = Session.__enter__

    def wrapped_enter(self):
        session_enters["n"] += 1
        return original_enter(self)

    Session.__enter__ = wrapped_enter  # type: ignore[method-assign]

    try:
        SQLModel.metadata.create_all(engine)
        with Session(engine) as session:
            session.exec(delete(Item))
            session.exec(delete(User))
            session.commit()
            user = crud.create_user(
                session=session,
                user_create=UserCreate(
                    email="probe-baseline@example.com",
                    password="secret123",
                    is_superuser=False,
                ),
            )
            item = crud.create_item(
                session=session,
                item_in=ItemCreate(title="probe-item", description="d"),
                owner_id=user.id,
            )
            item_id = str(item.id)

        client = TestClient(app)
        tok_r = client.post(
            "/api/v1/login/access-token",
            data={
                "username": "probe-baseline@example.com",
                "password": "secret123",
            },
        )
        if tok_r.status_code != 200:
            print(f"login failed {tok_r.status_code} {tok_r.text}", file=sys.stderr)
            return 1
        headers = {"Authorization": f"Bearer {tok_r.json()['access_token']}"}

        sql_log: list[str] = []

        sql_rows.clear()
        session_enters["n"] = 0
        r_list = client.get("/api/v1/items/", headers=headers)
        if r_list.status_code != 200:
            print(f"list failed {r_list.status_code} {r_list.text}", file=sys.stderr)
            return 1
        list_se = session_enters["n"]
        list_sql = list(sql_rows)
        list_pp = sum(1 for _, s in list_sql if _is_pre_ping(s))
        sql_log.append("=== baseline items_list ===")
        for role, stmt in list_sql:
            sql_log.append(f"{role}\t{stmt}")

        sql_rows.clear()
        session_enters["n"] = 0
        r_get = client.get(f"/api/v1/items/{item_id}", headers=headers)
        if r_get.status_code != 200:
            print(f"get failed {r_get.status_code} {r_get.text}", file=sys.stderr)
            return 1
        get_se = session_enters["n"]
        get_sql = list(sql_rows)
        get_pp = sum(1 for _, s in get_sql if _is_pre_ping(s))
        sql_log.append("=== baseline items_get ===")
        for role, stmt in get_sql:
            sql_log.append(f"{role}\t{stmt}")

        data = {
            "baseline_items_list_session_enters": str(list_se),
            "baseline_items_get_session_enters": str(get_se),
            "baseline_items_list_sql_count": str(len(list_sql)),
            "baseline_items_get_sql_count": str(len(get_sql)),
            "baseline_items_list_pre_ping_count": str(list_pp),
            "baseline_items_get_pre_ping_count": str(get_pp),
        }
        tmp = out_json.with_suffix(".json.tmp")
        tmp.write_text(json.dumps(data), encoding="utf-8")
        tmp.replace(out_json)
        tmp_sql = out_sql.with_suffix(out_sql.suffix + ".tmp")
        tmp_sql.write_text("\n".join(sql_log) + "\n", encoding="utf-8")
        tmp_sql.replace(out_sql)
        return 0
    finally:
        Session.__enter__ = original_enter  # type: ignore[method-assign]


if __name__ == "__main__":
    raise SystemExit(main())
