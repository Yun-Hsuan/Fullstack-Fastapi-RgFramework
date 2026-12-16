/** Row actions menu; hide for current user. */

import React, { useState } from "react";
import { EllipsisVertical } from "lucide-react";

import type { AdminUser } from "../../api_client/admin_auth_users/admin_auth_users";
import {
  Button,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuTrigger,
} from "../../design/admin_design_kit/admin_design_kit";
import { AdminUserDelete } from "../admin_user_delete/admin_user_delete";
import { AdminUserEdit } from "../admin_user_edit/admin_user_edit";

export type AdminUserTableRow = AdminUser & { isCurrentUser: boolean };

export type AdminUserActionsProps = {
  user: AdminUserTableRow;
  baseUrl: string;
  onChanged: () => void;
};

export function AdminUserActions(
  props: AdminUserActionsProps,
): React.JSX.Element | null {
  const [open, setOpen] = useState(false);

  if (props.user.isCurrentUser) {
    return null;
  }

  return (
    <DropdownMenu open={open} onOpenChange={setOpen}>
      <DropdownMenuTrigger asChild>
        <Button variant="ghost" size="icon">
          <EllipsisVertical />
        </Button>
      </DropdownMenuTrigger>
      <DropdownMenuContent align="end">
        <AdminUserEdit
          user={props.user}
          baseUrl={props.baseUrl}
          onSuccess={() => {
            setOpen(false);
            props.onChanged();
          }}
        />
        <AdminUserDelete
          id={props.user.id}
          baseUrl={props.baseUrl}
          onSuccess={() => {
            setOpen(false);
            props.onChanged();
          }}
        />
      </DropdownMenuContent>
    </DropdownMenu>
  );
}
