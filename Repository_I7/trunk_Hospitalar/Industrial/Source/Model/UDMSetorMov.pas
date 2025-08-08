unit UDMSetorMov;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSetorMov = class(TDataModule)
    fdtrnsSetorMov: TFDTransaction;
    fdqryLISTA_SETOR_MOV: TFDQuery;
    fdqryTB_SETOR_MOV: TFDQuery;
    dsLISTA_SETOR_MOV: TDataSource;
    dsTB_SETOR_MOV: TDataSource;
    fdqryTB_SETOR_MOVTIPM_EMPRESA: TIntegerField;
    fdqryTB_SETOR_MOVTIPM_ID: TIntegerField;
    fdqryTB_SETOR_MOVTIPM_STATUS: TStringField;
    fdqryTB_SETOR_MOVTIPM_DESCRICAO: TStringField;
    fdqryLISTA_SETOR_MOVTIPM_ID: TIntegerField;
    fdqryLISTA_SETOR_MOVTIPM_STATUS: TStringField;
    fdqryLISTA_SETOR_MOVTIPM_DESCRICAO: TStringField;
    fdqryPESQUISA_SETOR: TFDQuery;
    dsPESQUISA_SETOR: TDataSource;
    fdqryPESQUISA_SETORTIPM_ID: TIntegerField;
    fdqryPESQUISA_SETORTIPM_DESCRICAO: TStringField;
    fdqryPESQUISA_EMPRESA: TFDQuery;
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
    dsPESQUISA_EMPRESA: TDataSource;
    fdqryTB_SETOR_MOVTIPM_EMPRESA_COPIA: TIntegerField;
    fdqryTB_SETOR_MOVTIPM_PRECO_USAR: TStringField;
    fdqryLISTA_SETOR_MOVTIPM_PRECO_USAR: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSetorMov: TDMSetorMov;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
