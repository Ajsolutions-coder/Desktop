unit UDMConvenio;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMConvenio = class(TDataModule)
    fdtrnsConvenio: TFDTransaction;
    fdqryLISTA_CONVENIO: TFDQuery;
    fdqryTB_CONVENIO: TFDQuery;
    dsLISTA_CONVENIO: TDataSource;
    dsTB_CONVENIO: TDataSource;
    fdqryLISTA_CONVENIOCON_EMPRESA: TIntegerField;
    fdqryLISTA_CONVENIOCON_ID: TIntegerField;
    fdqryLISTA_CONVENIOCON_DESCRICAO: TStringField;
    fdqryTB_CONVENIOCON_EMPRESA: TIntegerField;
    fdqryTB_CONVENIOCON_ID: TIntegerField;
    fdqryTB_CONVENIOCON_DESCRICAO: TStringField;
    fdqryPESQUISA_CONVENIO: TFDQuery;
    dsPESQUISA_CONVENIO: TDataSource;
    fdqryPESQUISA_CONVENIOCON_ID: TIntegerField;
    fdqryPESQUISA_CONVENIOCON_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMConvenio: TDMConvenio;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
