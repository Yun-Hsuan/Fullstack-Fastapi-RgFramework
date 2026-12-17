"""principal created_at/id list index

Revision ID: 20260317_0003
Revises: 20260317_0002
Create Date: 2026-03-17

"""

from typing import Sequence, Union

from alembic import op

revision: str = "20260317_0003"
down_revision: Union[str, None] = "20260317_0002"
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    with op.get_context().autocommit_block():
        op.execute(
            "CREATE INDEX CONCURRENTLY IF NOT EXISTS "
            "ix_s_directory_principal_created_id "
            "ON s_directory.principal (created_at DESC, id DESC)"
        )


def downgrade() -> None:
    with op.get_context().autocommit_block():
        op.execute(
            "DROP INDEX CONCURRENTLY IF EXISTS "
            "s_directory.ix_s_directory_principal_created_id"
        )
