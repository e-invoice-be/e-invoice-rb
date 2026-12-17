# frozen_string_literal: true

module EInvoiceAPI
  [EInvoiceAPI::Internal::Type::BaseModel, *EInvoiceAPI::Internal::Type::BaseModel.subclasses].each do |cls|
    cls.define_sorbet_constant!(:OrHash) { T.type_alias { T.any(cls, EInvoiceAPI::Internal::AnyHash) } }
  end

  EInvoiceAPI::Internal::Util.walk_namespaces(EInvoiceAPI::Models).each do |mod|
    case mod
    in EInvoiceAPI::Internal::Type::Enum | EInvoiceAPI::Internal::Type::Union
      mod.constants.each do |name|
        case mod.const_get(name)
        in true | false
          mod.define_sorbet_constant!(:TaggedBoolean) { T.type_alias { T::Boolean } }
          mod.define_sorbet_constant!(:OrBoolean) { T.type_alias { T::Boolean } }
        in Integer
          mod.define_sorbet_constant!(:TaggedInteger) { T.type_alias { Integer } }
          mod.define_sorbet_constant!(:OrInteger) { T.type_alias { Integer } }
        in Float
          mod.define_sorbet_constant!(:TaggedFloat) { T.type_alias { Float } }
          mod.define_sorbet_constant!(:OrFloat) { T.type_alias { Float } }
        in Symbol
          mod.define_sorbet_constant!(:TaggedSymbol) { T.type_alias { Symbol } }
          mod.define_sorbet_constant!(:OrSymbol) { T.type_alias { T.any(Symbol, String) } }
        else
        end
      end
    else
    end
  end

  EInvoiceAPI::Internal::Util.walk_namespaces(EInvoiceAPI::Models)
                             .lazy
                             .grep(EInvoiceAPI::Internal::Type::Union)
                             .each do |mod|
    const = :Variants
    next if mod.sorbet_constant_defined?(const)

    mod.define_sorbet_constant!(const) { T.type_alias { mod.to_sorbet_type } }
  end

  Allowance = EInvoiceAPI::Models::Allowance

  Certificate = EInvoiceAPI::Models::Certificate

  Charge = EInvoiceAPI::Models::Charge

  Conversion = EInvoiceAPI::Models::Conversion

  CurrencyCode = EInvoiceAPI::Models::CurrencyCode

  DocumentAttachmentCreate = EInvoiceAPI::Models::DocumentAttachmentCreate

  DocumentCreate = EInvoiceAPI::Models::DocumentCreate

  DocumentCreateFromPdfParams = EInvoiceAPI::Models::DocumentCreateFromPdfParams

  DocumentCreateParams = EInvoiceAPI::Models::DocumentCreateParams

  DocumentDeleteParams = EInvoiceAPI::Models::DocumentDeleteParams

  DocumentDirection = EInvoiceAPI::Models::DocumentDirection

  DocumentLifecycleParams = EInvoiceAPI::Models::DocumentLifecycleParams

  DocumentResponse = EInvoiceAPI::Models::DocumentResponse

  DocumentRetrieveParams = EInvoiceAPI::Models::DocumentRetrieveParams

  Documents = EInvoiceAPI::Models::Documents

  DocumentSendParams = EInvoiceAPI::Models::DocumentSendParams

  DocumentState = EInvoiceAPI::Models::DocumentState

  DocumentTimelineParams = EInvoiceAPI::Models::DocumentTimelineParams

  DocumentType = EInvoiceAPI::Models::DocumentType

  DocumentValidateParams = EInvoiceAPI::Models::DocumentValidateParams

  DraftListParams = EInvoiceAPI::Models::DraftListParams

  InboundEmailResponse = EInvoiceAPI::Models::InboundEmailResponse

  InboxListCreditNotesParams = EInvoiceAPI::Models::InboxListCreditNotesParams

  InboxListInvoicesParams = EInvoiceAPI::Models::InboxListInvoicesParams

  InboxListParams = EInvoiceAPI::Models::InboxListParams

  LookupErrorCode = EInvoiceAPI::Models::LookupErrorCode

  LookupRetrieveParams = EInvoiceAPI::Models::LookupRetrieveParams

  LookupRetrieveParticipantsParams = EInvoiceAPI::Models::LookupRetrieveParticipantsParams

  MailboxDownloadAttachmentParams = EInvoiceAPI::Models::MailboxDownloadAttachmentParams

  MailboxListParams = EInvoiceAPI::Models::MailboxListParams

  MailboxReprocessParams = EInvoiceAPI::Models::MailboxReprocessParams

  MailboxRetrieveParams = EInvoiceAPI::Models::MailboxRetrieveParams

  MeRetrieveParams = EInvoiceAPI::Models::MeRetrieveParams

  OutboxListDraftDocumentsParams = EInvoiceAPI::Models::OutboxListDraftDocumentsParams

  OutboxListReceivedDocumentsParams = EInvoiceAPI::Models::OutboxListReceivedDocumentsParams

  PaginatedDocumentResponse = EInvoiceAPI::Models::PaginatedDocumentResponse

  PaymentDetailCreate = EInvoiceAPI::Models::PaymentDetailCreate

  StatsRetrieveParams = EInvoiceAPI::Models::StatsRetrieveParams

  UblDocumentValidation = EInvoiceAPI::Models::UblDocumentValidation

  UnitOfMeasureCode = EInvoiceAPI::Models::UnitOfMeasureCode

  ValidateValidateJsonParams = EInvoiceAPI::Models::ValidateValidateJsonParams

  ValidateValidatePeppolIDParams = EInvoiceAPI::Models::ValidateValidatePeppolIDParams

  ValidateValidateUblParams = EInvoiceAPI::Models::ValidateValidateUblParams

  WebhookCreateParams = EInvoiceAPI::Models::WebhookCreateParams

  WebhookDeleteParams = EInvoiceAPI::Models::WebhookDeleteParams

  WebhookHistoryParams = EInvoiceAPI::Models::WebhookHistoryParams

  WebhookListParams = EInvoiceAPI::Models::WebhookListParams

  WebhookResponse = EInvoiceAPI::Models::WebhookResponse

  WebhookRetrieveParams = EInvoiceAPI::Models::WebhookRetrieveParams

  WebhookTestParams = EInvoiceAPI::Models::WebhookTestParams

  WebhookUpdateParams = EInvoiceAPI::Models::WebhookUpdateParams
end
