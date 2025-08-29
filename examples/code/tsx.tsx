// comment
import React, { useState, useReducer, type ReactNode } from "react";

const MAX_COUNT = 10 as const;

type Status = "idle" | "loading" | "error";

interface ItemProps<T extends { id: number }> {
  item: T;
  index: number;
  onSelect?: (id: T["id"]) => void;
  children?: ReactNode;
}

enum Color { Red = "red", Green = "green" }

function Item<T extends { id: number; name: string }>({ item, index, onSelect }: ItemProps<T>) {
  return (
    <li className="item" onClick={() => onSelect?.(item.id)} data-index={index}>
      {index + 1}: {item.name}
    </li>
  );
}

type Action = { type: "add"; payload: string } | { type: "clear" };

function reducer(state: string[], action: Action): string[] {
  switch (action.type) {
    case "add":
      return [...state, action.payload];
    default:
      return [];
  }
}

export default function App({ title, count = 3 }: { title: string; count?: number }): JSX.Element {
  const [items, dispatch] = useReducer(reducer, ["a", "b"]);
  const [status, set_status] = useState<Status>("idle");
  const [input_value, set_input_value] = useState<string>("");
  const names = items.map((name, id) => ({ id, name })) satisfies { id: number; name: string }[];

  const handle_change = (event: React.ChangeEvent<HTMLInputElement>): void => {
    set_input_value(event.target.value);
  };

  return (
    <>
      {/* comment */}
      <h1 className={count > 1 ? "active" : ""} style={{ color: "#3498db" }}>
        {title.toUpperCase()} {status as string}
      </h1>
      {names.length > 1 && <b>Many</b>}
      <ul>
        {names.map((item, index) => (
          <Item<typeof item> key={item.id} item={item} index={index} />
        ))}
      </ul>
      <input value={input_value} onChange={handle_change} disabled={!count} />
      <button onClick={() => dispatch({ type: "add", payload: input_value })}>Add</button>
    </>
  );
}
