unit UDMEmpresa;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMEmpresa = class(TDataModule)
    fdtrnsEmpresa: TFDTransaction;
    fdqryTB_EMPRESA: TFDQuery;
    fdqryLISTA_EMPRESA: TFDQuery;
    dsLISTA_EMPRESA: TDataSource;
    dsTB_EMPRESA: TDataSource;
    fdqryLISTA_EMPRESAEMP_ID: TIntegerField;
    fdqryLISTA_EMPRESAEMP_FANTASIA: TStringField;
    fdqryLISTA_EMPRESAEMP_RAZAO_SOCIAL: TStringField;
    fdqryLISTA_EMPRESAEMP_CNPJ: TStringField;
    fdqryLISTA_EMPRESAEMP_IE: TStringField;
    fdqryLISTA_EMPRESAEMP_ENDERECO: TStringField;
    fdqryLISTA_EMPRESAEMP_COMPLEMENTO: TStringField;
    fdqryLISTA_EMPRESAEMP_NUMERO: TStringField;
    fdqryLISTA_EMPRESAEMP_BAIRRO: TStringField;
    fdqryLISTA_EMPRESAEMP_CIDADE: TIntegerField;
    fdqryLISTA_EMPRESAEMP_CEP: TStringField;
    fdqryLISTA_EMPRESAEMP_TELEFONE: TStringField;
    fdqryLISTA_EMPRESAEMP_FAX: TStringField;
    fdqryLISTA_EMPRESAEMP_CELULAR: TStringField;
    fdqryLISTA_EMPRESAEMP_EMAIL: TStringField;
    fdqryLISTA_EMPRESAEMP_CONTATO: TStringField;
    fdqryLISTA_EMPRESAEMP_DT_INSTITUICAO: TDateField;
    fdqryLISTA_EMPRESAEMP_OBSERVACAO: TStringField;
    fdqryTB_EMPRESAEMP_ID: TIntegerField;
    fdqryTB_EMPRESAEMP_FANTASIA: TStringField;
    fdqryTB_EMPRESAEMP_RAZAO_SOCIAL: TStringField;
    fdqryTB_EMPRESAEMP_CNPJ: TStringField;
    fdqryTB_EMPRESAEMP_IE: TStringField;
    fdqryTB_EMPRESAEMP_ENDERECO: TStringField;
    fdqryTB_EMPRESAEMP_COMPLEMENTO: TStringField;
    fdqryTB_EMPRESAEMP_NUMERO: TStringField;
    fdqryTB_EMPRESAEMP_BAIRRO: TStringField;
    fdqryTB_EMPRESAEMP_CIDADE: TIntegerField;
    fdqryTB_EMPRESAEMP_CEP: TStringField;
    fdqryTB_EMPRESAEMP_TELEFONE: TStringField;
    fdqryTB_EMPRESAEMP_FAX: TStringField;
    fdqryTB_EMPRESAEMP_CELULAR: TStringField;
    fdqryTB_EMPRESAEMP_EMAIL: TStringField;
    fdqryTB_EMPRESAEMP_CONTATO: TStringField;
    fdqryTB_EMPRESAEMP_DT_INSTITUICAO: TDateField;
    fdqryTB_EMPRESAEMP_OBSERVACAO: TStringField;
    fdqryTB_EMP_CONF_NFE: TFDQuery;
    dsTB_EMP_CONF_NFE: TDataSource;
    fdqryTB_EMP_CONF_NFEEMPN_EMPRESA: TIntegerField;
    fdqryTB_EMP_CONF_NFEEMPN_GERAL_FORMA_EMISSAO: TIntegerField;
    fdqryTB_EMP_CONF_NFEEMPN_GERAL_LOGO: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_GERAL_SALVAR_RESPOSTA: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_RESPOSTA: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_GERAL_ARQUIVOS_SCHEMA: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_CAMINHO: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SERIAL: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_CERTIFICADO_SENHA: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_WS_UF: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_WS_AMBIENTE: TIntegerField;
    fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_HOST: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_PORTA: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_USUARIO: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_WS_PROXY_SENHA: TStringField;
    fdqryTB_EMP_CONF_NFEEMPN_DT_HR_CONT: TSQLTimeStampField;
    fdqryTB_EMP_CONF_NFEEMPN_MOTIVO_CONT: TStringField;
    fdqryTB_EMPRESAEMP_CRT: TIntegerField;
    fdqryTB_EMPRESAEMP_TIPO: TStringField;
    fdqryTB_EMP_CONTADOR: TFDQuery;
    dsTB_EMP_CONTADOR: TDataSource;
    fdqryTB_EMP_CONTADORECON_EMPRESA: TIntegerField;
    fdqryTB_EMP_CONTADORECON_NOME: TStringField;
    fdqryTB_EMP_CONTADORECON_CPF: TStringField;
    fdqryTB_EMP_CONTADORECON_CNPJ: TStringField;
    fdqryTB_EMP_CONTADORECON_CRC: TStringField;
    fdqryTB_EMP_CONTADORECON_ENDERECO: TStringField;
    fdqryTB_EMP_CONTADORECON_NUMERO: TStringField;
    fdqryTB_EMP_CONTADORECON_COMPLEMENTO: TStringField;
    fdqryTB_EMP_CONTADORECON_BAIRRO: TStringField;
    fdqryTB_EMP_CONTADORECON_TELEFONE: TStringField;
    fdqryTB_EMP_CONTADORECON_FAX: TStringField;
    fdqryTB_EMP_CONTADORECON_EMAIL: TStringField;
    fdqryTB_EMP_CONTADORECON_CIDADE: TIntegerField;
    fdqryTB_EMP_CONTADORECON_CEP: TStringField;
    fdqryTB_EMPRESAEMP_EMPRESA_MATRIZ: TIntegerField;
    fdqryPESQUISA_EMPRESA: TFDQuery;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    StringField7: TStringField;
    StringField8: TStringField;
    IntegerField2: TIntegerField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    StringField14: TStringField;
    DateField1: TDateField;
    StringField15: TStringField;
    dsPESQUISA_EMPRESA: TDataSource;
    fdqryTB_EMPRESAEMP_CAMINHO_DOC_FISCAIS: TStringField;
    fdqryEMPRESAS_HERANCA: TFDQuery;
    fdqryEMPRESAS_HERANCAEMPC_EMPRESA: TIntegerField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_EMPRESA_HERDA: TIntegerField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_CLIENTE: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_PRODUTO: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_VENDEDOR: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_TRANSPORTADOR: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_FORNECEDOR: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_TABELA: TStringField;
    fdqryEMPRESAS_HERANCAEMPC_HERDA_FORMA_PAGTO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMEmpresa: TDMEmpresa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UDMCidade;

{$R *.dfm}

end.
