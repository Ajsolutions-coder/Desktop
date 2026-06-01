unit UDMFormula;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMFormula = class(TDataModule)
    fdtransFormula: TFDTransaction;
    fdqryPESQUISA_FORMULA: TFDQuery;
    fdqryPESQUISA_FORMULAFRM_ID: TIntegerField;
    fdqryPESQUISA_FORMULAFRM_TITULO: TStringField;
    fdqryPESQUISA_FORMULAFRM_DESCRICAO: TMemoField;
    fdqryPESQUISA_FORMULAFRM_FORMULA: TMemoField;
    dsPESQUISA_FORMULA: TDataSource;
    fdqryTB_FORMULA: TFDQuery;
    dsLISTA_FORMULA: TDataSource;
    fdqryPESQUISA_FORMULAFRM_STATUS: TStringField;
    fdqryTB_FORMULAFRM_STATUS: TStringField;
    fdqryTB_FORMULAFRM_ID: TIntegerField;
    fdqryTB_FORMULAFRM_TITULO: TStringField;
    fdqryTB_FORMULAFRM_DESCRICAO: TMemoField;
    fdqryTB_FORMULAFRM_FORMULA: TMemoField;
    fdqryLISTA_FORMULA: TFDQuery;
    fdqryLISTA_FORMULAFRM_STATUS: TStringField;
    fdqryLISTA_FORMULAFRM_ID: TIntegerField;
    fdqryLISTA_FORMULAFRM_TITULO: TStringField;
    fdqryLISTA_FORMULAFRM_DESCRICAO: TMemoField;
    fdqryLISTA_FORMULAFRM_FORMULA: TMemoField;
    dsTB_FORMULA: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFormula: TDMFormula;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
