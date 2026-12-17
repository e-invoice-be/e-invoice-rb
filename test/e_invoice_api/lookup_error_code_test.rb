# frozen_string_literal: true

require_relative "test_helper"

class EInvoiceAPI::Test::LookupErrorCodeTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  PEPPOL_ID = "0208:1018265814"

  def before_all
    super
    WebMock.enable!
  end

  def teardown
    WebMock.reset!
    super
  end

  def after_all
    WebMock.disable!
    super
  end

  def test_values
    assert_equal(
      [
        :dns_not_found,
        :dns_error,
        :timeout,
        :connect_error,
        :tls_error,
        :blocked_destination,
        :http_error,
        :parse_error,
        :smp_error,
        :certificate_error,
        :internal_error
      ].sort,
      EInvoiceAPI::LookupErrorCode.values.sort
    )
  end

  def test_known_error_codes
    response = retrieve(
      business_card: {errorCode: "http_error"},
      dns_info: {errorCode: "dns_not_found"},
      service_metadata: {errorCode: "smp_error"},
      endpoint: {errorCode: "timeout"},
      certificate: {errorCode: "certificate_error"}
    )

    assert_equal(
      {
        business_card: EInvoiceAPI::LookupErrorCode::HTTP_ERROR,
        dns_info: EInvoiceAPI::LookupErrorCode::DNS_NOT_FOUND,
        service_metadata: EInvoiceAPI::LookupErrorCode::SMP_ERROR,
        endpoint: EInvoiceAPI::LookupErrorCode::TIMEOUT,
        certificate: EInvoiceAPI::LookupErrorCode::CERTIFICATE_ERROR
      },
      error_codes(response)
    )
  end

  def test_absent_error_codes
    assert_equal([nil] * 5, error_codes(retrieve).values)
  end

  def test_null_error_codes
    assert_equal([nil] * 5, error_codes(retrieve_with_same_code(nil)).values)
  end

  def test_unknown_error_codes
    response = retrieve_with_same_code("some_future_code")

    assert_equal(["some_future_code"] * 5, error_codes(response).values.map(&:to_s))
  end

  private

  def retrieve_with_same_code(code)
    part = {errorCode: code}
    retrieve(business_card: part, dns_info: part, service_metadata: part, endpoint: part, certificate: part)
  end

  # Looks up a Peppol ID against a stubbed response; each argument is merged into
  # that part of the payload.
  def retrieve(business_card: {}, dns_info: {}, service_metadata: {}, endpoint: {}, certificate: {})
    body = {
      queryMetadata: {
        identifierScheme: "0208",
        identifierValue: "1018265814",
        smlDomain: "edelivery.tech.ec.europa.eu",
        timestamp: "2026-12-17T10:00:00Z",
        version: "1.0"
      },
      status: "error",
      errors: ["Lookup failed"],
      dnsInfo: {
        status: "error",
        smlHostname: "example.iso6523-actorid-upis.edelivery.tech.ec.europa.eu",
        dnsRecords: [],
        error: "DNS lookup failed",
        **dns_info
      },
      serviceMetadata: {
        status: "error",
        queryTimeMs: 12.5,
        endpoints: [
          {
            status: "error",
            url: "https://smp.example.com/iso6523-actorid-upis::0208:1018265814",
            documentTypes: [],
            error: "Endpoint lookup failed",
            **endpoint
          }
        ],
        error: "Service metadata lookup failed",
        **service_metadata
      },
      businessCard: {
        status: "error",
        entities: [],
        queryTimeMs: 8.25,
        error: "Business card lookup failed",
        **business_card
      },
      certificates: [{status: "error", error: "Certificate check failed", **certificate}],
      executionTimeMs: 42.0
    }
    stub_request(:get, "https://api.e-invoice.be/api/lookup")
      .with(query: {peppol_id: PEPPOL_ID})
      .to_return_json(status: 200, body: body)

    client = EInvoiceAPI::Client.new(base_url: "https://api.e-invoice.be", api_key: "My API Key")
    client.lookup.retrieve(peppol_id: PEPPOL_ID)
  end

  def error_codes(response)
    {
      business_card: response.business_card.error_code,
      dns_info: response.dns_info.error_code,
      service_metadata: response.service_metadata.error_code,
      endpoint: response.service_metadata.endpoints.fetch(0).error_code,
      certificate: response.certificates.fetch(0).error_code
    }
  end
end
