P=rocketmq-observability
cargo --version
cargo test -q -p $P --no-default-features --doc MetricAttributes::with 2>&1 | tail -6
cargo test -q -p $P --no-default-features --features otel-metrics --doc MetricAttributes::with 2>&1 | tail -6
cargo test -q -p $P --features otel-metrics --lib with_appends_string_attributes_in_order 2>&1 | tail -6
cargo doc -q -p $P --lib --no-deps 2>&1 | tail -4
cargo fmt -p $P -- --check && echo "fmt ok"
git diff --check HEAD~1 && echo "diff ok"
