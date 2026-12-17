"""item composite owner/created/id index

Revision ID: 20260317_0002
Revises: 20260315_0001
Create Date: 2026-03-17

"""

from typing import Sequence, Union

from alembic import op

revision: str = "20260317_0002"
down_revision: Union[str, None] = "20260315_0001"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    with op.get_context().autocommit_block():
        op.execute(
            "CREATE INDEX CONCURRENTLY IF NOT EXISTS "
            "ix_s_workspace_item_owner_created_id "
            "ON s_workspace.item (owner_id, created_at DESC, id DESC)"
        )
        op.execute(
            "DROP INDEX CONCURRENTLY IF EXISTS "
            "s_workspace.ix_s_workspace_item_owner_id"
        )


def downgrade() -> None:
    with op.get_context().autocommit_block():
        op.execute(
            "CREATE INDEX CONCURRENTLY IF NOT EXISTS "
            "ix_s_workspace_item_owner_id "
            "ON s_workspace.item (owner_id)"
        )
        op.execute(
            "DROP INDEX CONCURRENTLY IF EXISTS "
            "s_workspace.ix_s_workspace_item_owner_created_id"
        )
