module bozsfidel::MyToken {
    use std::vector;
    use sui::balance;
    use sui::coin;
    use sui::tx_context;
    use sui::sui::SUI;

    // token structure
    public struct Token has drop, store {
        name: vector<u8>,
        symbol: vector<u8>,
        decimals: u8,
        total_supply: u64,
    }

    // mint function
    public fun init_token(
        name: vector<u8>,
        symbol: vector<u8>,
        decimals: u8,
        total_supply: u64,
        ctx: &mut tx_context::TxContext):
        coin::Coin<SUI> {
        let token_info = Token {
            name,
            symbol,
            decimals,
            total_supply
        };
        coin::mint(token_info, total_supply, ctx)
    }
}