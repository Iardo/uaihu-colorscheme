// comment
/// Doc comment
/* block comment */
module example::token {
    use std::string::{Self, String};
    use std::vector;
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};

    const MAX_COUNT: u64 = 10;
    const E_NOT_OWNER: u64 = 0x1;
    const GREETING: vector<u8> = b"Hello, world";

    /// A coin that can be stored and transferred.
    struct Coin has key, store {
        id: UID,
        value: u64,
        name: String,
    }

    struct Pair<T: copy + drop, phantom U> has copy, drop {
        first: T,
        second: u8,
    }

    struct AdminCap has key { id: UID }

    public fun square(value: u64): u64 {
        value * value
    }

    fun init(ctx: &mut TxContext) {
        let cap = AdminCap { id: object::new(ctx) };
        transfer::transfer(cap, tx_context::sender(ctx));
    }

    public entry fun mint(value: u64, recipient: address, ctx: &mut TxContext) {
        assert!(value <= MAX_COUNT, E_NOT_OWNER);
        let coin = Coin {
            id: object::new(ctx),
            value,
            name: string::utf8(b"Token"),
        };
        transfer::public_transfer(coin, recipient);
    }

    public fun total(coins: &vector<Coin>): u64 {
        let total = 0u64;
        let i = 0;
        let len = vector::length(coins);
        while (i < len) {
            let coin = vector::borrow(coins, i);
            if (coin.value > 2 && i != 0) {
                total = total + square(coin.value);
            } else if (coin.value == 0) {
                break
            };
            i = i + 1;
        };
        total
    }

    #[test]
    fun test_square() {
        assert!(square(3) == 9, 0);
        let _flag = true && !false || @0x1 == @0x2;
    }
}
