unit UDMImpressora;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMImpressora = class(TDataModule)
    fdtrnsImpressora: TFDTransaction;
    fdqryTB_IMPRESSORA: TFDQuery;
    dsTB_IMPRESSORA: TDataSource;
    fdqryTB_IMPRESSORAIMP_ID: TIntegerField;
    fdqryTB_IMPRESSORAIMP_EMPRESA: TIntegerField;
    fdqryTB_IMPRESSORAIMP_DESCRICAO: TStringField;
    fdqryTB_IMPRESSORAIMP_CAMINHO: TStringField;
    fdqryTB_IMPRESSORAIMP_STATUS: TStringField;
    fdqryPESQUISA_IMPRESSORA: TFDQuery;
    fdqryPESQUISA_IMPRESSORAIMP_ID: TIntegerField;
    fdqryPESQUISA_IMPRESSORAIMP_EMPRESA: TIntegerField;
    fdqryPESQUISA_IMPRESSORAIMP_DESCRICAO: TStringField;
    fdqryPESQUISA_IMPRESSORAIMP_CAMINHO: TStringField;
    fdqryPESQUISA_IMPRESSORAIMP_STATUS: TStringField;
    dsPESQUISA_IMPRESSORA: TDataSource;
    fdqryLISTA_IMPRESSORA: TFDQuery;
    fdqryLISTA_IMPRESSORAIMP_ID: TIntegerField;
    fdqryLISTA_IMPRESSORAIMP_EMPRESA: TIntegerField;
    fdqryLISTA_IMPRESSORAIMP_DESCRICAO: TStringField;
    fdqryLISTA_IMPRESSORAIMP_CAMINHO: TStringField;
    fdqryLISTA_IMPRESSORAIMP_STATUS: TStringField;
    dsLISTA_IMPRESSORA: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMImpressora: TDMImpressora;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
