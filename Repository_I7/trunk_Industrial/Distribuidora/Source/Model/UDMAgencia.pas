unit UDMAgencia;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMAgencia = class(TDataModule)
    fdtrnsAgencia: TFDTransaction;
    fdqryLISTA_AGENCIA: TFDQuery;
    fdqryTB_AGENCIA: TFDQuery;
    dsLISTA_AGENCIA: TDataSource;
    dsTB_AGENCIA: TDataSource;
    fdqryLISTA_AGENCIABCA_CODIGO_BANCO: TStringField;
    fdqryLISTA_AGENCIABCA_CODIGO_AGENCIA: TStringField;
    fdqryLISTA_AGENCIABCA_NOME_AGENCIA: TStringField;
    fdqryLISTA_AGENCIABCA_ENDERECO: TStringField;
    fdqryLISTA_AGENCIABCA_NUMERO: TStringField;
    fdqryLISTA_AGENCIABCA_COMPLEMENTO: TStringField;
    fdqryLISTA_AGENCIABCA_BAIRRO: TStringField;
    fdqryLISTA_AGENCIABCA_CEP: TStringField;
    fdqryLISTA_AGENCIABCA_CIDADE: TIntegerField;
    fdqryLISTA_AGENCIABCA_TELEFONE: TStringField;
    fdqryLISTA_AGENCIABCA_DATA_INICIO: TDateField;
    fdqryLISTA_AGENCIABCA_GERENTE: TStringField;
    fdqryLISTA_AGENCIABCO_NOME_BANCO: TStringField;
    fdqryTB_AGENCIABCA_CODIGO_BANCO: TStringField;
    fdqryTB_AGENCIABCA_CODIGO_AGENCIA: TStringField;
    fdqryTB_AGENCIABCA_NOME_AGENCIA: TStringField;
    fdqryTB_AGENCIABCA_ENDERECO: TStringField;
    fdqryTB_AGENCIABCA_NUMERO: TStringField;
    fdqryTB_AGENCIABCA_COMPLEMENTO: TStringField;
    fdqryTB_AGENCIABCA_BAIRRO: TStringField;
    fdqryTB_AGENCIABCA_CEP: TStringField;
    fdqryTB_AGENCIABCA_CIDADE: TIntegerField;
    fdqryTB_AGENCIABCA_TELEFONE: TStringField;
    fdqryTB_AGENCIABCA_DATA_INICIO: TDateField;
    fdqryTB_AGENCIABCA_GERENTE: TStringField;
    fdqryPESQUISAR_AGENCIA: TFDQuery;
    dsPESQUISAR_AGENCIA: TDataSource;
    fdqryPESQUISAR_AGENCIABCA_CODIGO_BANCO: TStringField;
    fdqryPESQUISAR_AGENCIABCA_CODIGO_AGENCIA: TStringField;
    fdqryPESQUISAR_AGENCIABCA_NOME_AGENCIA: TStringField;
    fdqryPESQUISAR_AGENCIABCO_NOME_BANCO: TStringField;
    fdqryTB_AGENCIABCA_CNPJ: TStringField;
    fdqryTB_AGENCIABCA_IE: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAgencia: TDMAgencia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
