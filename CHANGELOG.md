# Changelog

## 0.36.1 (2026-12-29)

Full Changelog: [v0.36.0...v0.36.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.36.0...v0.36.1)

### Bug Fixes

* **api:** send `Time` query params as ISO 8601 (`2026-01-02T03:04:05Z`), the format the API spec requires, instead of `2026-01-02 03:04:05 UTC`. This affects `date_from` and `date_to` on `inbox.list`, `outbox.list_received_documents` and `drafts.list`, and `received_from` and `received_to` on `mailbox.list` ([#105](https://github.com/e-invoice-be/e-invoice-rb/issues/105)) ([0ce9d4d](https://github.com/e-invoice-be/e-invoice-rb/commit/0ce9d4d9c5c52b89b5c29bfa359dc36bf86e776f))
* **api:** leave out query params that are explicitly `nil`, instead of sending an empty value such as `date_from=` ([#105](https://github.com/e-invoice-be/e-invoice-rb/issues/105)) ([0ce9d4d](https://github.com/e-invoice-be/e-invoice-rb/commit/0ce9d4d9c5c52b89b5c29bfa359dc36bf86e776f))

## 0.36.0 (2026-12-17)

Full Changelog: [v0.35.1...v0.36.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.35.1...v0.36.0)

### Features

* **api:** sync SDK with live OpenAPI spec: new `LookupErrorCode` enum and an `error_code` field next to `error` on the Peppol lookup models (`Certificate` and `LookupRetrieveResponse`'s `BusinessCard`, `DNSInfo`, `ServiceMetadata` and `ServiceMetadata::Endpoint`). Read it with `error_code`; the raw key `[:errorCode]` now returns `nil` ([#103](https://github.com/e-invoice-be/e-invoice-rb/issues/103)) ([b45242a](https://github.com/e-invoice-be/e-invoice-rb/commit/b45242ab47d1f42caa6e7b68a81cf1663f82387b))

## 0.35.1 (2026-11-24)

Full Changelog: [v0.35.0...v0.35.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.35.0...v0.35.1)

### Bug Fixes

* **api:** sync SDK with live OpenAPI spec: `DocumentsNumberPage` reads `pages` and `has_next_page`, so `auto_paging_each` stops after the last page instead of requesting extra empty pages ([#97](https://github.com/e-invoice-be/e-invoice-rb/issues/97)) ([b29c667](https://github.com/e-invoice-be/e-invoice-rb/commit/b29c667cdc559e26d5f88c65d681c4b1a94c91ae))

## 0.35.0 (2026-11-19)

Full Changelog: [v0.34.0...v0.35.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.34.0...v0.35.0)

### ⚠ BREAKING CHANGES

* Requests no longer send the `x-stainless-arch`, `x-stainless-lang`, `x-stainless-os`, `x-stainless-package-version`, `x-stainless-runtime`, `x-stainless-runtime-version`, `x-stainless-retry-count` and `x-stainless-timeout` headers. The `User-Agent` header stays. Retries work as before.
* Generated idempotency keys start with `e-invoice-ruby-retry-` instead of `stainless-ruby-retry-`. `EInvoiceAPI::Client` sends no idempotency header by default, so this only affects code that sets one.
* Removed `EInvoiceAPI::Internal::Util.arch`, `EInvoiceAPI::Internal::Util.os` and the `EInvoiceAPI::Internal::Transport::BaseClient::PLATFORM_HEADERS` constant, and the `send_retry_header:` keyword of `BaseClient#send_request`. They only served these headers.

### Features

* **api:** sync SDK with live OpenAPI spec: 1349 more `UnitOfMeasureCode` values, 26 more VAT exemption codes (`Vatex`), updated field descriptions ([#95](https://github.com/e-invoice-be/e-invoice-rb/issues/95)) ([5d02703](https://github.com/e-invoice-be/e-invoice-rb/commit/5d027039a57bf323d12e7808e62a468ccac0031e))

### Bug Fixes

* load on Ruby 3.4 without base64, check undeclared gem dependencies ([#91](https://github.com/e-invoice-be/e-invoice-rb/issues/91)) ([b874aa0](https://github.com/e-invoice-be/e-invoice-rb/commit/b874aa0dc75cd82ecb69c15a2a984136d402dcc2))
* show yard @option tags as option lists and keep brace types ([#90](https://github.com/e-invoice-be/e-invoice-rb/issues/90)) ([476ebe0](https://github.com/e-invoice-be/e-invoice-rb/commit/476ebe064821fc62e50892db4d1148285c25272b))

### Chores

* Remove the Stainless leftovers: the SDK is now maintained by e-invoice.be ([#92](https://github.com/e-invoice-be/e-invoice-rb/issues/92))

## 0.34.0 (2026-11-03)

Full Changelog: [v0.33.0...v0.34.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.33.0...v0.34.0)

### Features

* **api:** sync SDK with live OpenAPI spec ([#77](https://github.com/e-invoice-be/e-invoice-rb/issues/77)) ([c4a220b](https://github.com/e-invoice-be/e-invoice-rb/commit/c4a220b9729c0735f6b73b36fa66e5e6e5bf3e2b))

## 0.33.0 (2026-07-18)

Full Changelog: [v0.32.0...v0.33.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.32.0...v0.33.0)

### Features

* **stlc:** configurable CI runner and private-production-repo support in workflow templates ([1635ea6](https://github.com/e-invoice-be/e-invoice-rb/commit/1635ea68fd31813091e7a69e07d3ae4360867d1c))

## 0.32.0 (2026-07-17)

Full Changelog: [v0.31.1...v0.32.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.31.1...v0.32.0)

### Features

* **api:** api update ([00dfda9](https://github.com/e-invoice-be/e-invoice-rb/commit/00dfda9f497707ca78b523adc9d88a7d14b0d9ca))


### Chores

* **internal:** bound formatter parallelism to CPU count ([bf2d22e](https://github.com/e-invoice-be/e-invoice-rb/commit/bf2d22e4087b1e4bff36d73e44d7b4d54a32924d))

## 0.31.1 (2026-06-17)

Full Changelog: [v0.31.0...v0.31.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.31.0...v0.31.1)

### Bug Fixes

* **client:** send content-type header for requests with an omitted optional body ([3e19758](https://github.com/e-invoice-be/e-invoice-rb/commit/3e19758ffc22a9ea8f7d413b65ba12b4fab22104))

## 0.31.0 (2026-05-20)

Full Changelog: [v0.30.0...v0.31.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.30.0...v0.31.0)

### Features

* **api:** api update ([e573579](https://github.com/e-invoice-be/e-invoice-rb/commit/e573579bfb81de4e29cf6af00307030e013441b3))

## 0.30.0 (2026-05-20)

Full Changelog: [v0.29.0...v0.30.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.29.0...v0.30.0)

### Features

* **api:** api update ([f78359a](https://github.com/e-invoice-be/e-invoice-rb/commit/f78359a02579a27e3aa505319e8ad3b1da4b969a))

## 0.29.0 (2026-05-20)

Full Changelog: [v0.28.1...v0.29.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.28.1...v0.29.0)

### Features

* **api:** api update ([5559199](https://github.com/e-invoice-be/e-invoice-rb/commit/55591995e8bd0ad404943ace24cdb00a4c8a0c64))

## 0.28.1 (2026-05-14)

Full Changelog: [v0.28.0...v0.28.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.28.0...v0.28.1)

### Bug Fixes

* **client:** elide content type header on requests without body ([3926952](https://github.com/e-invoice-be/e-invoice-rb/commit/39269529ffcbb927db4a7669db3b62dafcc678a7))

## 0.28.0 (2026-04-28)

Full Changelog: [v0.27.0...v0.28.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.27.0...v0.28.0)

### Features

* support setting headers via env ([865c12c](https://github.com/e-invoice-be/e-invoice-rb/commit/865c12c7882702abf883e72f578295308850112e))


### Chores

* **internal:** more robust bootstrap script ([d6d46ed](https://github.com/e-invoice-be/e-invoice-rb/commit/d6d46ed3774c0a4a4eff971d81d7141c61843333))

## 0.27.0 (2026-04-09)

Full Changelog: [v0.26.4...v0.27.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.26.4...v0.27.0)

### Features

* **api:** api update ([cce625e](https://github.com/e-invoice-be/e-invoice-rb/commit/cce625e688607b6e42b33cc380d7868eabf5da2f))

## 0.26.4 (2026-04-09)

Full Changelog: [v0.26.3...v0.26.4](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.26.3...v0.26.4)

### Bug Fixes

* multipart encoding for file arrays ([77874cb](https://github.com/e-invoice-be/e-invoice-rb/commit/77874cb9a28df936f4e019d601874c8f15108349))

## 0.26.3 (2026-04-01)

Full Changelog: [v0.26.2...v0.26.3](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.26.2...v0.26.3)

### Bug Fixes

* align path encoding with RFC 3986 section 3.3 ([8e0aa33](https://github.com/e-invoice-be/e-invoice-rb/commit/8e0aa333af64b16c5c5de9092f810696beda0bd4))

## 0.26.2 (2026-04-01)

Full Changelog: [v0.26.1...v0.26.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.26.1...v0.26.2)

### Bug Fixes

* variable name typo ([bffa1d2](https://github.com/e-invoice-be/e-invoice-rb/commit/bffa1d200bdcf96cab9fe76c302d519bdfbaa103))


### Chores

* **ci:** support opting out of skipping builds on metadata-only commits ([1e7dc7f](https://github.com/e-invoice-be/e-invoice-rb/commit/1e7dc7fab78fb7aa5e3b878514a51de56487c54d))

## 0.26.1 (2026-03-27)

Full Changelog: [v0.26.0...v0.26.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.26.0...v0.26.1)

### Bug Fixes

* **internal:** correct multipart form field name encoding ([4bed606](https://github.com/e-invoice-be/e-invoice-rb/commit/4bed6066b55c0a5fbf4ab0b7e2d4474b9582f6db))


### Chores

* **ci:** skip lint on metadata-only changes ([48d14ce](https://github.com/e-invoice-be/e-invoice-rb/commit/48d14ce95a45fc34315479de40bbfe83962fb8d3))
* **internal:** tweak CI branches ([8687e8d](https://github.com/e-invoice-be/e-invoice-rb/commit/8687e8d5e308562c7adef99a0331d1d3206bab0b))
* **internal:** update gitignore ([342e355](https://github.com/e-invoice-be/e-invoice-rb/commit/342e355df5e8608456ddc7d1c6ab3b94a11b7cc1))

## 0.26.0 (2026-03-09)

Full Changelog: [v0.25.0...v0.26.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.25.0...v0.26.0)

### Features

* **api:** api update ([c5bd692](https://github.com/e-invoice-be/e-invoice-rb/commit/c5bd6924ff66c6733b751e6145ba325f62175931))

## 0.25.0 (2026-03-09)

Full Changelog: [v0.24.1...v0.25.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.24.1...v0.25.0)

### Features

* **api:** api update ([1ddf3a7](https://github.com/e-invoice-be/e-invoice-rb/commit/1ddf3a7ff1a45ec8bf41330acda0fd423e106ae4))


### Chores

* **ci:** add build step ([b48f5ff](https://github.com/e-invoice-be/e-invoice-rb/commit/b48f5fffbbf62a14f99c8773657e7290de5cc3b8))
* **ci:** skip uploading artifacts on stainless-internal branches ([24d4e8b](https://github.com/e-invoice-be/e-invoice-rb/commit/24d4e8b599b40467668c0b2546316f56da852a24))
* **internal:** codegen related update ([413ebdf](https://github.com/e-invoice-be/e-invoice-rb/commit/413ebdf6f0651dc190507f8dac2f0613cbc577e4))
* **internal:** codegen related update ([90aacdf](https://github.com/e-invoice-be/e-invoice-rb/commit/90aacdf2d72161fd78bed080d67362d317e262d0))
* update placeholder string ([ba061b0](https://github.com/e-invoice-be/e-invoice-rb/commit/ba061b082989675ed4c4dbcf79e3c6fc429ba7cd))

## 0.24.1 (2026-02-27)

Full Changelog: [v0.24.0...v0.24.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.24.0...v0.24.1)

### Bug Fixes

* properly mock time in ruby ci tests ([52ec541](https://github.com/e-invoice-be/e-invoice-rb/commit/52ec541253abb91ffc061779a8f7023d542414b2))


### Chores

* **internal:** remove mock server code ([b32ab61](https://github.com/e-invoice-be/e-invoice-rb/commit/b32ab61227d3ebcd872f1ac9c5860628538d81a4))
* update mock server docs ([bfae676](https://github.com/e-invoice-be/e-invoice-rb/commit/bfae6768aa2e0b22c35690209664a8973bc34077))

## 0.24.0 (2026-02-16)

Full Changelog: [v0.23.0...v0.24.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.23.0...v0.24.0)

### Features

* **api:** api update ([a1d8430](https://github.com/e-invoice-be/e-invoice-rb/commit/a1d84306d160fef5bdd5027df84267e3e59ae321))

## 0.23.0 (2026-02-13)

Full Changelog: [v0.22.0...v0.23.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.22.0...v0.23.0)

### Features

* **api:** api update ([8c75ea6](https://github.com/e-invoice-be/e-invoice-rb/commit/8c75ea61999635127206f2c1878a73315ea55841))

## 0.22.0 (2026-02-13)

Full Changelog: [v0.21.0...v0.22.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.21.0...v0.22.0)

### Features

* **api:** api update ([57478fb](https://github.com/e-invoice-be/e-invoice-rb/commit/57478fb22e37bd7300fb8d94d9471a8862d46371))

## 0.21.0 (2026-02-09)

Full Changelog: [v0.20.3...v0.21.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.20.3...v0.21.0)

### Features

* **api:** api update ([ce79dba](https://github.com/e-invoice-be/e-invoice-rb/commit/ce79dba27b692bb54257509c1d3cff3e25f5be43))

## 0.20.3 (2026-02-07)

Full Changelog: [v0.20.2...v0.20.3](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.20.2...v0.20.3)

### Bug Fixes

* **client:** loosen json header parsing ([805856a](https://github.com/e-invoice-be/e-invoice-rb/commit/805856a1550550708877d18d01e72d784a6f4382))


### Chores

* **docs:** remove www prefix ([0dced99](https://github.com/e-invoice-be/e-invoice-rb/commit/0dced99dad8386f2a9bb21787a791b76ecff6706))

## 0.20.2 (2026-02-03)

Full Changelog: [v0.20.1...v0.20.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.20.1...v0.20.2)

### Bug Fixes

* **client:** always add content-length to post body, even when empty ([1d87da9](https://github.com/e-invoice-be/e-invoice-rb/commit/1d87da9a9c84714770b15a7da19d9ad058b91bcd))

## 0.20.1 (2026-01-29)

Full Changelog: [v0.20.0...v0.20.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.20.0...v0.20.1)

### Bug Fixes

* **docs:** fix mcp installation instructions for remote servers ([31c98bc](https://github.com/e-invoice-be/e-invoice-rb/commit/31c98bc1d4a852942493173ba40edb026e1d2022))

## 0.20.0 (2026-01-22)

Full Changelog: [v0.19.0...v0.20.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.19.0...v0.20.0)

### Features

* **api:** api update ([dd13994](https://github.com/e-invoice-be/e-invoice-rb/commit/dd1399457b10747e8da4ce778945936aaa89f5e5))

## 0.19.0 (2026-01-21)

Full Changelog: [v0.18.0...v0.19.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.18.0...v0.19.0)

### Features

* **api:** api update ([e13b157](https://github.com/e-invoice-be/e-invoice-rb/commit/e13b1573fd82b2e32d7d84ce58c69ba8d3f4b9d4))
* **api:** api update ([e27532c](https://github.com/e-invoice-be/e-invoice-rb/commit/e27532c3b1c99ac96ef8980b82a0eb53956a3b63))
* **api:** api update ([10b99ad](https://github.com/e-invoice-be/e-invoice-rb/commit/10b99adc5b8185d4fa8635ce62a08e911036d055))

## 0.18.0 (2026-01-19)

Full Changelog: [v0.17.0...v0.18.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.17.0...v0.18.0)

### Features

* **api:** api update ([6d3ef3b](https://github.com/e-invoice-be/e-invoice-rb/commit/6d3ef3b773cf13e36e20cef0008ad3dc75d36cfb))


### Chores

* **internal:** update `actions/checkout` version ([7bb6612](https://github.com/e-invoice-be/e-invoice-rb/commit/7bb661210fda31d5e2cc09db4d02a82c1b62a97c))

## 0.17.0 (2026-01-15)

Full Changelog: [v0.16.2...v0.17.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.16.2...v0.17.0)

### Features

* **api:** api update ([98fcc82](https://github.com/e-invoice-be/e-invoice-rb/commit/98fcc8246c3284db794e81609d5ba755f3c219b7))


### Chores

* fix typo in descriptions ([8fcc06b](https://github.com/e-invoice-be/e-invoice-rb/commit/8fcc06b2c2513b0bace66a8cc022ebfb714f2c6a))
* **internal:** codegen related update ([54574e5](https://github.com/e-invoice-be/e-invoice-rb/commit/54574e575fdacf9430a8e1eaff3faced53cd4468))
* move `cgi` into dependencies for ruby 4 ([cd5cd05](https://github.com/e-invoice-be/e-invoice-rb/commit/cd5cd055aa0c36ff19de62fd9f22680de2243bac))


### Documentation

* prominently feature MCP server setup in root SDK readmes ([d7f0db5](https://github.com/e-invoice-be/e-invoice-rb/commit/d7f0db5aa3c51da11a8be1c3551281b47acd5b49))

## 0.16.2 (2025-12-19)

Full Changelog: [v0.16.1...v0.16.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.16.1...v0.16.2)

### Bug Fixes

* issue where json.parse errors when receiving HTTP 204 with nobody ([54c9e10](https://github.com/e-invoice-be/e-invoice-rb/commit/54c9e102d0dc79a9d37d21687675fcbe71b1a2c8))

## 0.16.1 (2025-12-17)

Full Changelog: [v0.16.0...v0.16.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.16.0...v0.16.1)

### Bug Fixes

* calling `break` out of streams should be instantaneous ([5b43b59](https://github.com/e-invoice-be/e-invoice-rb/commit/5b43b592fb1a63697ca274ba89b25c12d67083d5))

## 0.16.0 (2025-12-11)

Full Changelog: [v0.15.0...v0.16.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.15.0...v0.16.0)

### Features

* **api:** api update ([00c8500](https://github.com/e-invoice-be/e-invoice-rb/commit/00c8500d19f3a937e71e4d50fa387257f1a94fe0))


### Chores

* explicitly require "base64" gem ([3f44730](https://github.com/e-invoice-be/e-invoice-rb/commit/3f4473046beeea219a87f4d03f003c66410ba86c))

## 0.15.0 (2025-11-18)

Full Changelog: [v0.14.0...v0.15.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.14.0...v0.15.0)

### Features

* **api:** api update ([63a4434](https://github.com/e-invoice-be/e-invoice-rb/commit/63a44344752f9354a461795cb68398f0b0208c4d))

## 0.14.0 (2025-11-16)

Full Changelog: [v0.13.0...v0.14.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.13.0...v0.14.0)

### Features

* **api:** api update ([865df03](https://github.com/e-invoice-be/e-invoice-rb/commit/865df0361a2add108f9b47763666b3c8b822de6f))

## 0.13.0 (2025-11-14)

Full Changelog: [v0.12.0...v0.13.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.12.0...v0.13.0)

### Features

* **api:** api update ([6e82f54](https://github.com/e-invoice-be/e-invoice-rb/commit/6e82f5492fbc467157a7a0cf03eaa256b32caa92))

## 0.12.0 (2025-11-14)

Full Changelog: [v0.11.0...v0.12.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.11.0...v0.12.0)

### Features

* **api:** api update ([9fdde80](https://github.com/e-invoice-be/e-invoice-rb/commit/9fdde803109f66b3dd5601430345ab5334565650))
* **api:** api update ([b81b8e8](https://github.com/e-invoice-be/e-invoice-rb/commit/b81b8e8361d82229d444102e37eff951a8989e29))

## 0.11.0 (2025-11-06)

Full Changelog: [v0.10.1...v0.11.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.10.1...v0.11.0)

### Features

* **api:** api update ([13178d0](https://github.com/e-invoice-be/e-invoice-rb/commit/13178d0aaca3ad35381389d0cb44f69207952c8f))

## 0.10.1 (2025-11-05)

Full Changelog: [v0.10.0...v0.10.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.10.0...v0.10.1)

### Bug Fixes

* better thread safety via early initializing SSL store during HTTP client creation ([d085426](https://github.com/e-invoice-be/e-invoice-rb/commit/d08542612d127f1914ed20172441cfe64f4c2ba6))


### Chores

* bump dependency version and update sorbet types ([82b7467](https://github.com/e-invoice-be/e-invoice-rb/commit/82b74674056783e820aad541764b54808c3a80ce))

## 0.10.0 (2025-10-24)

Full Changelog: [v0.9.2...v0.10.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.9.2...v0.10.0)

### Features

* handle thread interrupts in the core HTTP client ([b750be8](https://github.com/e-invoice-be/e-invoice-rb/commit/b750be88c216cf4a73032b249684e0219942f3f7))

## 0.9.2 (2025-10-16)

Full Changelog: [v0.9.1...v0.9.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.9.1...v0.9.2)

### Bug Fixes

* absolutely qualified uris should always override the default ([cb73257](https://github.com/e-invoice-be/e-invoice-rb/commit/cb732572da1cc6675c2b2cd3a41029223feddf7f))

## 0.9.1 (2025-10-15)

Full Changelog: [v0.9.0...v0.9.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.9.0...v0.9.1)

### Bug Fixes

* should not reuse buffers for `IO.copy_stream` interop ([c7b6adb](https://github.com/e-invoice-be/e-invoice-rb/commit/c7b6adb0ee1e0d71d786215f580c95faa6ef2492))

## 0.9.0 (2025-10-09)

Full Changelog: [v0.8.0...v0.9.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.8.0...v0.9.0)

### Features

* **api:** api update ([f2d31c0](https://github.com/e-invoice-be/e-invoice-rb/commit/f2d31c08eebbcaf486f81c3d8071a2c3434bd626))


### Chores

* ignore linter error for tests having large collections ([1e4007f](https://github.com/e-invoice-be/e-invoice-rb/commit/1e4007f6f86a1a15bba07468fc920bccd4566f8b))

## 0.8.0 (2025-10-08)

Full Changelog: [v0.7.0...v0.8.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.7.0...v0.8.0)

### Features

* **api:** manual updates ([ee38fcc](https://github.com/e-invoice-be/e-invoice-rb/commit/ee38fcc6a7ba81d4a3bc3bc1620ae9cca923da3c))

## 0.7.0 (2025-10-08)

Full Changelog: [v0.6.0...v0.7.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.6.0...v0.7.0)

### Features

* **api:** api update ([a00123a](https://github.com/e-invoice-be/e-invoice-rb/commit/a00123a59662f350d1cc95ca75cb4966e38866b7))

## 0.6.0 (2025-10-08)

Full Changelog: [v0.5.3...v0.6.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.5.3...v0.6.0)

### Features

* **api:** api update ([b56a9ca](https://github.com/e-invoice-be/e-invoice-rb/commit/b56a9cabebecdac81550ed261bc05f4f5685bc1d))

## 0.5.3 (2025-10-01)

Full Changelog: [v0.5.2...v0.5.3](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.5.2...v0.5.3)

### Bug Fixes

* coroutine leaks from connection pool ([e3c2fbb](https://github.com/e-invoice-be/e-invoice-rb/commit/e3c2fbb823d70358893251e83f40f02ee0b1551b))

## 0.5.2 (2025-09-30)

Full Changelog: [v0.5.1...v0.5.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.5.1...v0.5.2)

### Bug Fixes

* always send `filename=...` for multipart requests where a file is expected ([e4ff666](https://github.com/e-invoice-be/e-invoice-rb/commit/e4ff6665e73982d21afb468a3b14dc9a4e9ac404))


### Chores

* allow fast-format to use bsd sed as well ([bfe57c8](https://github.com/e-invoice-be/e-invoice-rb/commit/bfe57c8ef9ccd2875fdf93180009f2f98fcdba7b))

## 0.5.1 (2025-09-27)

Full Changelog: [v0.5.0...v0.5.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.5.0...v0.5.1)

### Bug Fixes

* shorten multipart boundary sep to less than RFC specificed max length ([336fbe2](https://github.com/e-invoice-be/e-invoice-rb/commit/336fbe2d7932708e0ac0eb3d6f2d96bfa52cf165))


### Performance Improvements

* faster code formatting ([1180d4a](https://github.com/e-invoice-be/e-invoice-rb/commit/1180d4a4ebcca49f99aa860ecdb88ea312d25fb6))


### Chores

* **internal:** codegen related update ([c4a13d4](https://github.com/e-invoice-be/e-invoice-rb/commit/c4a13d47fa4210a2e0849a5b94a53d3fdc26e7d4))

## 0.5.0 (2025-09-23)

Full Changelog: [v0.4.0...v0.5.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.4.0...v0.5.0)

### Features

* **api:** api update ([34569bc](https://github.com/e-invoice-be/e-invoice-rb/commit/34569bc552219bee2c829c83f5f702c0bb07954f))
* expose response headers for both streams and errors ([060ee53](https://github.com/e-invoice-be/e-invoice-rb/commit/060ee535da0a4f4c7cc2ed22c88c05793ce48d79))


### Chores

* do not install brew dependencies in ./scripts/bootstrap by default ([7e7229e](https://github.com/e-invoice-be/e-invoice-rb/commit/7e7229e7d4296da7b82cd2d4d042e74a28a19aa9))

## 0.4.0 (2025-09-16)

Full Changelog: [v0.3.0...v0.4.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.3.0...v0.4.0)

### Features

* **api:** api update ([c79c3df](https://github.com/e-invoice-be/e-invoice-rb/commit/c79c3df2cc36e34fcda97c1d4a52bbe994c2e563))

## 0.3.0 (2025-09-02)

Full Changelog: [v0.2.7...v0.3.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.7...v0.3.0)

### Features

* **api:** api update ([851373b](https://github.com/e-invoice-be/e-invoice-rb/commit/851373bbd4e2e7d2ccf3610f553a4f482fdb8650))

## 0.2.7 (2025-08-25)

Full Changelog: [v0.2.6...v0.2.7](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.6...v0.2.7)

### Chores

* add json schema comment for rubocop.yml ([512e286](https://github.com/e-invoice-be/e-invoice-rb/commit/512e2862466d84559993cb4ee055f7844c3eceda))

## 0.2.6 (2025-08-20)

Full Changelog: [v0.2.5...v0.2.6](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.5...v0.2.6)

### Bug Fixes

* bump sorbet version and fix new type errors from the breaking change ([1ecacc2](https://github.com/e-invoice-be/e-invoice-rb/commit/1ecacc2376f4afd0bc8403e97b06e788a73b51ec))


### Chores

* **internal:** codegen related update ([990de02](https://github.com/e-invoice-be/e-invoice-rb/commit/990de02fea066ce8beb7a0b8648ff2f0cfd726e5))

## 0.2.5 (2025-08-10)

Full Changelog: [v0.2.4...v0.2.5](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.4...v0.2.5)

### Chores

* collect metadata from type DSL ([65e6d57](https://github.com/e-invoice-be/e-invoice-rb/commit/65e6d57250407fbd6e9db60bdd42c9ebed56d53f))
* **internal:** update comment in script ([576f84b](https://github.com/e-invoice-be/e-invoice-rb/commit/576f84bd8d42b7cb793bc4a27cfe5dec0a11bc91))
* update @stainless-api/prism-cli to v5.15.0 ([dbf02d8](https://github.com/e-invoice-be/e-invoice-rb/commit/dbf02d8bbfe18ea6a6dfb22d1affac4de7b56a29))

## 0.2.4 (2025-08-08)

Full Changelog: [v0.2.3...v0.2.4](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.3...v0.2.4)

### Features

* **api:** api update ([e4a4f0c](https://github.com/e-invoice-be/e-invoice-rb/commit/e4a4f0c4ed0bbbd6e48756b992c37dc84511d378))


### Chores

* **internal:** increase visibility of internal helper method ([ada75de](https://github.com/e-invoice-be/e-invoice-rb/commit/ada75de190ee5689ac623187ea89d917820beb8c))

## 0.2.3 (2025-07-29)

Full Changelog: [v0.2.2...v0.2.3](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.2...v0.2.3)

### Bug Fixes

* **internal:** ensure sorbet test always runs serially ([0930e8c](https://github.com/e-invoice-be/e-invoice-rb/commit/0930e8c448cb35499f1c7b3823d84de63c730370))

## 0.2.2 (2025-07-26)

Full Changelog: [v0.2.1...v0.2.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.1...v0.2.2)

### Chores

* **internal:** codegen related update ([470a04d](https://github.com/e-invoice-be/e-invoice-rb/commit/470a04dfb99edbbd65c59d0676fc4b36e0cffa38))
* update contribute.md ([1394279](https://github.com/e-invoice-be/e-invoice-rb/commit/13942799f64088b6eaa1f1990353135cfda80bab))

## 0.2.1 (2025-07-15)

Full Changelog: [v0.2.0...v0.2.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.2.0...v0.2.1)

### Chores

* **internal:** codegen related update ([7acdd04](https://github.com/e-invoice-be/e-invoice-rb/commit/7acdd048c3568d735c4909aa4c7c88fd73063881))

## 0.2.0 (2025-07-14)

Full Changelog: [v0.1.3...v0.2.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.3...v0.2.0)

### Features

* **api:** manual updates ([54948dd](https://github.com/e-invoice-be/e-invoice-rb/commit/54948dddae65c22153c2543e9ce60736cec1fb3f))


### Chores

* **internal:** version bump ([65b76f9](https://github.com/e-invoice-be/e-invoice-rb/commit/65b76f9bc4d9f337b9ee3ae8e12c93ed876fdbf0))

## 0.1.3 (2025-07-01)

Full Changelog: [v0.1.2...v0.1.3](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.2...v0.1.3)

### Chores

* **ci:** only run for pushes and fork pull requests ([3426465](https://github.com/e-invoice-be/e-invoice-rb/commit/34264655c03d80926f589bd4de11df9b3679a05d))
* **internal:** allow streams to also be unwrapped on a per-row basis ([af37243](https://github.com/e-invoice-be/e-invoice-rb/commit/af372437732d3edfb00e29bcca82b1b42ee70a94))
* **internal:** codegen related update ([8e9ab58](https://github.com/e-invoice-be/e-invoice-rb/commit/8e9ab5889454ca9b7e39ab3cbb2febbca9b44b84))

## 0.1.2 (2025-06-27)

Full Changelog: [v0.1.1...v0.1.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.1...v0.1.2)

### Bug Fixes

* **ci:** release-doctor — report correct token name ([62a9d81](https://github.com/e-invoice-be/e-invoice-rb/commit/62a9d8128e81a8a52586c8a2b86ecf9785274754))


### Chores

* **internal:** version bump ([6e0e8fb](https://github.com/e-invoice-be/e-invoice-rb/commit/6e0e8fbc03c06489388333fc53e143b27b163aa9))

## 0.1.1 (2025-06-26)

Full Changelog: [v0.1.0...v0.1.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0...v0.1.1)

### Chores

* **internal:** version bump ([462af44](https://github.com/e-invoice-be/e-invoice-rb/commit/462af44fed436b6e85a394f60d2b38b39aec823b))

## 0.1.0 (2025-06-26)

Full Changelog: [v0.1.0-alpha.14...v0.1.0](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.14...v0.1.0)

### Features

* **api:** api update ([59235a7](https://github.com/e-invoice-be/e-invoice-rb/commit/59235a7ed06f944f32417e68463c6d8aa978a491))
* **api:** manual updates ([1cfc184](https://github.com/e-invoice-be/e-invoice-rb/commit/1cfc1849dc90732bb3c8ed69379f225b190c786b))
* **api:** manual updates ([97f7302](https://github.com/e-invoice-be/e-invoice-rb/commit/97f7302fa0b148fca3ddc927c8f63c96fb67c823))


### Bug Fixes

* feat(api): manual updates ([525cddd](https://github.com/e-invoice-be/e-invoice-rb/commit/525cdddba92b5cea7642284792c36c79310f1f2a))
* feat(api): manual updates ([deefd7e](https://github.com/e-invoice-be/e-invoice-rb/commit/deefd7e47aa5a889a8c8fa439ed9ac042152d0db))
* issue where we cannot mutate arrays on base model derivatives ([2fc1884](https://github.com/e-invoice-be/e-invoice-rb/commit/2fc188404b9ff32a071a5beadc4fdf0da8b4d5f6))
* Update e_invoice_api.gemspec ([7b18d1a](https://github.com/e-invoice-be/e-invoice-rb/commit/7b18d1ab9bced264ec9786bc5828b24dba17e80c))


### Chores

* configure new SDK language ([3a0decc](https://github.com/e-invoice-be/e-invoice-rb/commit/3a0deccb4ae72d7e212264c4db4e1cc60582ae21))
* **internal:** codegen related update ([37da841](https://github.com/e-invoice-be/e-invoice-rb/commit/37da84171a83680f186c24bd56b8f35901c80881))
* **internal:** version bump ([964dc28](https://github.com/e-invoice-be/e-invoice-rb/commit/964dc28a103b486799cf253a6ec1394f7af6db6a))
* **internal:** version bump ([63ff339](https://github.com/e-invoice-be/e-invoice-rb/commit/63ff3393b7f683714a5214f6786a93af9f6ffce8))
* **internal:** version bump ([7a57069](https://github.com/e-invoice-be/e-invoice-rb/commit/7a57069956a4e76b7064f55661ea1160ab851a7e))
* **internal:** version bump ([e3aa97d](https://github.com/e-invoice-be/e-invoice-rb/commit/e3aa97d18e03151e2b63ee3075b2e31471f6c32c))
* **internal:** version bump ([ca2cefa](https://github.com/e-invoice-be/e-invoice-rb/commit/ca2cefacd7e5f73e2d132b98c6ecb61de893bcae))
* **internal:** version bump ([a303fc3](https://github.com/e-invoice-be/e-invoice-rb/commit/a303fc3b382a9a3dfb062d36ddb51a2576a9586d))
* **internal:** version bump ([dd999b1](https://github.com/e-invoice-be/e-invoice-rb/commit/dd999b16e5d1e2d432b06988e294e72c380d54ac))
* **internal:** version bump ([a56f408](https://github.com/e-invoice-be/e-invoice-rb/commit/a56f408220ef63e1064fa16b48a61cb7bd9759ed))
* **internal:** version bump ([3fcc8c2](https://github.com/e-invoice-be/e-invoice-rb/commit/3fcc8c2ac451ff124b0e064dc22207a138ca254b))
* **internal:** version bump ([6e89b42](https://github.com/e-invoice-be/e-invoice-rb/commit/6e89b4255d882486ca49aaaa175948d253c4e551))
* **internal:** version bump ([e058e23](https://github.com/e-invoice-be/e-invoice-rb/commit/e058e233d27cf29446c458a3abe3885e6ebedd6c))
* update SDK settings ([8d6a7fc](https://github.com/e-invoice-be/e-invoice-rb/commit/8d6a7fc3cb04e1d592d43a04864f4fe8340d40aa))


### Documentation

* Update README.md ([f2ab975](https://github.com/e-invoice-be/e-invoice-rb/commit/f2ab975d57c9556626f481766759173f9362a34d))

## 0.1.0-alpha.14 (2025-06-24)

Full Changelog: [v0.1.0-alpha.13...v0.1.0-alpha.14](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.13...v0.1.0-alpha.14)

### Chores

* **internal:** version bump ([63ff339](https://github.com/e-invoice-be/e-invoice-rb/commit/63ff3393b7f683714a5214f6786a93af9f6ffce8))

## 0.1.0-alpha.13 (2025-06-23)

Full Changelog: [v0.1.0-alpha.12...v0.1.0-alpha.13](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.12...v0.1.0-alpha.13)

### Chores

* **internal:** version bump ([7a57069](https://github.com/e-invoice-be/e-invoice-rb/commit/7a57069956a4e76b7064f55661ea1160ab851a7e))

## 0.1.0-alpha.12 (2025-06-23)

Full Changelog: [v0.1.0-alpha.11...v0.1.0-alpha.12](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.11...v0.1.0-alpha.12)

### Features

* **api:** api update ([43b3fea](https://github.com/e-invoice-be/e-invoice-rb/commit/43b3fea43e4edd259f6b23009b1af14a278ca4cd))
* **api:** manual updates ([1cfc184](https://github.com/e-invoice-be/e-invoice-rb/commit/1cfc1849dc90732bb3c8ed69379f225b190c786b))
* **api:** manual updates ([97f7302](https://github.com/e-invoice-be/e-invoice-rb/commit/97f7302fa0b148fca3ddc927c8f63c96fb67c823))


### Bug Fixes

* feat(api): manual updates ([525cddd](https://github.com/e-invoice-be/e-invoice-rb/commit/525cdddba92b5cea7642284792c36c79310f1f2a))
* feat(api): manual updates ([deefd7e](https://github.com/e-invoice-be/e-invoice-rb/commit/deefd7e47aa5a889a8c8fa439ed9ac042152d0db))
* issue where we cannot mutate arrays on base model derivatives ([2fc1884](https://github.com/e-invoice-be/e-invoice-rb/commit/2fc188404b9ff32a071a5beadc4fdf0da8b4d5f6))
* Update e_invoice_api.gemspec ([7b18d1a](https://github.com/e-invoice-be/e-invoice-rb/commit/7b18d1ab9bced264ec9786bc5828b24dba17e80c))


### Chores

* configure new SDK language ([3a0decc](https://github.com/e-invoice-be/e-invoice-rb/commit/3a0deccb4ae72d7e212264c4db4e1cc60582ae21))
* **internal:** codegen related update ([37da841](https://github.com/e-invoice-be/e-invoice-rb/commit/37da84171a83680f186c24bd56b8f35901c80881))
* **internal:** version bump ([a76fbbf](https://github.com/e-invoice-be/e-invoice-rb/commit/a76fbbfcf84d73bf3330370c30424f5d40336271))
* **internal:** version bump ([ca2cefa](https://github.com/e-invoice-be/e-invoice-rb/commit/ca2cefacd7e5f73e2d132b98c6ecb61de893bcae))
* **internal:** version bump ([a303fc3](https://github.com/e-invoice-be/e-invoice-rb/commit/a303fc3b382a9a3dfb062d36ddb51a2576a9586d))
* **internal:** version bump ([dd999b1](https://github.com/e-invoice-be/e-invoice-rb/commit/dd999b16e5d1e2d432b06988e294e72c380d54ac))
* **internal:** version bump ([a56f408](https://github.com/e-invoice-be/e-invoice-rb/commit/a56f408220ef63e1064fa16b48a61cb7bd9759ed))
* **internal:** version bump ([3fcc8c2](https://github.com/e-invoice-be/e-invoice-rb/commit/3fcc8c2ac451ff124b0e064dc22207a138ca254b))
* **internal:** version bump ([6e89b42](https://github.com/e-invoice-be/e-invoice-rb/commit/6e89b4255d882486ca49aaaa175948d253c4e551))
* **internal:** version bump ([e058e23](https://github.com/e-invoice-be/e-invoice-rb/commit/e058e233d27cf29446c458a3abe3885e6ebedd6c))
* update SDK settings ([8d6a7fc](https://github.com/e-invoice-be/e-invoice-rb/commit/8d6a7fc3cb04e1d592d43a04864f4fe8340d40aa))


### Documentation

* Update README.md ([f2ab975](https://github.com/e-invoice-be/e-invoice-rb/commit/f2ab975d57c9556626f481766759173f9362a34d))

## 0.1.0-alpha.11 (2025-06-19)

Full Changelog: [v0.1.0-alpha.10...v0.1.0-alpha.11](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.10...v0.1.0-alpha.11)

### Chores

* **internal:** version bump ([ca2cefa](https://github.com/e-invoice-be/e-invoice-rb/commit/ca2cefacd7e5f73e2d132b98c6ecb61de893bcae))

## 0.1.0-alpha.10 (2025-06-19)

Full Changelog: [v0.1.0-alpha.9...v0.1.0-alpha.10](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.9...v0.1.0-alpha.10)

### Chores

* **internal:** codegen related update ([37da841](https://github.com/e-invoice-be/e-invoice-rb/commit/37da84171a83680f186c24bd56b8f35901c80881))

## 0.1.0-alpha.9 (2025-06-18)

Full Changelog: [v0.1.0-alpha.8...v0.1.0-alpha.9](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.8...v0.1.0-alpha.9)

### Bug Fixes

* issue where we cannot mutate arrays on base model derivatives ([24f07da](https://github.com/e-invoice-be/e-invoice-rb/commit/24f07da0a277afd9b9462b15334d405502444976))


### Chores

* **internal:** version bump ([71e3d19](https://github.com/e-invoice-be/e-invoice-rb/commit/71e3d199793955c3571ed8ee975c2670c96db1b8))

## 0.1.0-alpha.8 (2025-06-17)

Full Changelog: [v0.1.0-alpha.7...v0.1.0-alpha.8](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.7...v0.1.0-alpha.8)

### Chores

* **internal:** version bump ([dd999b1](https://github.com/e-invoice-be/e-invoice-rb/commit/dd999b16e5d1e2d432b06988e294e72c380d54ac))

## 0.1.0-alpha.7 (2025-06-17)

Full Changelog: [v0.1.0-alpha.6...v0.1.0-alpha.7](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.6...v0.1.0-alpha.7)

### Bug Fixes

* Update e_invoice_api.gemspec ([1483443](https://github.com/e-invoice-be/e-invoice-rb/commit/148344352efd63bf782a51108c5b838addcd7550))


### Chores

* **internal:** version bump ([6a57f8e](https://github.com/e-invoice-be/e-invoice-rb/commit/6a57f8e75990cac12ac033294b24615d867be17c))

## 0.1.0-alpha.6 (2025-06-17)

Full Changelog: [v0.1.0-alpha.5...v0.1.0-alpha.6](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.5...v0.1.0-alpha.6)

### Bug Fixes

* feat(api): manual updates ([6edbf21](https://github.com/e-invoice-be/e-invoice-rb/commit/6edbf212411aa8c6eeda14e40de413fb2c0f1b13))

## 0.1.0-alpha.5 (2025-06-17)

Full Changelog: [v0.1.0-alpha.4...v0.1.0-alpha.5](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.4...v0.1.0-alpha.5)

### Bug Fixes

* feat(api): manual updates ([fa6a501](https://github.com/e-invoice-be/e-invoice-rb/commit/fa6a501d6552c90798a3b8a4523d020e7f8ffc23))


### Chores

* **internal:** version bump ([f9d9dd9](https://github.com/e-invoice-be/e-invoice-rb/commit/f9d9dd9f56b088ba2181e9abd4ad009a3d53eff9))

## 0.1.0-alpha.4 (2025-06-17)

Full Changelog: [v0.1.0-alpha.3...v0.1.0-alpha.4](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.3...v0.1.0-alpha.4)

### Chores

* **internal:** version bump ([6e89b42](https://github.com/e-invoice-be/e-invoice-rb/commit/6e89b4255d882486ca49aaaa175948d253c4e551))

## 0.1.0-alpha.3 (2025-06-17)

Full Changelog: [v0.1.0-alpha.2...v0.1.0-alpha.3](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.2...v0.1.0-alpha.3)

### Chores

* **internal:** version bump ([e058e23](https://github.com/e-invoice-be/e-invoice-rb/commit/e058e233d27cf29446c458a3abe3885e6ebedd6c))


### Documentation

* Update README.md ([f2ab975](https://github.com/e-invoice-be/e-invoice-rb/commit/f2ab975d57c9556626f481766759173f9362a34d))

## 0.1.0-alpha.2 (2025-06-17)

Full Changelog: [v0.1.0-alpha.1...v0.1.0-alpha.2](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.1.0-alpha.1...v0.1.0-alpha.2)

### Features

* **api:** manual updates ([855202f](https://github.com/e-invoice-be/e-invoice-rb/commit/855202f9724b6f846d24b36508863e22b72d215f))

## 0.1.0-alpha.1 (2025-06-17)

Full Changelog: [v0.0.1-alpha.0...v0.1.0-alpha.1](https://github.com/e-invoice-be/e-invoice-rb/compare/v0.0.1-alpha.0...v0.1.0-alpha.1)

### Features

* **api:** manual updates ([9052941](https://github.com/e-invoice-be/e-invoice-rb/commit/9052941355822aac188a540fd9f77fd05556d143))


### Chores

* configure new SDK language ([3a0decc](https://github.com/e-invoice-be/e-invoice-rb/commit/3a0deccb4ae72d7e212264c4db4e1cc60582ae21))
* update SDK settings ([3a8c815](https://github.com/e-invoice-be/e-invoice-rb/commit/3a8c8157b713da215c8b0853ad78f726d3b81ba4))
