/** Row actions menu: Edit + Delete. */

import React, { useState } from "react";
import { EllipsisVertical } from "lucide-react";

import { ItemPublic } from "../../api_client/console_auth_token/console_auth_token";
import { Button } from "../../design/console_ui_button/console_ui_button";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuTrigger,
} from "../../design/console_ui_dropdown/console_ui_dropdown";
import { ItemDelete } from "../console_item_delete/console_item_delete";
import { ItemEdit } from "../console_item_edit/console_item_edit";

export type ItemActionsMenuProps = {
  baseUrl: string;
  item: ItemPublic;
  onChanged?: () => void;
};

export function ItemActionsMenu(
  props: ItemActionsMenuProps,
): React.JSX.Element {
  const [open, setOpen] = useState(false);

  const handleSuccess = () => {
    setOpen(false);
    props.onChanged?.();
  };

  return (
    <DropdownMenu open={open} onOpenChange={setOpen}>
      <DropdownMenuTrigger asChild>
        <Button variant="ghost" size="icon" data-testid="item-actions">
          <EllipsisVertical />
        </Button>
      </DropdownMenuTrigger>
      <DropdownMenuContent align="end">
        <ItemEdit
          baseUrl={props.baseUrl}
          item={props.item}
          onSuccess={handleSuccess}
        />
        <ItemDelete
          baseUrl={props.baseUrl}
          id={props.item.id}
          onSuccess={handleSuccess}
        />
      </DropdownMenuContent>
    </DropdownMenu>
  );
}
