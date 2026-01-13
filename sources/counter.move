module secure_counter::counter {
    const E_NOT_OWNER: u64 = 0;

    /// Shared counter object owned by a single address.
    public struct Counter has key {
        id: sui::object::UID,
        owner: address,
        value: u64,
    }

    /// Create and share a new counter owned by the sender.
    public fun create_counter(context: &mut sui::tx_context::TxContext) {
        let creator = sui::tx_context::sender(context);

        let new_counter = Counter {
            id: sui::object::new(context),
            owner: creator,
            value: 0,
        };

        sui::transfer::share_object(new_counter);
    }

    /// Increment the counter; only the owner may perform this action.
    public fun increment(counter_obj: &mut Counter, context: &mut sui::tx_context::TxContext) {
        let requester = sui::tx_context::sender(context);
        assert!(requester == counter_obj.owner, E_NOT_OWNER);

        counter_obj.value = counter_obj.value + 1;
    }

    /// Read the current counter value.
    public fun value(counter_obj: &Counter): u64 {
        counter_obj.value
    }
}
