module my_nft::nft {
    use sui::object::{Self, UID};
    use sui::tx_content::TxContext;
    use sui::transfer

    public struct NFT has key, store {
        id: UID,
        name: String,
        description: String,
        url: String,
    }

    public fun mint(name: String,description: String,url: String): NFT {
        NFT {
            id: object::new(ctx),
            name,
            description,
            url,
        }
    }

    public fun transfer_nft(nft: NFT,recipient: address) {
        transfer::transfer(nft, recipient)
    }
}