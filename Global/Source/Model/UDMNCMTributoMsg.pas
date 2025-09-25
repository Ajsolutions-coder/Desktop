unit UDMNCMTributoMsg;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Phys.Intf, FireDAC.DApt.Intf;

type
  TDMNCMTributoMsg = class(TDataModule)
    fdtrnsNCMTributoMsg: TFDTransaction;
    fdqryTB_NCM_TRIBUTO_MSG: TFDQuery;
    dsTB_NCM_TRIBUTO_MSG: TDataSource;
    fdqryTB_NCM_TRIBUTO_MSGNMSG_ID: TIntegerField;
    fdqryTB_NCM_TRIBUTO_MSGNMSG_MENSAGEM: TStringField;
    fdqryPESQUISA_NCM_TRIBUTO_MSG: TFDQuery;
    fdqryPESQUISA_NCM_TRIBUTO_MSGNMSG_ID: TIntegerField;
    fdqryPESQUISA_NCM_TRIBUTO_MSGNMSG_MENSAGEM: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNCMTributoMsg: TDMNCMTributoMsg;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
