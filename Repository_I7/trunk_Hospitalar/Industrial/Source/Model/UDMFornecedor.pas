unit UDMFornecedor;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMFornecedor = class(TDataModule)
    fdtrnsFornecedor: TFDTransaction;
    fdqryLISTA_FORNECEDOR: TFDQuery;
    fdqryTB_FORNECEDOR: TFDQuery;
    dsLISTA_FORNECEDOR: TDataSource;
    dsTB_FORNECEDOR: TDataSource;
    fdqryLISTA_FORNECEDORFOR_EMPRESA: TIntegerField;
    fdqryLISTA_FORNECEDORFOR_ID: TIntegerField;
    fdqryLISTA_FORNECEDORFOR_RSOCIAL_NOME: TStringField;
    fdqryLISTA_FORNECEDORFOR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_FORNECEDORFOR_CNPJ_CPF: TStringField;
    fdqryLISTA_FORNECEDORFOR_IE_RG: TStringField;
    fdqryLISTA_FORNECEDORFOR_ENDERECO: TStringField;
    fdqryLISTA_FORNECEDORFOR_COMPLEMENTO: TStringField;
    fdqryLISTA_FORNECEDORFOR_NUMERO: TStringField;
    fdqryLISTA_FORNECEDORFOR_BAIRRO: TStringField;
    fdqryLISTA_FORNECEDORFOR_CIDADE: TIntegerField;
    fdqryLISTA_FORNECEDORFOR_CEP: TStringField;
    fdqryLISTA_FORNECEDORFOR_TELEFONE: TStringField;
    fdqryLISTA_FORNECEDORFOR_FAX: TStringField;
    fdqryLISTA_FORNECEDORFOR_CELULAR: TStringField;
    fdqryLISTA_FORNECEDORFOR_EMAIL: TStringField;
    fdqryLISTA_FORNECEDORFOR_CONTATO: TStringField;
    fdqryLISTA_FORNECEDORFOR_DT_CADASTRO: TDateField;
    fdqryLISTA_FORNECEDORFOR_DT_NASCIMENTO: TDateField;
    fdqryLISTA_FORNECEDORFOR_STATUS: TStringField;
    fdqryLISTA_FORNECEDORFOR_TIPO_PESSOA: TStringField;
    fdqryTB_FORNECEDORFOR_EMPRESA: TIntegerField;
    fdqryTB_FORNECEDORFOR_ID: TIntegerField;
    fdqryTB_FORNECEDORFOR_TIPO_PESSOA: TStringField;
    fdqryTB_FORNECEDORFOR_RSOCIAL_NOME: TStringField;
    fdqryTB_FORNECEDORFOR_FANTASIA_APELIDO: TStringField;
    fdqryTB_FORNECEDORFOR_CNPJ_CPF: TStringField;
    fdqryTB_FORNECEDORFOR_IE_RG: TStringField;
    fdqryTB_FORNECEDORFOR_ENDERECO: TStringField;
    fdqryTB_FORNECEDORFOR_COMPLEMENTO: TStringField;
    fdqryTB_FORNECEDORFOR_NUMERO: TStringField;
    fdqryTB_FORNECEDORFOR_BAIRRO: TStringField;
    fdqryTB_FORNECEDORFOR_CIDADE: TIntegerField;
    fdqryTB_FORNECEDORFOR_CEP: TStringField;
    fdqryTB_FORNECEDORFOR_TELEFONE: TStringField;
    fdqryTB_FORNECEDORFOR_FAX: TStringField;
    fdqryTB_FORNECEDORFOR_CELULAR: TStringField;
    fdqryTB_FORNECEDORFOR_EMAIL: TStringField;
    fdqryTB_FORNECEDORFOR_CONTATO: TStringField;
    fdqryTB_FORNECEDORFOR_OBSERVACAO: TStringField;
    fdqryTB_FORNECEDORFOR_DT_CADASTRO: TDateField;
    fdqryTB_FORNECEDORFOR_DT_NASCIMENTO: TDateField;
    fdqryTB_FORNECEDORFOR_STATUS: TStringField;
    fdqryPESQUISA_FORNECEDOR: TFDQuery;
    dsPESQUISA_FORNECEDOR: TDataSource;
    fdqryPESQUISA_FORNECEDORFOR_ID: TIntegerField;
    fdqryPESQUISA_FORNECEDORFOR_RSOCIAL_NOME: TStringField;
    fdqryPESQUISA_FORNECEDORFOR_FANTASIA_APELIDO: TStringField;
    fdqryPESQUISA_FORNECEDORFOR_CNPJ_CPF: TStringField;
    fdqryPESQUISA_FORNECEDORFOR_IE_RG: TStringField;
    fdqryLISTA_PAG_ABERTO: TFDQuery;
    dsLISTA_PAG_ABERTO: TDataSource;
    fdqryLISTA_PAG_BAIXADO: TFDQuery;
    dsLISTA_PAG_BAIXADO: TDataSource;
    fdqryLISTA_CHEQUE_EMITIDO: TFDQuery;
    dsLISTA_CHEQUE_EMITIDO: TDataSource;
    fdqryLISTA_PAG_ABERTOPAG_ID: TIntegerField;
    fdqryLISTA_PAG_ABERTOPAG_EMPRESA: TIntegerField;
    fdqryLISTA_PAG_ABERTOPAG_TIPO: TStringField;
    fdqryLISTA_PAG_ABERTOPAG_STATUS: TStringField;
    fdqryLISTA_PAG_ABERTOPAG_DT_EMISSAO: TDateField;
    fdqryLISTA_PAG_ABERTOPAG_DT_VENCIMENTO: TDateField;
    fdqryLISTA_PAG_ABERTOPAG_DOCUMENTO: TStringField;
    fdqryLISTA_PAG_ABERTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_PAG_ABERTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_PAG_BAIXADOPAG_ID: TIntegerField;
    fdqryLISTA_PAG_BAIXADOPAG_EMPRESA: TIntegerField;
    fdqryLISTA_PAG_BAIXADOPAG_TIPO: TStringField;
    fdqryLISTA_PAG_BAIXADOPAG_STATUS: TStringField;
    fdqryLISTA_PAG_BAIXADOPAG_DT_EMISSAO: TDateField;
    fdqryLISTA_PAG_BAIXADOPAG_DT_VENCIMENTO: TDateField;
    fdqryLISTA_PAG_BAIXADOPAG_DOCUMENTO: TStringField;
    fdqryLISTA_PAG_BAIXADOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_PAG_BAIXADOVALOR_PAGO: TBCDField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_ID: TIntegerField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_STATUS: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_SITUACAO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_CONTA_BANCARIA: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_DT_EMISSAO: TDateField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_DT_VENCIMENTO: TDateField;
    fdqryLISTA_CHEQUE_EMITIDOBCO_NOME_BANCO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO: TStringField;
    fdqryLISTA_CHEQUE_EMITIDOCHE_BANCO_AGENCIA: TStringField;
    fdqryLISTA_CONTATO: TFDQuery;
    fdqryLISTA_CONTATOCON_EMPRESA: TIntegerField;
    fdqryLISTA_CONTATOCON_STATUS: TStringField;
    fdqryLISTA_CONTATOCON_ID: TIntegerField;
    fdqryLISTA_CONTATOCON_NOME: TStringField;
    fdqryLISTA_CONTATOCON_APELIDO: TStringField;
    fdqryLISTA_CONTATOCON_CPF: TStringField;
    fdqryLISTA_CONTATOCON_RG: TStringField;
    fdqryLISTA_CONTATOCON_ENDERECO: TStringField;
    fdqryLISTA_CONTATOCON_COMPLEMENTO: TStringField;
    fdqryLISTA_CONTATOCON_NUMERO: TStringField;
    fdqryLISTA_CONTATOCON_BAIRRO: TStringField;
    fdqryLISTA_CONTATOCON_CIDADE: TIntegerField;
    fdqryLISTA_CONTATOCON_CEP: TStringField;
    fdqryLISTA_CONTATOCON_TELEFONE: TStringField;
    fdqryLISTA_CONTATOCON_CELULAR: TStringField;
    fdqryLISTA_CONTATOCON_EMAIL: TStringField;
    fdqryLISTA_CONTATOCON_OBSERVACAO: TBlobField;
    fdqryLISTA_CONTATOCON_DT_CADASTRO: TDateField;
    fdqryLISTA_CONTATOCON_DT_NASCIMENTO: TDateField;
    fdqryLISTA_CONTATOCON_CARGO: TStringField;
    fdqryLISTA_CONTATOCON_CLIENTE: TIntegerField;
    fdqryLISTA_CONTATOCON_FORNECEDOR: TIntegerField;
    dsLISTA_CONTATO: TDataSource;
    fdqryLISTA_FORNECEDORFOR_OBSERVACAO: TStringField;
    fdqryLISTA_FORNECEDORCID_NOME: TStringField;
    fdqryTB_FORNECEDORFOR_REGIME: TStringField;
    fdqryTB_FORNECEDORFOR_PLANO_CONTAS: TIntegerField;
    fdqryTB_FORNECEDORFOR_DOC_EXTERIOR: TStringField;
    fdqryTB_FORNECEDORFOR_EXTERIOR: TStringField;
    fdqryTB_FORNECEDORFOR_CLIENTE: TStringField;
    fdqryTB_FORNECEDORFOR_MENSAGEM_ALERTA: TStringField;
    fdqryLISTA_FORNECEDORFOR_MENSAGEM_ALERTA: TStringField;
    fdqryPESQUISA_FORNECEDORCID_NOME: TStringField;
    fdqryTB_FORNECEDORFOR_PLANO_CONTAS_DESP: TIntegerField;
    fdqry1: TFDQuery;
    fdqry2: TIntegerField;
    fdqry3: TStringField;
    fdqry4: TStringField;
    fdqry5: TStringField;
    fdqry6: TStringField;
    fdqry7: TStringField;
    ds1: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFornecedor: TDMFornecedor;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
