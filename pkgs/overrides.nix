{ pkgsUnstable, pkgsMaster }:

final: prev: {
  inherit (pkgsUnstable)
    intellij-idea
    llama-cpp
    ;
}
