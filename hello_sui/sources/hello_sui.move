module 0x0::hello_sui {

    use std::string;
    use sui::tx_context::TxContext;
    use sui::object::{Self, UID};
    use sui::transfer;

    /// A simple object with a message
    public struct Hello has key, store {
        id: UID,
        message: string::String,
    }

    /// Creates a new `Hello` object with the message "Hello, Sui Move!"
    public entry fun create_hello(ctx: &mut TxContext) {
        let hello = Hello {
            id: object::new(ctx),
            message: string::utf8(b"Hello, Sui Move!"),
        };
        transfer::share_object(hello);
    }

    /// Reads the message inside a Hello object
    public fun read_message(hello: &Hello): &string::String {
        &hello.message
    }
}
