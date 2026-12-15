# frozen_string_literal: true

module EInvoiceAPI
  module Resources
    class Documents
      # @return [EInvoiceAPI::Resources::Documents::Attachments]
      attr_reader :attachments

      # @return [EInvoiceAPI::Resources::Documents::Ubl]
      attr_reader :ubl

      # Some parameter documentations has been truncated, see
      # {EInvoiceAPI::Models::DocumentCreateParams} for more details.
      #
      # Create a new invoice or credit note
      #
      # @overload create(construct_pdf: nil, allowances: nil, amount_due: nil, attachments: nil, billing_address: nil, billing_address_recipient: nil, buyer_reference: nil, charges: nil, currency: nil, customer_address: nil, customer_address_recipient: nil, customer_company_id: nil, customer_email: nil, customer_id: nil, customer_name: nil, customer_peppol_id: nil, customer_phone: nil, customer_tax_id: nil, direction: nil, document_type: nil, due_date: nil, invoice_date: nil, invoice_id: nil, invoice_total: nil, items: nil, note: nil, payment_details: nil, payment_term: nil, preceding_invoice_date: nil, preceding_invoice_id: nil, previous_unpaid_balance: nil, purchase_order: nil, remittance_address: nil, remittance_address_recipient: nil, rounding_amount: nil, sales_order: nil, service_address: nil, service_address_recipient: nil, service_end_date: nil, service_start_date: nil, shipping_address: nil, shipping_address_recipient: nil, state: nil, subtotal: nil, tax_code: nil, tax_currency: nil, tax_details: nil, total_discount: nil, total_tax: nil, total_tax_in_tax_currency: nil, vatex: nil, vatex_note: nil, vendor_address: nil, vendor_address_recipient: nil, vendor_company_id: nil, vendor_email: nil, vendor_name: nil, vendor_phone: nil, vendor_tax_id: nil, request_options: {})
      #
      #   @param construct_pdf [Boolean] Query param: If true, generate a constructed PDF from the document and include i
      #
      #   @param allowances [Array<EInvoiceAPI::Models::DocumentCreate::Allowance>, nil] Body param
      #
      #   @param amount_due [Float, String, nil] Body param: The amount due for payment. Must be positive and rounded to maximum
      #
      #   @param attachments [Array<EInvoiceAPI::Models::DocumentAttachmentCreate>, nil] Body param
      #
      #   @param billing_address [String, nil] Body param: The billing address (if different from customer address)
      #
      #   @param billing_address_recipient [String, nil] Body param: The recipient name at the billing address
      #
      #   @param buyer_reference [String, nil] Body param: The buyer reference (BT-10), e.g. a cost centre or accounting refere
      #
      #   @param charges [Array<EInvoiceAPI::Models::DocumentCreate::Charge>, nil] Body param
      #
      #   @param currency [Symbol, EInvoiceAPI::Models::CurrencyCode] Body param: Currency of the invoice (ISO 4217 currency code)
      #
      #   @param customer_address [String, nil] Body param: The address of the customer/buyer
      #
      #   @param customer_address_recipient [String, nil] Body param: The recipient name at the customer address. Also the customer contac
      #
      #   @param customer_company_id [String, nil] Body param: Customer company ID. For Belgium this is the CBE number or their EUI
      #
      #   @param customer_email [String, nil] Body param: The email address of the customer
      #
      #   @param customer_id [String, nil] Body param: The unique identifier for the customer in your system
      #
      #   @param customer_name [String, nil] Body param: The company name of the customer/buyer
      #
      #   @param customer_peppol_id [String, nil] Body param: Customer Peppol ID
      #
      #   @param customer_phone [String, nil] Body param: The telephone number of the customer contact (BT-57)
      #
      #   @param customer_tax_id [String, nil] Body param: Customer tax ID. For Belgium this is the VAT number. Must include th
      #
      #   @param direction [Symbol, EInvoiceAPI::Models::DocumentDirection] Body param: The direction of the document: INBOUND (purchases) or OUTBOUND (sale
      #
      #   @param document_type [Symbol, EInvoiceAPI::Models::DocumentType] Body param: The type of document: INVOICE, CREDIT_NOTE, or DEBIT_NOTE
      #
      #   @param due_date [Date, nil] Body param: The date when payment is due
      #
      #   @param invoice_date [Date, nil] Body param: The date when the invoice was issued
      #
      #   @param invoice_id [String, nil] Body param: The unique invoice identifier/number
      #
      #   @param invoice_total [Float, String, nil] Body param: The total amount of the invoice including tax (invoice_total = subto
      #
      #   @param items [Array<EInvoiceAPI::Models::DocumentCreate::Item>] Body param: At least one line item is required
      #
      #   @param note [String, nil] Body param: Additional notes or comments for the invoice
      #
      #   @param payment_details [Array<EInvoiceAPI::Models::PaymentDetailCreate>, nil] Body param
      #
      #   @param payment_term [String, nil] Body param: The payment terms (e.g., 'Net 30', 'Due on receipt', '2/10 Net 30')
      #
      #   @param preceding_invoice_date [Date, nil] Body param: The preceding invoice issue date (BT-26)
      #
      #   @param preceding_invoice_id [String, nil] Body param: The preceding invoice reference (BT-25): the number of the invoice t
      #
      #   @param previous_unpaid_balance [Float, String, nil] Body param: The previous unpaid balance from prior invoices, if any. Must be pos
      #
      #   @param purchase_order [String, nil] Body param: The purchase order reference number (BT-13)
      #
      #   @param remittance_address [String, nil] Body param: The address where payment should be sent or remitted to
      #
      #   @param remittance_address_recipient [String, nil] Body param: The recipient name at the remittance address
      #
      #   @param rounding_amount [Float, String, nil] Body param: The amount added to the invoice total to round the amount for paymen
      #
      #   @param sales_order [String, nil] Body param: The sales order reference (BT-14) assigned by the seller
      #
      #   @param service_address [String, nil] Body param: The address where services were performed or goods were delivered
      #
      #   @param service_address_recipient [String, nil] Body param: The recipient name at the service address
      #
      #   @param service_end_date [Date, nil] Body param: The end date of the service period or delivery period
      #
      #   @param service_start_date [Date, nil] Body param: The start date of the service period or delivery period
      #
      #   @param shipping_address [String, nil] Body param: The shipping/delivery address
      #
      #   @param shipping_address_recipient [String, nil] Body param: The name of the deliver-to party (BT-70)
      #
      #   @param state [Symbol, EInvoiceAPI::Models::DocumentState] Body param: The current state of the document: DRAFT, TRANSIT, FAILED, SENT, or
      #
      #   @param subtotal [Float, String, nil] Body param: The taxable base of the invoice. Should be the sum of all line items
      #
      #   @param tax_code [Symbol, EInvoiceAPI::Models::DocumentCreate::TaxCode] Body param: Tax category code of the invoice (e.g., S for standard rate, Z for z
      #
      #   @param tax_currency [String, nil] Body param: The VAT accounting currency (BT-6, ISO 4217 currency code), when VAT
      #
      #   @param tax_details [Array<EInvoiceAPI::Models::DocumentCreate::TaxDetail>, nil] Body param
      #
      #   @param total_discount [Float, String, nil] Body param: The net financial discount/charge of the invoice (non-VAT charges mi
      #
      #   @param total_tax [Float, String, nil] Body param: The total tax amount of the invoice. Must be positive and rounded to
      #
      #   @param total_tax_in_tax_currency [Float, String, nil] Body param: The total VAT amount in the VAT accounting currency tax_currency (BT
      #
      #   @param vatex [Symbol, EInvoiceAPI::Models::DocumentCreate::Vatex, nil] Body param: VAT exemption reason code (BT-121), from the VATEX code list. An
      #
      #   @param vatex_note [String, nil] Body param: VAT exemption reason text (BT-120). An exemption reason (vatex or va
      #
      #   @param vendor_address [String, nil] Body param: The address of the vendor/seller
      #
      #   @param vendor_address_recipient [String, nil] Body param: The recipient name at the vendor address. Also the vendor contact na
      #
      #   @param vendor_company_id [String, nil] Body param: Vendor company ID. For Belgium this is the CBE number or their EUID
      #
      #   @param vendor_email [String, nil] Body param: The email address of the vendor
      #
      #   @param vendor_name [String, nil] Body param: The name of the vendor/seller/supplier
      #
      #   @param vendor_phone [String, nil] Body param: The telephone number of the vendor contact (BT-42). Required when ve
      #
      #   @param vendor_tax_id [String, nil] Body param: Vendor tax ID. For Belgium this is the VAT number. Must include the
      #
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentResponse]
      #
      # @see EInvoiceAPI::Models::DocumentCreateParams
      def create(params = {})
        query_params = [:construct_pdf]
        parsed, options = EInvoiceAPI::DocumentCreateParams.dump_request(params)
        query = EInvoiceAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :post,
          path: "api/documents/",
          query: query,
          body: parsed.except(*query_params),
          model: EInvoiceAPI::DocumentResponse,
          options: options
        )
      end

      # Get an invoice or credit note by ID
      #
      # @overload retrieve(document_id, request_options: {})
      #
      #   @param document_id [String]
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentResponse]
      #
      # @see EInvoiceAPI::Models::DocumentRetrieveParams
      def retrieve(document_id, params = {})
        @client.request(
          method: :get,
          path: ["api/documents/%1$s", document_id],
          model: EInvoiceAPI::DocumentResponse,
          options: params[:request_options]
        )
      end

      # Delete an invoice or credit note
      #
      # @overload delete(document_id, request_options: {})
      #
      #   @param document_id [String]
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentDeleteResponse]
      #
      # @see EInvoiceAPI::Models::DocumentDeleteParams
      def delete(document_id, params = {})
        @client.request(
          method: :delete,
          path: ["api/documents/%1$s", document_id],
          model: EInvoiceAPI::Models::DocumentDeleteResponse,
          options: params[:request_options]
        )
      end

      # Create a new invoice or credit note from a PDF file. If the 'ubl_document' field
      # is set in the response, it indicates that sufficient details were extracted from
      # the PDF to automatically generate a valid UBL document ready for sending. If
      # 'ubl_document' is not set, human intervention may be required to ensure
      # compliance.
      #
      # @overload create_from_pdf(file:, customer_tax_id: nil, vendor_tax_id: nil, request_options: {})
      #
      #   @param file [Pathname, StringIO, IO, String, EInvoiceAPI::FilePart] Body param
      #
      #   @param customer_tax_id [String, nil] Query param
      #
      #   @param vendor_tax_id [String, nil] Query param
      #
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentCreateFromPdfResponse]
      #
      # @see EInvoiceAPI::Models::DocumentCreateFromPdfParams
      def create_from_pdf(params)
        query_params = [:customer_tax_id, :vendor_tax_id]
        parsed, options = EInvoiceAPI::DocumentCreateFromPdfParams.dump_request(params)
        query = EInvoiceAPI::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :post,
          path: "api/documents/pdf",
          query: query,
          headers: {"content-type" => "multipart/form-data"},
          body: parsed.except(*query_params),
          model: EInvoiceAPI::Models::DocumentCreateFromPdfResponse,
          options: options
        )
      end

      # Send an invoice or credit note via Peppol. By default, the sender and receiver
      # Peppol IDs are derived from the company (tax) IDs in the document, regardless of
      # whether the document was created from a UBL with a different endpoint ID. To
      # explicitly set the sender or receiver Peppol ID, provide them via the query
      # parameters (sender_peppol_scheme, sender_peppol_id, receiver_peppol_scheme,
      # receiver_peppol_id).
      #
      # @overload send_(document_id, email: nil, receiver_peppol_id: nil, receiver_peppol_scheme: nil, sender_peppol_id: nil, sender_peppol_scheme: nil, request_options: {})
      #
      #   @param document_id [String]
      #   @param email [String, nil] (Deprecated)
      #   @param receiver_peppol_id [String, nil]
      #   @param receiver_peppol_scheme [String, nil]
      #   @param sender_peppol_id [String, nil]
      #   @param sender_peppol_scheme [String, nil]
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentResponse]
      #
      # @see EInvoiceAPI::Models::DocumentSendParams
      def send_(document_id, params = {})
        parsed, options = EInvoiceAPI::DocumentSendParams.dump_request(params)
        query = EInvoiceAPI::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :post,
          path: ["api/documents/%1$s/send", document_id],
          query: query,
          model: EInvoiceAPI::DocumentResponse,
          options: options
        )
      end

      # Validate a UBL document according to Peppol BIS Billing 3.0
      #
      # @overload validate(document_id, request_options: {})
      #
      #   @param document_id [String]
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::UblDocumentValidation]
      #
      # @see EInvoiceAPI::Models::DocumentValidateParams
      def validate(document_id, params = {})
        @client.request(
          method: :post,
          path: ["api/documents/%1$s/validate", document_id],
          model: EInvoiceAPI::UblDocumentValidation,
          options: params[:request_options]
        )
      end

      # Get the timeline of events for an invoice or credit note, including creation,
      # validation, transmission, and delivery events
      #
      # @overload timeline(document_id, request_options: {})
      #
      #   @param document_id [String]
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentTimelineResponse]
      #
      # @see EInvoiceAPI::Models::DocumentTimelineParams
      def timeline(document_id, params = {})
        @client.request(
          method: :get,
          path: ["api/documents/%1$s/timeline", document_id],
          model: EInvoiceAPI::Models::DocumentTimelineResponse,
          options: params[:request_options]
        )
      end

      # Get the lifecycle events stated about an invoice or credit note after creation
      # (Peppol Message Level and Invoice Responses, partner status events), oldest
      # first. Each event carries a route-agnostic canonical status next to the
      # untouched native code of its source; native codes without a canonical equivalent
      # have canonical_status null.
      #
      # @overload lifecycle(document_id, request_options: {})
      #
      #   @param document_id [String]
      #   @param request_options [EInvoiceAPI::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [EInvoiceAPI::Models::DocumentLifecycleResponse]
      #
      # @see EInvoiceAPI::Models::DocumentLifecycleParams
      def lifecycle(document_id, params = {})
        @client.request(
          method: :get,
          path: ["api/documents/%1$s/lifecycle", document_id],
          model: EInvoiceAPI::Models::DocumentLifecycleResponse,
          options: params[:request_options]
        )
      end

      # @api private
      #
      # @param client [EInvoiceAPI::Client]
      def initialize(client:)
        @client = client
        @attachments = EInvoiceAPI::Resources::Documents::Attachments.new(client: client)
        @ubl = EInvoiceAPI::Resources::Documents::Ubl.new(client: client)
      end
    end
  end
end
