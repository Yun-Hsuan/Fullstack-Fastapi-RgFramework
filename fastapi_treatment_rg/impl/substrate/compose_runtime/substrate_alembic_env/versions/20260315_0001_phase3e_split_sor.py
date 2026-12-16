"""phase3e split SoR schemas

Revision ID: 20260315_0001
Revises:
Create Date: 2026-03-15

"""

from typing import Sequence, Union

import sqlalchemy as sa
from alembic import op

revision: str = "20260315_0001"
down_revision: Union[str, None] = None
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None


def upgrade() -> None:
    op.execute("CREATE SCHEMA IF NOT EXISTS s_directory")
    op.execute("CREATE SCHEMA IF NOT EXISTS s_identity")
    op.execute("CREATE SCHEMA IF NOT EXISTS s_workspace")

    op.create_table(
        "principal",
        sa.Column("id", sa.String(length=36), nullable=False),
        sa.Column("email", sa.String(length=255), nullable=False),
        sa.Column("is_active", sa.Boolean(), nullable=False),
        sa.Column("is_superuser", sa.Boolean(), nullable=False),
        sa.Column("full_name", sa.String(length=255), nullable=True),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.PrimaryKeyConstraint("id"),
        sa.UniqueConstraint("email"),
        schema="s_directory",
    )
    op.create_index(
        "ix_s_directory_principal_email",
        "principal",
        ["email"],
        unique=True,
        schema="s_directory",
    )

    op.create_table(
        "credential",
        sa.Column("principal_id", sa.String(length=36), nullable=False),
        sa.Column("email", sa.String(length=255), nullable=False),
        sa.Column("hashed_password", sa.String(length=255), nullable=False),
        sa.PrimaryKeyConstraint("principal_id"),
        sa.UniqueConstraint("email"),
        schema="s_identity",
    )
    op.create_index(
        "ix_s_identity_credential_email",
        "credential",
        ["email"],
        unique=True,
        schema="s_identity",
    )

    op.create_table(
        "item",
        sa.Column("id", sa.String(length=36), nullable=False),
        sa.Column("title", sa.String(length=255), nullable=False),
        sa.Column("description", sa.String(length=255), nullable=True),
        sa.Column("owner_id", sa.String(length=36), nullable=False),
        sa.Column("created_at", sa.DateTime(timezone=True), nullable=False),
        sa.PrimaryKeyConstraint("id"),
        schema="s_workspace",
    )
    op.create_index(
        "ix_s_workspace_item_owner_id",
        "item",
        ["owner_id"],
        unique=False,
        schema="s_workspace",
    )


def downgrade() -> None:
    op.drop_table("item", schema="s_workspace")
    op.drop_table("credential", schema="s_identity")
    op.drop_table("principal", schema="s_directory")
    op.execute("DROP SCHEMA IF EXISTS s_workspace")
    op.execute("DROP SCHEMA IF EXISTS s_identity")
    op.execute("DROP SCHEMA IF EXISTS s_directory")
