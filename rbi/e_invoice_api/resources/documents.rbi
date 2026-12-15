# typed: strong

module EInvoiceAPI
  module Resources
    class Documents
      sig { returns(EInvoiceAPI::Resources::Documents::Attachments) }
      attr_reader :attachments

      sig { returns(EInvoiceAPI::Resources::Documents::Ubl) }
      attr_reader :ubl

      # Create a new invoice or credit note
      sig do
        params(
          construct_pdf: T::Boolean,
          allowances:
            T.nilable(T::Array[EInvoiceAPI::DocumentCreate::Allowance::OrHash]),
          amount_due:
            T.nilable(EInvoiceAPI::DocumentCreate::AmountDue::Variants),
          attachments:
            T.nilable(T::Array[EInvoiceAPI::DocumentAttachmentCreate::OrHash]),
          billing_address: T.nilable(String),
          billing_address_recipient: T.nilable(String),
          buyer_reference: T.nilable(String),
          charges:
            T.nilable(T::Array[EInvoiceAPI::DocumentCreate::Charge::OrHash]),
          currency: EInvoiceAPI::CurrencyCode::OrSymbol,
          customer_address: T.nilable(String),
          customer_address_recipient: T.nilable(String),
          customer_company_id: T.nilable(String),
          customer_email: T.nilable(String),
          customer_id: T.nilable(String),
          customer_name: T.nilable(String),
          customer_peppol_id: T.nilable(String),
          customer_phone: T.nilable(String),
          customer_tax_id: T.nilable(String),
          direction: EInvoiceAPI::DocumentDirection::OrSymbol,
          document_type: EInvoiceAPI::DocumentType::OrSymbol,
          due_date: T.nilable(Date),
          invoice_date: T.nilable(Date),
          invoice_id: T.nilable(String),
          invoice_total:
            T.nilable(EInvoiceAPI::DocumentCreate::InvoiceTotal::Variants),
          items: T::Array[EInvoiceAPI::DocumentCreate::Item::OrHash],
          note: T.nilable(String),
          payment_details:
            T.nilable(T::Array[EInvoiceAPI::PaymentDetailCreate::OrHash]),
          payment_term: T.nilable(String),
          preceding_invoice_date: T.nilable(Date),
          preceding_invoice_id: T.nilable(String),
          previous_unpaid_balance:
            T.nilable(
              EInvoiceAPI::DocumentCreate::PreviousUnpaidBalance::Variants
            ),
          purchase_order: T.nilable(String),
          remittance_address: T.nilable(String),
          remittance_address_recipient: T.nilable(String),
          rounding_amount:
            T.nilable(EInvoiceAPI::DocumentCreate::RoundingAmount::Variants),
          sales_order: T.nilable(String),
          service_address: T.nilable(String),
          service_address_recipient: T.nilable(String),
          service_end_date: T.nilable(Date),
          service_start_date: T.nilable(Date),
          shipping_address: T.nilable(String),
          shipping_address_recipient: T.nilable(String),
          state: EInvoiceAPI::DocumentState::OrSymbol,
          subtotal: T.nilable(EInvoiceAPI::DocumentCreate::Subtotal::Variants),
          tax_code: EInvoiceAPI::DocumentCreate::TaxCode::OrSymbol,
          tax_currency: T.nilable(String),
          tax_details:
            T.nilable(T::Array[EInvoiceAPI::DocumentCreate::TaxDetail::OrHash]),
          total_discount:
            T.nilable(EInvoiceAPI::DocumentCreate::TotalDiscount::Variants),
          total_tax: T.nilable(EInvoiceAPI::DocumentCreate::TotalTax::Variants),
          total_tax_in_tax_currency:
            T.nilable(
              EInvoiceAPI::DocumentCreate::TotalTaxInTaxCurrency::Variants
            ),
          vatex: T.nilable(EInvoiceAPI::DocumentCreate::Vatex::OrSymbol),
          vatex_note: T.nilable(String),
          vendor_address: T.nilable(String),
          vendor_address_recipient: T.nilable(String),
          vendor_company_id: T.nilable(String),
          vendor_email: T.nilable(String),
          vendor_name: T.nilable(String),
          vendor_phone: T.nilable(String),
          vendor_tax_id: T.nilable(String),
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::DocumentResponse)
      end
      def create(
        # Query param: If true, generate a constructed PDF from the document and include
        # it both as document attachment and embedded in the UBL.
        construct_pdf: nil,
        # Body param
        allowances: nil,
        # Body param: The amount due for payment. Must be positive and rounded to maximum
        # 2 decimals
        amount_due: nil,
        # Body param
        attachments: nil,
        # Body param: The billing address (if different from customer address)
        billing_address: nil,
        # Body param: The recipient name at the billing address
        billing_address_recipient: nil,
        # Body param: The buyer reference (BT-10), e.g. a cost centre or accounting
        # reference requested by the buyer
        buyer_reference: nil,
        # Body param
        charges: nil,
        # Body param: Currency of the invoice (ISO 4217 currency code)
        currency: nil,
        # Body param: The address of the customer/buyer
        customer_address: nil,
        # Body param: The recipient name at the customer address. Also the customer
        # contact name (BT-56) in the UBL.
        customer_address_recipient: nil,
        # Body param: Customer company ID. For Belgium this is the CBE number or their
        # EUID (European Unique Identifier) number. In the Netherlands this is the KVK
        # number.
        customer_company_id: nil,
        # Body param: The email address of the customer
        customer_email: nil,
        # Body param: The unique identifier for the customer in your system
        customer_id: nil,
        # Body param: The company name of the customer/buyer
        customer_name: nil,
        # Body param: Customer Peppol ID
        customer_peppol_id: nil,
        # Body param: The telephone number of the customer contact (BT-57)
        customer_phone: nil,
        # Body param: Customer tax ID. For Belgium this is the VAT number. Must include
        # the country prefix
        customer_tax_id: nil,
        # Body param: The direction of the document: INBOUND (purchases) or OUTBOUND
        # (sales)
        direction: nil,
        # Body param: The type of document: INVOICE, CREDIT_NOTE, or DEBIT_NOTE
        document_type: nil,
        # Body param: The date when payment is due
        due_date: nil,
        # Body param: The date when the invoice was issued
        invoice_date: nil,
        # Body param: The unique invoice identifier/number
        invoice_id: nil,
        # Body param: The total amount of the invoice including tax (invoice_total =
        # subtotal + total_tax + total_discount). Must be positive and rounded to maximum
        # 2 decimals
        invoice_total: nil,
        # Body param: At least one line item is required
        items: nil,
        # Body param: Additional notes or comments for the invoice
        note: nil,
        # Body param
        payment_details: nil,
        # Body param: The payment terms (e.g., 'Net 30', 'Due on receipt', '2/10 Net 30')
        payment_term: nil,
        # Body param: The preceding invoice issue date (BT-26)
        preceding_invoice_date: nil,
        # Body param: The preceding invoice reference (BT-25): the number of the invoice
        # this document corrects, for example the invoice a credit note credits
        preceding_invoice_id: nil,
        # Body param: The previous unpaid balance from prior invoices, if any. Must be
        # positive and rounded to maximum 2 decimals
        previous_unpaid_balance: nil,
        # Body param: The purchase order reference number (BT-13)
        purchase_order: nil,
        # Body param: The address where payment should be sent or remitted to
        remittance_address: nil,
        # Body param: The recipient name at the remittance address
        remittance_address_recipient: nil,
        # Body param: The amount added to the invoice total to round the amount for
        # payment (BT-114), for example to whole kronor (amount_due = invoice_total +
        # rounding_amount when nothing is prepaid). Can be negative. Between -5.00 and
        # 5.00, rounded to maximum 2 decimals
        rounding_amount: nil,
        # Body param: The sales order reference (BT-14) assigned by the seller
        sales_order: nil,
        # Body param: The address where services were performed or goods were delivered
        service_address: nil,
        # Body param: The recipient name at the service address
        service_address_recipient: nil,
        # Body param: The end date of the service period or delivery period
        service_end_date: nil,
        # Body param: The start date of the service period or delivery period
        service_start_date: nil,
        # Body param: The shipping/delivery address
        shipping_address: nil,
        # Body param: The name of the deliver-to party (BT-70)
        shipping_address_recipient: nil,
        # Body param: The current state of the document: DRAFT, TRANSIT, FAILED, SENT, or
        # RECEIVED
        state: nil,
        # Body param: The taxable base of the invoice. Should be the sum of all line
        # items - allowances (for example commercial discounts) + charges with impact on
        # VAT. Must be positive and rounded to maximum 2 decimals
        subtotal: nil,
        # Body param: Tax category code of the invoice (e.g., S for standard rate, Z for
        # zero rate, E for exempt)
        tax_code: nil,
        # Body param: The VAT accounting currency (BT-6, ISO 4217 currency code), when VAT
        # is accounted in a currency other than the invoice currency. Must differ from
        # currency and requires total_tax_in_tax_currency
        tax_currency: nil,
        # Body param
        tax_details: nil,
        # Body param: The net financial discount/charge of the invoice (non-VAT charges
        # minus non-VAT allowances). Can be positive (net charge), negative (net
        # discount), or zero. Must be rounded to maximum 2 decimals
        total_discount: nil,
        # Body param: The total tax amount of the invoice. Must be positive and rounded to
        # maximum 2 decimals
        total_tax: nil,
        # Body param: The total VAT amount in the VAT accounting currency tax_currency
        # (BT-111). Does not add to invoice_total. Requires tax_currency. Rounded to
        # maximum 2 decimals
        total_tax_in_tax_currency: nil,
        # Body param: VAT exemption reason code (BT-121), from the VATEX code list. An
        # exemption reason (vatex or vatex_note) is required for tax_code E, AE, K, G and
        # O, and not allowed for S, Z, L and M
        vatex: nil,
        # Body param: VAT exemption reason text (BT-120). An exemption reason (vatex or
        # vatex_note) is required for tax_code E, AE, K, G and O, and not allowed for S,
        # Z, L and M
        vatex_note: nil,
        # Body param: The address of the vendor/seller
        vendor_address: nil,
        # Body param: The recipient name at the vendor address. Also the vendor contact
        # name (BT-41) in the UBL, required when vendor and customer are both in Germany
        # (DE-R-005).
        vendor_address_recipient: nil,
        # Body param: Vendor company ID. For Belgium this is the CBE number or their EUID
        # (European Unique Identifier) number. In the Netherlands this is the KVK number.
        vendor_company_id: nil,
        # Body param: The email address of the vendor
        vendor_email: nil,
        # Body param: The name of the vendor/seller/supplier
        vendor_name: nil,
        # Body param: The telephone number of the vendor contact (BT-42). Required when
        # vendor and customer are both in Germany (DE-R-006); it must then hold at least 3
        # digits (DE-R-027, a warning).
        vendor_phone: nil,
        # Body param: Vendor tax ID. For Belgium this is the VAT number. Must include the
        # country prefix
        vendor_tax_id: nil,
        request_options: {}
      )
      end

      # Get an invoice or credit note by ID
      sig do
        params(
          document_id: String,
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::DocumentResponse)
      end
      def retrieve(document_id, request_options: {})
      end

      # Delete an invoice or credit note
      sig do
        params(
          document_id: String,
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::Models::DocumentDeleteResponse)
      end
      def delete(document_id, request_options: {})
      end

      # Create a new invoice or credit note from a PDF file. If the 'ubl_document' field
      # is set in the response, it indicates that sufficient details were extracted from
      # the PDF to automatically generate a valid UBL document ready for sending. If
      # 'ubl_document' is not set, human intervention may be required to ensure
      # compliance.
      sig do
        params(
          file: EInvoiceAPI::Internal::FileInput,
          customer_tax_id: T.nilable(String),
          vendor_tax_id: T.nilable(String),
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::Models::DocumentCreateFromPdfResponse)
      end
      def create_from_pdf(
        # Body param
        file:,
        # Query param
        customer_tax_id: nil,
        # Query param
        vendor_tax_id: nil,
        request_options: {}
      )
      end

      # Send an invoice or credit note via Peppol. By default, the sender and receiver
      # Peppol IDs are derived from the company (tax) IDs in the document, regardless of
      # whether the document was created from a UBL with a different endpoint ID. To
      # explicitly set the sender or receiver Peppol ID, provide them via the query
      # parameters (sender_peppol_scheme, sender_peppol_id, receiver_peppol_scheme,
      # receiver_peppol_id).
      sig do
        params(
          document_id: String,
          email: T.nilable(String),
          receiver_peppol_id: T.nilable(String),
          receiver_peppol_scheme: T.nilable(String),
          sender_peppol_id: T.nilable(String),
          sender_peppol_scheme: T.nilable(String),
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::DocumentResponse)
      end
      def send_(
        document_id,
        # (Deprecated)
        email: nil,
        receiver_peppol_id: nil,
        receiver_peppol_scheme: nil,
        sender_peppol_id: nil,
        sender_peppol_scheme: nil,
        request_options: {}
      )
      end

      # Validate a UBL document according to Peppol BIS Billing 3.0
      sig do
        params(
          document_id: String,
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::UblDocumentValidation)
      end
      def validate(document_id, request_options: {})
      end

      # Get the timeline of events for an invoice or credit note, including creation,
      # validation, transmission, and delivery events
      sig do
        params(
          document_id: String,
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::Models::DocumentTimelineResponse)
      end
      def timeline(document_id, request_options: {})
      end

      # Get the lifecycle events stated about an invoice or credit note after creation
      # (Peppol Message Level and Invoice Responses, partner status events), oldest
      # first. Each event carries a route-agnostic canonical status next to the
      # untouched native code of its source; native codes without a canonical equivalent
      # have canonical_status null.
      sig do
        params(
          document_id: String,
          request_options: EInvoiceAPI::RequestOptions::OrHash
        ).returns(EInvoiceAPI::Models::DocumentLifecycleResponse)
      end
      def lifecycle(document_id, request_options: {})
      end

      # @api private
      sig { params(client: EInvoiceAPI::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
