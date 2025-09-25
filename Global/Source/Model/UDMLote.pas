unit UDMLote;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMLote = class(TDataModule)
    fdtrnsLote: TFDTransaction;
    fdqryLISTA_LOTE: TFDQuery;
    fdqryTB_LOTE: TFDQuery;
    dsLISTA_LOTE: TDataSource;
    dsTB_LOTE: TDataSource;
    fdqryLISTA_LOTELOT_EMPRESA: TIntegerField;
    fdqryLISTA_LOTELOT_PRODUTO: TIntegerField;
    fdqryLISTA_LOTELOT_NUMERO: TStringField;
    fdqryLISTA_LOTELOT_DT_FABRICACAO: TDateField;
    fdqryLISTA_LOTELOT_DT_VALIDADE: TDateField;
    fdqryLISTA_LOTELOT_COD_AGREGACAO: TIntegerField;
    fdqryLISTA_LOTELOT_QUANTIDADE: TBCDField;
    fdqryTB_LOTELOT_EMPRESA: TIntegerField;
    fdqryTB_LOTELOT_PRODUTO: TIntegerField;
    fdqryTB_LOTELOT_NUMERO: TStringField;
    fdqryTB_LOTELOT_DT_FABRICACAO: TDateField;
    fdqryTB_LOTELOT_DT_VALIDADE: TDateField;
    fdqryTB_LOTELOT_COD_AGREGACAO: TIntegerField;
    fdqryTB_LOTELOT_QUANTIDADE: TBCDField;
    fdqryPESQUISA_LOTE: TFDQuery;
    dsPESQUISA_LOTE: TDataSource;
    fdqryPESQUISA_LOTELOT_NUMERO: TStringField;
    fdqryPESQUISA_LOTELOT_DT_FABRICACAO: TDateField;
    fdqryPESQUISA_LOTELOT_DT_VALIDADE: TDateField;
    fdqryPESQUISA_LOTELOT_COD_AGREGACAO: TIntegerField;
    fdqryPESQUISA_LOTELOT_QUANTIDADE: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMLote: TDMLote;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
