unit UDMMsgFiscal;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Phys.Intf, FireDAC.DApt.Intf;

type
  TDMMsgFiscal = class(TDataModule)
    fdtrnsMsgFiscal: TFDTransaction;
    fdqryTB_MSG_FISCAL: TFDQuery;
    dsTB_MSG_FISCAL: TDataSource;
    fdqryPESQUISA_MSG_FISCAL: TFDQuery;
    fdqryTB_MSG_FISCALMSG_ID: TIntegerField;
    fdqryTB_MSG_FISCALMSG_DESCRICAO: TStringField;
    fdqryPESQUISA_MSG_FISCALMSG_ID: TIntegerField;
    fdqryPESQUISA_MSG_FISCALMSG_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMMsgFiscal: TDMMsgFiscal;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
