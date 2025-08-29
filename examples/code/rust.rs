#![allow(unused)]
// comment
/// Doc comment
//! Inner doc comment
use std::collections::HashMap;
use std::fmt::{self, Display};

const MAX_COUNT: usize = 10;
static GREETING: &str = "Hello, \"world\"";

#[derive(Debug, Clone, PartialEq)]
enum Color {
    Red,
    Custom(u8, u8, u8),
}

struct Animal<'a> {
    name: &'a str,
    age: u32,
}

trait Speaker {
    fn speak(&self) -> String;
}

impl<'a> Speaker for Animal<'a> {
    fn speak(&self) -> String {
        format!("{} says hello {}", self.name, self.age)
    }
}

impl Display for Color {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{:?}", self)
    }
}

macro_rules! square {
    ($value:expr) => { $value * $value };
}

fn divide<T: Into<f64>>(a: T, b: f64) -> Result<f64, String> {
    if b == 0.0 {
        return Err(String::from("division by zero"));
    }
    Ok(a.into() / b)
}

async fn fetch(url: &str) -> Option<Vec<u8>> {
    None
}

fn main() {
    let mut name = String::new();
    let raw = r#"raw "string""#;
    let letter = 'a';
    let byte = b'a';
    let ratio = 3.14e-2_f64;
    let hex = 0xFF_u8;
    let numbers: Vec<i32> = vec![1, 2, 3, 4];
    let mut map: HashMap<&str, i32> = HashMap::new();
    let animal = Animal { name: "Rex", age: 3 };
    let closure = |x: i32| -> i32 { x * 2 };

    map.insert("key", square!(5));
    std::io::stdin().read_line(&mut name).expect("Didn't receive input");

    for (index, item) in numbers.iter().enumerate() {
        if *item > 2 && index != 0 {
            continue;
        } else if let Some(value) = map.get("key") {
            println!("{} {}", value, closure(*item));
        }
    }

    match divide(1, 0.0) {
        Ok(value) if value > 0.0 => println!("{value}"),
        Err(error) => eprintln!("{}", error),
        _ => (),
    }

    let result = loop { break 29; };
    while let Some(_) = numbers.first() { break; }
    unsafe { let pointer = &result as *const i32; }
    println!("{} {} {}", animal.speak(), raw, GREETING);
}
