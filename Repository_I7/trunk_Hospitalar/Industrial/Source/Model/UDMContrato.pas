unit UDMContrato;

interface

uses
  System.Classes,
  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMContrato = class(TDataModule)
    qryNOTA_FISCAL: TFDQuery;
    qryCHEQUE: TFDQuery;
    qryITEM_NF: TFDQuery;
    qryNOTA_FISCALNF_EMPRESA: TIntegerField;
    qryNOTA_FISCALNF_ID: TIntegerField;
    qryNOTA_FISCALNF_ENTRADA_SAIDA: TStringField;
    qryNOTA_FISCALNF_NUMERO: TIntegerField;
    qryNOTA_FISCALNF_DT_EMISSAO: TDateField;
    qryNOTA_FISCALNF_DATA_SAIDA: TDateField;
    qryNOTA_FISCALNF_CLIENTE: TIntegerField;
    qryNOTA_FISCALNF_FORMA_PAGTO: TIntegerField;
    qryNOTA_FISCALNF_STATUS: TStringField;
    qryNOTA_FISCALNF_VALOR_TOTAL_RECEBIDO: TBCDField;
    qryNOTA_FISCALNF_VALOR_RECEBIDO_CHEQUE: TBCDField;
    qryNOTA_FISCALNF_VALOR_RECEBER_APRAZO: TBCDField;
    qryNOTA_FISCALNF_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    qryNOTA_FISCALCLI_EMPRESA: TIntegerField;
    qryNOTA_FISCALCLI_ID: TIntegerField;
    qryNOTA_FISCALCLI_TIPO_PESSOA: TStringField;
    qryNOTA_FISCALCLI_RSOCIAL_NOME: TStringField;
    qryNOTA_FISCALCLI_FANTASIA_APELIDO: TStringField;
    qryNOTA_FISCALCLI_CNPJ_CPF: TStringField;
    qryNOTA_FISCALCLI_IE_RG: TStringField;
    qryNOTA_FISCALCLI_ENDERECO: TStringField;
    qryNOTA_FISCALCLI_COMPLEMENTO: TStringField;
    qryNOTA_FISCALCLI_NUMERO: TStringField;
    qryNOTA_FISCALCLI_BAIRRO: TStringField;
    qryNOTA_FISCALCLI_CIDADE: TIntegerField;
    qryNOTA_FISCALCLI_CEP: TStringField;
    qryNOTA_FISCALCLI_TELEFONE: TStringField;
    qryNOTA_FISCALCLI_FAX: TStringField;
    qryNOTA_FISCALCLI_CELULAR: TStringField;
    qryNOTA_FISCALCLI_EMAIL: TStringField;
    qryNOTA_FISCALCLI_CONTATO: TStringField;
    qryNOTA_FISCALCLI_DT_CADASTRO: TDateField;
    qryNOTA_FISCALCLI_DT_NASCIMENTO: TDateField;
    qryNOTA_FISCALCLI_STATUS: TStringField;
    qryITEM_NFNFI_EMPRESA: TIntegerField;
    qryITEM_NFNFI_NOTA_FISCAL: TIntegerField;
    qryITEM_NFNFI_SEQUENCIA: TIntegerField;
    qryITEM_NFNFI_PRODUTO: TIntegerField;
    qryITEM_NFNFI_DESCRICAO: TStringField;
    qryITEM_NFNFI_QUANTIDADE: TFMTBCDField;
    qryITEM_NFNFI_VALOR_UNITARIO: TFMTBCDField;
    qryITEM_NFNFI_VALOR_SUB_TOTAL: TBCDField;
    qryITEM_NFNFI_VALOR_TOTAL: TBCDField;
    qryITEM_NFNFIV_EMPRESA: TIntegerField;
    qryITEM_NFNFIV_NOTA_FISCAL: TIntegerField;
    qryITEM_NFNFIV_SEQUENCIA: TIntegerField;
    qryITEM_NFNFIV_CHASSI: TStringField;
    qryITEM_NFNFIV_COR_DESCRICAO: TStringField;
    qryITEM_NFNFIV_POTENCIA: TStringField;
    qryITEM_NFNFIV_CILINDRADAS: TStringField;
    qryITEM_NFNFIV_TIPO_COMBUSTIVEL: TStringField;
    qryITEM_NFNFIV_NUMERO_MOTOR: TStringField;
    qryITEM_NFNFIV_ANO_MODELO: TIntegerField;
    qryITEM_NFNFIV_ANO_FABRICACAO: TIntegerField;
    qryCHEQUECHR_EMPRESA: TIntegerField;
    qryCHEQUECHR_ID: TIntegerField;
    qryCHEQUECHR_STATUS: TStringField;
    qryCHEQUECHR_SITUACAO: TStringField;
    qryCHEQUECHR_NUMERO_CHEQUE: TStringField;
    qryCHEQUECHR_BANCO: TStringField;
    qryCHEQUECHR_NUMERO_AGENCIA: TStringField;
    qryCHEQUECHR_NUMERO_CONTA: TStringField;
    qryCHEQUECHR_VALOR_CHEQUE: TBCDField;
    qryCHEQUECHR_DT_EMISSAO: TDateField;
    qryCHEQUECHR_DT_VENCIMENTO: TDateField;
    qryCHEQUECHR_VENCIMENTO_ORIGINAL: TDateField;
    qryCHEQUECHR_TIPO_CHEQUE: TStringField;
    qryCHEQUEEMT_RSOCIAL_NOME: TStringField;
    dtsNOTA_FISCAL: TDataSource;
    dtsITEM_NF: TDataSource;
    dtsCHEQUE: TDataSource;
    qryNOTA_FISCALNF_VALOR_TOTAL: TBCDField;
    qryNOTA_FISCALCID_NOME: TStringField;
    qryNOTA_FISCALCID_CEP: TStringField;
    qryNOTA_FISCALCID_ESTADO: TIntegerField;
    qryNOTA_FISCALEST_NOME: TStringField;
    qryNOTA_FISCALEST_SIGLA: TStringField;
    qryNOTA_FISCALCID_ID: TIntegerField;
    qryNOTA_FISCALEST_ID: TIntegerField;
    qryITEM_NFPRD_EMPRESA: TIntegerField;
    qryITEM_NFPRD_ID: TIntegerField;
    qryITEM_NFPRD_DESCRICAO: TStringField;
    qryRECEBIMENTO: TFDQuery;
    qryRECEBIMENTOREC_ID: TIntegerField;
    qryRECEBIMENTOREC_EMPRESA: TIntegerField;
    qryRECEBIMENTOREC_STATUS: TStringField;
    qryRECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    qryRECEBIMENTOREC_DOCUMENTO: TStringField;
    qryRECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    qryRECEBIMENTOVALOR_ABERTO: TBCDField;
    qryRECEBIMENTOREC_VALOR: TBCDField;
    qryRECEBIMENTOREC_ORIGEM: TStringField;
    qryRECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    dtsRECEBIMENTO: TDataSource;
    qryNOTA_FISCALFPG_DESCRICAO: TStringField;
    qryNOTA_FISCALFPG_NR_PARCELAS: TIntegerField;
    qryNOTA_FISCALCLI_NACIONALIDADE: TStringField;
    qryNOTA_FISCALCLI_ESTADO_CIVIL: TStringField;
    qryNOTA_FISCALCLI_PROFISSAO: TStringField;
    qryRECEBIMENTOREC_ABERTO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMContrato: TDMContrato;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
