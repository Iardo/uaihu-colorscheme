// comment
# comment
/* block comment */
local MAX_COUNT = 10;
local lib = import 'lib/helpers.libsonnet';
local raw = importstr 'file.txt';

local square(value) = value * value;

local Person(name, age=0) = {
  name: name,
  age: age,
  greeting: 'Hello, %s!' % name,
  [if age > 18 then 'adult']: true,
  ['key_' + name]:: 'hidden',
  tags:: ['a', 'b'],
  local this = self,
  summary: '%s (%d)' % [this.name, this.age],
};

local base = { enabled: true, ratio: 3.14e-2, hex: 0xFF };

base + {
  people: [Person('Ada', 36), Person('Linus', 54) { extra:: null }],
  squares: [square(n) for n in std.range(1, MAX_COUNT) if n % 2 == 0],
  lookup: { [name]: std.length(name) for name in ['a', 'bb'] },
  text: |||
    multi-line
    text block
  |||,
  verbatim: @'C:\path "quoted"',
  conditional: if std.length(raw) > 0 && !self.enabled then 'yes' else error 'no',
  super_value: super.enabled,
  asserted: assert self.enabled : 'must be enabled'; 1,
  sum: std.foldl(function(acc, v) acc + v, [1, 2, 3], 0),
}
