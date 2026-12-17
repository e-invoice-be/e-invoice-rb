# typed: strong

module EInvoiceAPI
  module Models
    # Why one part of a Peppol ID lookup failed.
    module LookupErrorCode
      extend EInvoiceAPI::Internal::Type::Enum

      TaggedSymbol =
        T.type_alias { T.all(Symbol, EInvoiceAPI::LookupErrorCode) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      DNS_NOT_FOUND =
        T.let(:dns_not_found, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      DNS_ERROR = T.let(:dns_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      TIMEOUT = T.let(:timeout, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      CONNECT_ERROR =
        T.let(:connect_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      TLS_ERROR = T.let(:tls_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      BLOCKED_DESTINATION =
        T.let(:blocked_destination, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      HTTP_ERROR =
        T.let(:http_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      PARSE_ERROR =
        T.let(:parse_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      SMP_ERROR = T.let(:smp_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      CERTIFICATE_ERROR =
        T.let(:certificate_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)
      INTERNAL_ERROR =
        T.let(:internal_error, EInvoiceAPI::LookupErrorCode::TaggedSymbol)

      sig do
        override.returns(T::Array[EInvoiceAPI::LookupErrorCode::TaggedSymbol])
      end
      def self.values
      end
    end
  end
end
