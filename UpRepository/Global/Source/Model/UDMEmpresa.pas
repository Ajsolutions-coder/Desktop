unit UDMEmpresa;

interface

uses
  System.Classes,
  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, ACBrBase, ACBrDFe, ACBrNFe;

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
    fdqryPESQUISA_EMPRESA: TFDQuery;
    dsPESQUISA_EMPRESA: TDataSource;
    fdqryPESQUISA_EMPRESAEMP_ID: TIntegerField;
    fdqryPESQUISA_EMPRESAEMP_FANTASIA: TStringField;
    fdqryPESQUISA_EMPRESAEMP_RAZAO_SOCIAL: TStringField;
    fdqryPESQUISA_EMPRESAEMP_CNPJ: TStringField;
    fdqryPESQUISA_EMPRESAEMP_IE: TStringField;
    fdqryPESQUISA_EMPRESAEMP_ENDERECO: TStringField;
    fdqryPESQUISA_EMPRESAEMP_COMPLEMENTO: TStringField;
    fdqryPESQUISA_EMPRESAEMP_NUMERO: TStringField;
    fdqryPESQUISA_EMPRESAEMP_BAIRRO: TStringField;
    fdqryPESQUISA_EMPRESAEMP_CIDADE: TIntegerField;
    fdqryPESQUISA_EMPRESAEMP_CEP: TStringField;
    fdqryPESQUISA_EMPRESAEMP_TELEFONE: TStringField;
    fdqryPESQUISA_EMPRESAEMP_FAX: TStringField;
    fdqryPESQUISA_EMPRESAEMP_CELULAR: TStringField;
    fdqryPESQUISA_EMPRESAEMP_EMAIL: TStringField;
    fdqryPESQUISA_EMPRESAEMP_CONTATO: TStringField;
    fdqryPESQUISA_EMPRESAEMP_DT_INSTITUICAO: TDateField;
    fdqryPESQUISA_EMPRESAEMP_OBSERVACAO: TStringField;
    fdqryLISTA_EMPRESAEMP_DEMO: TStringField;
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
    fdqryTB_EMPRESAEMP_TIPO: TStringField;
    fdqryTB_EMPRESAEMP_EMPRESA_MATRIZ: TIntegerField;
    fdqryTB_EMPRESAEMP_TIPO_EMPRESA: TStringField;
    fdqryTB_EMPRESAEMP_DEMO: TStringField;
    fdqryTB_EMPRESAEMP_SERIAL: TStringField;
    fdqryTB_EMPRESAEMP_URL_ATUALIZACAO: TStringField;
    fdqryTB_EMPRESAEMP_URL_VERSAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMEmpresa: TDMEmpresa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
