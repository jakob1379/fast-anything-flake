{
  lib,
  rustPlatform,
  fetchFromGitHub,
  versionCheckHook,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "fast-anything";
  version = "0.9.2";

  src = fetchFromGitHub {
    owner = "EL4CTEO";
    repo = "fast-anything";
    tag = "v${finalAttrs.version}";
    hash = "sha256-rHQfBxddgu8N+XG/T8egAFDFa5OCsykH+uZeH/H53l0=";
  };

  cargoHash = "sha256-EtCvEi/tfrvAeurG7K01LxX3Q4UKRjVqoCRIlmbq71o=";

  # nixpkgs' check hook exports CARGO_BUILD_TARGET, so the nested `cargo build` these tests run
  # writes to target/<triple>/release instead of the target/release they copy from.
  checkFlags = map (t: "--skip=cfamily::tests::${t}") [
    "c_values_reach_the_port_as_typed_and_come_back_exact"
    "nan_and_infinity_reach_the_c_app_as_they_are"
    "nan_and_infinity_reach_the_cpp_app_as_they_are"
    "too_cheap_to_time_stays_off_and_microseconds_get_switched_on"
    "verify_times_the_call_the_c_app_makes"
  ];

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = {
    description = "Find the slow 5% of your app, have your coding agent rewrite just that in Rust, and prove it still behaves the same";
    homepage = "https://github.com/EL4CTEO/fast-anything";
    changelog = "https://github.com/EL4CTEO/fast-anything/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mit;
    mainProgram = "fast-anything";
    platforms = lib.platforms.unix;
  };
})
