unit UDMSeguradora;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSeguradora = class(TDataModule)
    fdtrnsSeguradora: TFDTransaction;
    fdqryTB_SEGURADORA: TFDQuery;
    fdqryTB_SEGURADORASEG_EMPRESA: TIntegerField;
    fdqryTB_SEGURADORASEG_ID: TIntegerField;
    fdqryTB_SEGURADORASEG_NOME: TStringField;
    fdqryTB_SEGURADORASEG_CNPJ: TStringField;
    fdqryTB_SEGURADORASEG_APOLICE: TStringField;
    fdqryTB_SEGURADORASEG_STATUS: TStringField;
    dsTB_SEGURADORA: TDataSource;
    fdqryPESQUISA_SEGURADORA: TFDQuery;
    fdqryPESQUISA_SEGURADORASEG_ID: TIntegerField;
    fdqryPESQUISA_SEGURADORASEG_NOME: TStringField;
    fdqryPESQUISA_SEGURADORASEG_CNPJ: TStringField;
    fdqryPESQUISA_SEGURADORASEG_APOLICE: TStringField;
    fdqryPESQUISA_SEGURADORASEG_STATUS: TStringField;
    dsPESQUISA_SEGURADORA: TDataSource;
    fdqryLISTA_SEGURADORA: TFDQuery;
    fdqryLISTA_SEGURADORASEG_ID: TIntegerField;
    fdqryLISTA_SEGURADORASEG_NOME: TStringField;
    fdqryLISTA_SEGURADORASEG_CNPJ: TStringField;
    fdqryLISTA_SEGURADORASEG_APOLICE: TStringField;
    fdqryLISTA_SEGURADORASEG_STATUS: TStringField;
    dsLISTA_SEGURADORA: TDataSource;
    fdqryTB_SEGURADORASEG_AVERBACAO: TStringField;
    fdqryTB_SEGURADORASEG_PRINCIPAL: TStringField;
    fdqryLISTA_SEGURADORASEG_PRINCIPAL: TStringField;
    fdqryLISTA_SEGURADORASEG_AVERBACAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSeguradora: TDMSeguradora;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
