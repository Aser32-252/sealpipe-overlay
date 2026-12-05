EAPI=8

inherit git-r3 systemd

DESCRIPTION="Go implementation of the SealPipe multi-hop proxy and L3 TUN gateway"
HOMEPAGE="https://github.com/Aser32-252/sealpipe-go"

EGIT_REPO_URI="https://github.com/Aser32-252/sealpipe-go.git"
EGIT_COMMIT="47333b73418d7d79badfa641a541d92948ab96e7"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="amd64 arm64"

BDEPEND=">=dev-lang/go-1.22"

src_compile() {
    export CGO_ENABLED=0
    export GOTOOLCHAIN=local
    export GOPROXY=off
    export GOFLAGS="-v"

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

    keepdir /etc/sealpipe
    insinto /etc/sealpipe
    newins examples/proxy.jsonc proxy.jsonc.example
    newins examples/exit.jsonc exit.jsonc.example
    newins examples/client.jsonc client.jsonc.example

    systemd_dounit systemd/sealpipe-proxy@.service

    insinto "/usr/share/doc/${PF}/examples"
    doins examples/*.jsonc
}
