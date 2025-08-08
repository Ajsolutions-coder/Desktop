unit UDMExportaClienteTXT;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef,
  FireDAC.VCLUI.Wait;

type
  TDMExportaClienteTXT = class(TDataModule)
    fdtrnsExportaClienteTXT: TFDTransaction;
    fdqryLISTA_ExportaClienteTXT: TFDQuery;
    fdqryTB_EXPORTA_CLIENTE_TXT: TFDQuery;
    dsLISTA_ExportaClienteTXT: TDataSource;
    dsTB_EXPORTA_CLIENTE_TXT: TDataSource;
    fdqryLISTA_ExportaClienteTXTCTXT_EMPRESA: TIntegerField;
    fdqryLISTA_ExportaClienteTXTCTXT_ID: TIntegerField;
    fdqryLISTA_ExportaClienteTXTCTXT_USUARIO: TIntegerField;
    fdqryLISTA_ExportaClienteTXTCTXT_EMISSAO: TDateField;
    fdqryLISTA_ExportaClienteTXTCTXT_HORA: TTimeField;
    fdqryTB_EXPORTA_CLIENTE_TXTCTXT_EMPRESA: TIntegerField;
    fdqryTB_EXPORTA_CLIENTE_TXTCTXT_ID: TIntegerField;
    fdqryTB_EXPORTA_CLIENTE_TXTCTXT_USUARIO: TIntegerField;
    fdqryTB_EXPORTA_CLIENTE_TXTCTXT_EMISSAO: TDateField;
    fdqryTB_EXPORTA_CLIENTE_TXTCTXT_HORA: TTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMExportaClienteTXT: TDMExportaClienteTXT;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
