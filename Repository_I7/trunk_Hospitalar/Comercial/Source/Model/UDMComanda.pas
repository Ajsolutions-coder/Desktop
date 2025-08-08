unit UDMComanda;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Comp.Client, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet;

type
  TDMComanda = class(TDataModule)
    fdtrnsComanda: TFDTransaction;
    fdqryLISTA_COMANDA: TFDQuery;
    fdqryLISTA_COMANDACOM_EMPRESA: TIntegerField;
    fdqryLISTA_COMANDACOM_ID: TIntegerField;
    fdqryLISTA_COMANDACOM_NUMERO: TIntegerField;
    fdqryLISTA_COMANDACOM_STATUS: TStringField;
    fdqryLISTA_COMANDAORC_ID: TIntegerField;
    fdqryLISTA_COMANDAORC_VALOR_TOTAL: TBCDField;
    fdqryLISTA_COMANDAVDR_RSOCIAL_NOME: TStringField;
    dsLISTA_COMANDA: TDataSource;
    fdqryTB_COMANDA: TFDQuery;
    dsTB_COMANDA: TDataSource;
    fdqryTB_COMANDACOM_EMPRESA: TIntegerField;
    fdqryTB_COMANDACOM_ID: TIntegerField;
    fdqryTB_COMANDACOM_NUMERO: TIntegerField;
    fdqryTB_COMANDACOM_PEDIDO: TIntegerField;
    fdqryTB_COMANDACOM_STATUS: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMComanda: TDMComanda;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
