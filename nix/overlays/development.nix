final: _prev: {
  temporal-cli = final.callPackage ../packages/temporal-cli.nix { };

  # The pinned Rust toolchain that CI, the development shells and the upgrade
  # tooling build the bridge with. It needs `fenix.overlays.default`.
  # `toolchainOf` imports a fetched channel manifest, so it lives here rather
  # than in `overlays.native`, whose consumers then avoid that
  # import-from-derivation.
  temporal-bridge-rust-toolchain = final.fenix.toolchainOf {
    channel = "stable";
    date = "2025-11-10";
    sha256 = "sha256-SDu4snEWjuZU475PERvu+iO50Mi39KVjqCeJeNvpguU=";
  };
}
