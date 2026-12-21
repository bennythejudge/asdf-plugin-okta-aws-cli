#!/usr/bin/env bats

setup() {
  UTILS="${BATS_TEST_DIRNAME}/../lib/utils.bash"
}

@test "sort_versions orders releases numerically, not lexically" {
  run bash -c "source '$UTILS'; printf '%s\n' 1.10.0 1.2.0 0.9.0 2.6.0 1.2.10 0.2.1 | sort_versions"
  [ "$status" -eq 0 ]
  expected=$'0.2.1\n0.9.0\n1.2.0\n1.2.10\n1.10.0\n2.6.0'
  [ "$output" = "$expected" ]
}

@test "list_github_tags strips the refs/tags/ prefix and leading v" {
  run bash -c "
    git() {
      cat <<'EOF'
abc111	refs/tags/v0.2.1
abc222	refs/tags/v1.0.0
abc333	refs/tags/v2.6.0
EOF
    }
    source '$UTILS'
    list_github_tags
  "
  [ "$status" -eq 0 ]
  expected=$'0.2.1\n1.0.0\n2.6.0'
  [ "$output" = "$expected" ]
}

@test "release_os_arch keeps native uname casing for pre-0.3.0 releases" {
  run bash -c "
    uname() { case \"\$1\" in -s) echo Darwin ;; -m) echo x86_64 ;; esac; }
    source '$UTILS'
    release_os_arch 0.2.1
  "
  [ "$status" -eq 0 ]
  [ "$output" = "Darwin x86_64" ]
}

@test "release_os_arch lowercases darwin and maps x86_64 to amd64 from 0.3.0 onward" {
  run bash -c "
    uname() { case \"\$1\" in -s) echo Darwin ;; -m) echo x86_64 ;; esac; }
    source '$UTILS'
    release_os_arch 0.3.0
  "
  [ "$status" -eq 0 ]
  [ "$output" = "darwin amd64" ]
}

@test "release_os_arch lowercases linux and leaves arm64 unchanged from 0.3.0 onward" {
  run bash -c "
    uname() { case \"\$1\" in -s) echo Linux ;; -m) echo arm64 ;; esac; }
    source '$UTILS'
    release_os_arch 2.6.0
  "
  [ "$status" -eq 0 ]
  [ "$output" = "linux arm64" ]
}

@test "release_os_arch handles current releases on Apple Silicon" {
  run bash -c "
    uname() { case \"\$1\" in -s) echo Darwin ;; -m) echo arm64 ;; esac; }
    source '$UTILS'
    release_os_arch 2.6.0
  "
  [ "$status" -eq 0 ]
  [ "$output" = "darwin arm64" ]
}

@test "verify_checksum accepts a file whose SHA-256 matches checksums.txt" {
  printf 'payload' >"$BATS_TEST_TMPDIR/a.tar.gz"
  run bash -c "
    source '$UTILS'
    sum=\$(sha256_of '$BATS_TEST_TMPDIR/a.tar.gz')
    verify_checksum '$BATS_TEST_TMPDIR/a.tar.gz' asset.tar.gz \"deadbeef  other.tar.gz
\$sum  asset.tar.gz\"
  "
  [ "$status" -eq 0 ]
  [ -f "$BATS_TEST_TMPDIR/a.tar.gz" ]
}

@test "verify_checksum fails and removes the file on mismatch" {
  printf 'tampered' >"$BATS_TEST_TMPDIR/a.tar.gz"
  run bash -c "
    source '$UTILS'
    verify_checksum '$BATS_TEST_TMPDIR/a.tar.gz' asset.tar.gz 'deadbeef  asset.tar.gz'
  "
  [ "$status" -eq 1 ]
  [[ "$output" == *"Checksum mismatch for asset.tar.gz"* ]]
  [ ! -e "$BATS_TEST_TMPDIR/a.tar.gz" ]
}

@test "verify_checksum fails when the asset has no entry in checksums.txt" {
  printf 'payload' >"$BATS_TEST_TMPDIR/a.tar.gz"
  run bash -c "
    source '$UTILS'
    verify_checksum '$BATS_TEST_TMPDIR/a.tar.gz' asset.tar.gz 'deadbeef  other.tar.gz'
  "
  [ "$status" -eq 1 ]
  [[ "$output" == *"No checksum found for asset.tar.gz"* ]]
}

# Stub curl: serve $CHECKSUMS for checksums.txt, write 'payload' for the asset.
curl_stub='
  curl() {
    local out="" url="${@: -1}"
    while [ $# -gt 0 ]; do [ "$1" = "-o" ] && out="$2"; shift; done
    case "$url" in
      */checksums.txt) printf "%s\n" "$CHECKSUMS" ;;
      *) echo "$url" >"$BATS_TEST_TMPDIR/asset_url"; printf payload >"$out" ;;
    esac
  }
  uname() { case "$1" in -s) echo Linux ;; -m) echo x86_64 ;; esac; }
'

@test "download_release verifies the downloaded asset against the release checksums" {
  sum=$(printf payload | { sha256sum 2>/dev/null || shasum -a 256; } | awk '{print $1}')
  run env CHECKSUMS="$sum  okta-aws-cli_2.6.0_linux_amd64.tar.gz" BATS_TEST_TMPDIR="$BATS_TEST_TMPDIR" bash -c "
    $curl_stub
    source '$UTILS'
    download_release 2.6.0 '$BATS_TEST_TMPDIR/out.tar.gz'
  "
  [ "$status" -eq 0 ]
  [[ "$output" == *"Checksum verified for okta-aws-cli_2.6.0_linux_amd64.tar.gz"* ]]
  [ "$(cat "$BATS_TEST_TMPDIR/asset_url")" = "https://github.com/okta/okta-aws-cli/releases/download/v2.6.0/okta-aws-cli_2.6.0_linux_amd64.tar.gz" ]
}

@test "download_release fails when the downloaded asset does not match" {
  run env CHECKSUMS="deadbeef  okta-aws-cli_2.6.0_linux_amd64.tar.gz" BATS_TEST_TMPDIR="$BATS_TEST_TMPDIR" bash -c "
    $curl_stub
    source '$UTILS'
    download_release 2.6.0 '$BATS_TEST_TMPDIR/out.tar.gz'
  "
  [ "$status" -eq 1 ]
  [[ "$output" == *"Checksum mismatch"* ]]
  [ ! -e "$BATS_TEST_TMPDIR/out.tar.gz" ]
}
