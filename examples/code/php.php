<?php
// comment
# comment
/** Docblock comment. @param string $name */
declare(strict_types=1);

namespace Example\App;

use InvalidArgumentException;
use Example\Contracts\{Speaker, Walker};

const MAX_COUNT = 10;

enum Color: string
{
    case Red = 'red';
    case Green = 'green';
}

interface Greeter
{
    public function greet(string $name): string;
}

trait Counts
{
    private int $count = 0;
}

abstract class Animal implements Greeter
{
    use Counts;

    public const KIND = 'animal';

    public function __construct(
        protected readonly string $name,
        private ?int $age = null,
    ) {}

    abstract public function speak(): string;

    public function greet(string $name): string
    {
        return "Hello, {$name}! I am {$this->name} $this->count";
    }

    public static function create(string ...$args): static
    {
        return new static(...$args);
    }
}

final class Dog extends Animal
{
    #[\Override]
    public function speak(): string
    {
        return sprintf('%s says woof', $this->name);
    }
}

function square(int|float $value): int|float
{
    return $value ** 2;
}

$animal = new Dog('Rex', age: 3);
$numbers = [1, 2, 3, 4];
$map = ['key' => 'value', 'other' => 2.5];
$evens = array_filter($numbers, fn(int $n): bool => $n % 2 === 0);
$text = 'single $quoted';
$heredoc = <<<EOT
Hello, {$map['key']}
EOT;

foreach ($numbers as $index => $item) {
    if ($item > 2 && $animal instanceof Animal) {
        continue;
    } elseif ($item === 3 || $text !== null) {
        break;
    }
}

try {
    echo match (true) { count($evens) > 1 => 'many', default => 'few' };
    throw new InvalidArgumentException('bad');
} catch (InvalidArgumentException | RuntimeException $e) {
    echo $e->getMessage();
} finally {
    echo PHP_EOL, M_PI, true, null;
}
?>
<p><?= htmlspecialchars($text) ?></p>
