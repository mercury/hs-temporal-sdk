final: _prev:
let
  # The bridge builds with the `rustc` and `cargo` of
  # `temporal-bridge-rust-toolchain` when the package set has one, and with
  # the package set's own otherwise.
  temporalBridgeDrvs = final.callPackage ../packages/temporal-bridge.nix {
    inherit (final.temporal-bridge-rust-toolchain or final) rustc cargo;
  };
in
{
  temporal-test-server = final.callPackage ../packages/temporal-test-server.nix { };
  inherit (temporalBridgeDrvs)
    temporal_bridge
    temporal-sdk-core-src
    ;
}
