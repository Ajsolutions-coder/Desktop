unit UDMGrade;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMGrade = class(TDataModule)
    fdqryPESQUISA_GRADE: TFDQuery;
    fdqryGRA_ID: TIntegerField;
    fdqryGRA_DESCRICAO: TStringField;
    fdqryGRA_EMPRESA: TIntegerField;
    dsPESQUISA_GRADE: TDataSource;
    fdtrnsGrade: TFDTransaction;
    fdqryLISTA_GRADE: TFDQuery;
    fdqryLISTA_GRADEGRA_ID: TIntegerField;
    fdqryLISTA_GRADEGRA_DESCRICAO: TStringField;
    fdqryLISTA_GRADEGRA_EMPRESA: TIntegerField;
    fdqryTB_GRADE: TFDQuery;
    fdqryTB_GRADEGRA_EMPRESA: TIntegerField;
    fdqryTB_GRADEGRA_ID: TIntegerField;
    fdqryTB_GRADEGRA_DESCRICAO: TStringField;
    dsLISTA_GRADE: TDataSource;
    dsTB_GRADE: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMGrade: TDMGrade;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
