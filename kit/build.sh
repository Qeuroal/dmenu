#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C
shopt -s nullglob

patches=(patch/*.diff)
inputs=$(
    sha256sum Makefile kit/build.sh
    find src patch -type f -print0 | LC_ALL=C sort -z | xargs -0 sha256sum
)
if [[ -L build || (-e build && ! -f build/.dmenu-inputs) ]]; then
    echo 'Refusing to replace an unmanaged dmenu build directory.' >&2
    exit 1
fi
if [[ -f build/.dmenu-inputs && $(<build/.dmenu-inputs) == "$inputs" ]]; then
    exit 0
fi

stage=$(mktemp -d .dmenu-build.XXXXXXXX)
trap 'rm -rf -- "$stage"' EXIT
cp -p src/{Makefile,LICENSE,README,config.mk,config.def.h,arg.h,drw.h,util.h,dmenu_path,dmenu_run} \
    src/*.c src/*.1 "$stage/"
for file in "${patches[@]}"; do
    if ! patch --batch --forward --no-backup-if-mismatch -d "$stage" < "$file"; then
        echo "Failed to apply $file" >&2
        exit 1
    fi
done
printf '%s\n' "$inputs" > "$stage/.dmenu-inputs"
if [[ -d build ]]; then
    rm -rf -- build
fi
mv -T "$stage" build
