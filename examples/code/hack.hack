<?hh // strict
// comment
/* block comment */
namespace Example;

use namespace HH\Lib\{C, Str, Vec};

const int MAX_COUNT = 10;

enum Color: string as string {
  RED = 'red';
  GREEN = 'green';
}

interface Speaker {
  public function speak(): string;
}

abstract class Animal implements Speaker {
  public function __construct(
    protected string $name,
    private int $age = 0,
  ) {}

  <<__Override>>
  public function speak(): string {
    return Str\format('%s says hello', $this->name);
  }
}

final class Dog extends Animal {
  public static function create(string $name): this {
    return new Dog($name);
  }
}

function square(int $value): int {
  return $value * $value;
}

async function fetch_value(?string $input): Awaitable<int> {
  $numbers = vec[1, 2, 3, 4];
  $map = dict['key' => 1, 'other' => 2];
  $set = keyset['a', 'b'];
  $shape = shape('name' => 'Ada', 'age' => 36);
  $evens = Vec\filter($numbers, $n ==> $n % 2 === 0);
  $text = "Value: {$numbers[0]} \n";
  $raw = 'single $quoted';

  try {
    foreach ($evens as $index => $item) {
      if ($item > 2 && $input !== null) {
        continue;
      }
    }
    await \HH\Asio\usleep(1000);
  } catch (\Exception $e) {
    echo $e->getMessage();
  } finally {
    echo $text, $raw, 3.14;
  }
  return C\count($map);
}
