#!/usr/bin/env python3
# comment
"""Module docstring."""
import os
import asyncio
from dataclasses import dataclass, field
from typing import Optional, Generic, TypeVar

MAX_COUNT = 10
T = TypeVar("T")


class Color:
    RED = 1
    GREEN = 2


@dataclass(frozen=True)
class Point(Generic[T]):
    """Class docstring."""
    x: float
    y: float = 0.0
    tags: list[str] = field(default_factory=list)


class Animal(object):
    count: int = 0

    def __init__(self, name: str, age: int = 0) -> None:
        self.name = name
        self._age = age

    @property
    def label(self) -> str:
        return f"{self.name} ({self._age}) {self.count!r:>5}"

    @classmethod
    def create(cls, *args, **kwargs):
        return cls(*args, **kwargs)

    @staticmethod
    def square(value: int) -> int:
        return value ** 2


async def fetch(url: Optional[str] = None) -> bytes:
    numbers = [1, 2, 3, 4]
    mapping = {"key": "value", 'other': 2.5, "hex": 0xFF, "complex": 1j}
    evens = {n for n in numbers if n % 2 == 0}
    squares = [Animal.square(n) for n in numbers if n > 1]
    text = r"raw \n string" + b"bytes".decode() + """triple
    quoted"""
    pattern = lambda value: value and not None

    try:
        await asyncio.sleep(1)
        for index, item in enumerate(numbers):
            if item > 2 and url is not None:
                continue
            elif item == 3 or index in evens:
                break
            else:
                pass
        while True:
            yield_value = (yield)
    except (ValueError, KeyError) as error:
        raise RuntimeError("bad") from error
    finally:
        print(text, squares, pattern, mapping)

    with open(os.path.join("a", "b")) as handle:
        assert handle is not None, "closed"
    global MAX_COUNT
    del numbers
    return b""


match MAX_COUNT:
    case 10 | 20:
        print("ten")
    case _:
        print("other")
