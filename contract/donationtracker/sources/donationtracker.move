// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Donation Tracker Contract
/// A shared object for managing donationtracker.
/// Rules:
/// - anyone can create and share a donationtracker
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module donationtracker::contract {
  /// A shared donationtracker object.
  public struct Donationtracker has key {
    id: UID,
    owner: address,
    donation_count: u64
  }

  /// Create and share a Donationtracker object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Donationtracker {
      id: object::new(ctx),
      owner: ctx.sender(),
      donation_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_donation(manager: &mut Donationtracker, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.donation_count = manager.donation_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_donation(manager: &mut Donationtracker, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.donation_count > 0, 1);
    manager.donation_count = manager.donation_count - 1;
  }

  /// Get count
  public fun get_donation_count(manager: &Donationtracker): u64 {
    manager.donation_count
  }
}
