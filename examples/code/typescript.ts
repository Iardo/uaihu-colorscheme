// comment
/** TSDoc comment @param name the name */
import type { Readable } from "node:stream";
import { readFile } from "node:fs/promises";

const MAX_COUNT = 10 as const;

enum Color {
  Red = "red",
  Green = "green",
}

type Maybe<T> = T | null | undefined;
type Handler = (event: string, ...rest: unknown[]) => void;
type Keys = keyof typeof Color;

interface Speaker {
  readonly name: string;
  age?: number;
  speak(): string;
  [key: string]: unknown;
}

declare module "external" {
  export function helper(value: number): number;
}

abstract class Animal implements Speaker {
  private static count = 0;
  protected abstract kind: string;

  constructor(
    public readonly name: string,
    private age: number = 0,
  ) {}

  speak(): string {
    return `${this.name} says hello ${this.age}`;
  }

  get label(): string {
    return this.name;
  }
}

function square<T extends number>(value: T): number {
  return value * value;
}

namespace Utils {
  export const double = (n: number): number => n * 2;
}

@Decorator({ option: true })
class Service {
  async fetch_value<T>(input?: string): Promise<Maybe<T>> {
    const numbers: number[] = [1, 2, 3, 4];
    const tuple: [string, number] = ["Ada", 36];
    const object = { key: "value", nested: { a: 3.14, b: 0xff } } satisfies Record<string, unknown>;
    const regex = /^[a-z]+$/gi;
    let result: unknown = null;

    try {
      result = await readFile(input!, "utf-8");
      for (const item of numbers) if (item > 2 && typeof result === "string") continue;
    } catch (error: unknown) {
      if (error instanceof Error) throw new TypeError(error.message);
    } finally {
      console.log(tuple, object, regex, result as string);
    }

    switch (numbers.length) {
      case 0:
        return null;
      default:
        return undefined;
    }
  }
}

export default Service;
export { Animal, square, type Speaker };
