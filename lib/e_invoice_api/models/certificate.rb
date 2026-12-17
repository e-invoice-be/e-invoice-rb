# frozen_string_literal: true

module EInvoiceAPI
  module Models
    class Certificate < EInvoiceAPI::Internal::Type::BaseModel
      # @!attribute status
      #   Status of the certificate validation: 'success', 'error', or 'pending'
      #
      #   @return [String]
      required :status, String

      # @!attribute details
      #   Details about the certificate including subject, issuer, validity dates, etc.
      #
      #   @return [Hash{Symbol=>Object}, nil]
      optional :details, EInvoiceAPI::Internal::Type::HashOf[EInvoiceAPI::Internal::Type::Unknown], nil?: true

      # @!attribute error
      #   Error message if certificate validation failed
      #
      #   @return [String, nil]
      optional :error, String, nil?: true

      # @!attribute error_code
      #   Stable code of the failure, set whenever `error` is set
      #
      #   @return [Symbol, EInvoiceAPI::Models::LookupErrorCode, nil]
      optional :error_code, enum: -> { EInvoiceAPI::LookupErrorCode }, api_name: :errorCode, nil?: true

      # @!method initialize(status:, details: nil, error: nil, error_code: nil)
      #   Certificate information for a Peppol endpoint.
      #
      #   @param status [String] Status of the certificate validation: 'success', 'error', or 'pending'
      #
      #   @param details [Hash{Symbol=>Object}, nil] Details about the certificate including subject, issuer, validity dates, etc.
      #
      #   @param error [String, nil] Error message if certificate validation failed
      #
      #   @param error_code [Symbol, EInvoiceAPI::Models::LookupErrorCode, nil] Stable code of the failure, set whenever `error` is set
    end
  end
end
