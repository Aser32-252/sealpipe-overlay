EAPI=8

inherit git-r3

DESCRIPTION="Go implementation of the SealPipe multi-hop proxy and L3 TUN gateway"
HOMEPAGE="https://github.com/Aser32-252/sealpipe-go"

EGIT_REPO_URI="https://github.com/Aser32-252/sealpipe-go.git"
EGIT_COMMIT="b43ba44d0765b3266bda566e02d069e190cb581d"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="amd64 arm64"

BDEPEND=">=dev-lang/go-1.22"

src_compile() {
    export CGO_ENABLED=0
    export GOTOOLCHAIN=local
    export GOPROXY=off

    go build \
        -trimpath \
        -buildvcs=false \
        -ldflags="-s -w" \
        -o sealpipe-proxy \
        ./cmd/sealpipe-proxy || die "go build failed"
}

src_test() {
    export CGO_ENABLED=0
    export GOTOOLCHAIN=local
    export GOPROXY=off

    go test -count=1 ./... || die "go tests failed"
}

src_install() {
    dobin sealpipe-proxy
    dodoc README.md

    insinto "/usr/share/doc/${PF}/examples"
    doins examples/*.jsonc

    insinto "/usr/share/licenses/${PN}"
    doins LICENSE
}
