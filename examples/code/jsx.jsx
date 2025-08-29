// comment
import React, { useState, useEffect } from "react";
import PropTypes from "prop-types";
import Card from "./Card";

const MAX_COUNT = 10;

function Item({ name, index, onSelect }) {
  return (
    <li className="item" onClick={() => onSelect(index)} data-index={index}>
      {index + 1}: {name}
    </li>
  );
}

export default function App({ title, count = 3, ...rest }) {
  const [items, set_items] = useState(["a", "b", "c"]);
  const [input_value, set_input_value] = useState("");

  useEffect(() => {
    const timer = setInterval(() => set_items((prev) => [...prev, "x"]), 1000);
    return () => clearInterval(timer);
  }, [count]);

  const handle_submit = (event) => {
    event.preventDefault();
    set_items([...items, input_value]);
  };

  return (
    <>
      {/* comment */}
      <h1 className={count > 1 ? "active" : ""} style={{ color: "#3498db", margin: 0 }}>
        {title.toUpperCase()}
      </h1>
      {items.length > 1 && <b>Many</b>}
      {items.length === 0 ? <i>None</i> : null}
      <ul>
        {items.map((item, index) => (
          <Item key={item} name={item} index={index} onSelect={console.log} />
        ))}
      </ul>
      <form onSubmit={handle_submit}>
        <input value={input_value} onChange={(e) => set_input_value(e.target.value)} disabled />
        <Card {...rest} title="Text &amp; entity" render={() => <span>inline</span>}>
          Child text with &copy; {`template ${MAX_COUNT}`}
        </Card>
      </form>
    </>
  );
}

App.propTypes = { title: PropTypes.string.isRequired, count: PropTypes.number };
