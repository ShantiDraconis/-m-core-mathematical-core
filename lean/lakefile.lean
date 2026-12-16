import Lake
open Lake DSL

package «mcoreKernel» where
  leanOptions := #[⟨`autoImplicit, false⟩]

-- M-Core atk-kernel, pinned. It brings its own Mathlib (56a0058) and the external RH proof
-- (lsernau/grh-lean@72fead1). Modules are imported by reference, never copied.
require ATK from git
  "https://github.com/ShantiDraconis/M-Core" @ "d8e59bee3c422e92b34b25c42467f5958f48b2e2" / "atk-kernel"

@[default_target]
lean_lib «MCoreKernel» where
