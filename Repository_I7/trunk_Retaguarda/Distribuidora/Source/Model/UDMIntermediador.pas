unit UDMIntermediador;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMIntermediador = class(TDataModule)
    fdtrnsIntermediador: TFDTransaction;
    fdqryLISTA_INTERMEDIADOR: TFDQuery;
    fdqryTB_INTERMEDIADOR: TFDQuery;
    dsLISTA_INTERMEDIADOR: TDataSource;
    dsTB_INTERMEDIADOR: TDataSource;
    fdqryLISTA_INTERMEDIADORINT_STATUS: TStringField;
    fdqryLISTA_INTERMEDIADORINT_ID: TIntegerField;
    fdqryLISTA_INTERMEDIADORINT_CNPJ_CPF: TStringField;
    fdqryLISTA_INTERMEDIADORINT_RAZAO_SOCIAL: TStringField;
    fdqryTB_INTERMEDIADORINT_EMPRESA: TIntegerField;
    fdqryTB_INTERMEDIADORINT_ID: TIntegerField;
    fdqryTB_INTERMEDIADORINT_CNPJ_CPF: TStringField;
    fdqryTB_INTERMEDIADORINT_RAZAO_SOCIAL: TStringField;
    fdqryTB_INTERMEDIADORINT_STATUS: TStringField;
    fdqryPESQUISA_INTERMEDIADOR: TFDQuery;
    StringField1: TStringField;
    IntegerField1: TIntegerField;
    StringField2: TStringField;
    StringField3: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMIntermediador: TDMIntermediador;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
