module my_nft::nft {

    use std::string::String;

    public struct NFT has key, store {
        id: UID,
        name: String,
        description: String,
        url: String,
    }

    public fun mint(
        name: String,
        description: String,
        url: String,
        ctx: &mut TxContext
    ): NFT {
        NFT {
            id: object::new(ctx),
            name,
            description,
            url,
        }
    }

    public fun transfer_nft(nft: NFT, recipient: address) {
        transfer::transfer(nft, recipient)
    }
}

