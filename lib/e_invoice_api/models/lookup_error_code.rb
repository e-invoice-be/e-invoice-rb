# frozen_string_literal: true

module EInvoiceAPI
  module Models
    # Why one part of a Peppol ID lookup failed.
    module LookupErrorCode
      extend EInvoiceAPI::Internal::Type::Enum

      DNS_NOT_FOUND = :dns_not_found
      DNS_ERROR = :dns_error
      TIMEOUT = :timeout
      CONNECT_ERROR = :connect_error
      TLS_ERROR = :tls_error
      BLOCKED_DESTINATION = :blocked_destination
      HTTP_ERROR = :http_error
      PARSE_ERROR = :parse_error
      SMP_ERROR = :smp_error
      CERTIFICATE_ERROR = :certificate_error
      INTERNAL_ERROR = :internal_error

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
