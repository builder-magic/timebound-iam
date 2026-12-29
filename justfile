# Fail fast if this machine keeps build caches on an external SSD (~/workspace2) that isn't mounted.
_ssd := `[ ! -L ~/workspace2 ] || [ -d ~/workspace2/ ] || { echo "ERROR: SanDisk4TB SSD is not connected or is locked. Plug it in, unlock it, and retry." >&2; exit 1; }`

# Default recipe
default: build

# Build the binary
build:
    @mkdir -p bin
    @go build -o bin/timebound-iam .

# Run all tests
test:
    @go test -v -count=1 ./...

# Run all tests with the race detector
test-race:
    @go test -v -race -count=1 ./...

# Run tests with coverage
cover:
    @go test -coverprofile=coverage.out ./...
    @go tool cover -func=coverage.out

# Format code
fmt:
    @gofmt -w .
    @goimports -w .

# Lint
vet:
    @go vet ./...

# Clean build artifacts
clean:
    @rm -rf bin coverage.out
