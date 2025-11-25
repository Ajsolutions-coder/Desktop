unit UDMCostureiro;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCostureiro = class(TDataModule)
    fdtransCostureiro: TFDTransaction;
    fdqryLISTA_COSTUREIRO: TFDQuery;
    dsLISTA_COSTUREIRO: TDataSource;
    fdqryTB_COSTUREIRO: TFDQuery;
    dsTB_COSTUREIRO: TDataSource;
    fdqryPESQUISA_COSTUREIRO: TFDQuery;
    dsPESQUISA_COSTUREIRO: TDataSource;
    fdqryLISTA_COSTUREIROCOST_EMPRESA: TIntegerField;
    fdqryLISTA_COSTUREIROCOST_ID: TIntegerField;
    fdqryLISTA_COSTUREIROCOST_NOME: TStringField;
    fdqryTB_COSTUREIROCOST_EMPRESA: TIntegerField;
    fdqryTB_COSTUREIROCOST_ID: TIntegerField;
    fdqryTB_COSTUREIROCOST_NOME: TStringField;
    fdqryPESQUISA_COSTUREIROCOST_EMPRESA: TIntegerField;
    fdqryPESQUISA_COSTUREIROCOST_ID: TIntegerField;
    fdqryPESQUISA_COSTUREIROCOST_NOME: TStringField;
    fdqryLISTA_COSTUREIROCOST_LOCAL: TStringField;
    fdqryTB_COSTUREIROCOST_LOCAL: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCostureiro: TDMCostureiro;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
