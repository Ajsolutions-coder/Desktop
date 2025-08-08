unit UDMExportaProdutoTXT;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMExportaProdutoTXT = class(TDataModule)
    fdtrnsExportaProdutoTXT: TFDTransaction;
    fdqryLISTA_ExportaProdutoTXT: TFDQuery;
    fdqryTB_EXPORTA_PRODUTO_TXT: TFDQuery;
    dsLISTA_ExportaProdutoTXT: TDataSource;
    dsTB_EXPORTA_PRODUTO_TXT: TDataSource;
    fdqryLISTA_ExportaProdutoTXTPTXT_EMPRESA: TIntegerField;
    fdqryLISTA_ExportaProdutoTXTPTXT_ID: TIntegerField;
    fdqryLISTA_ExportaProdutoTXTPTXT_USUARIO: TIntegerField;
    fdqryLISTA_ExportaProdutoTXTPTXT_EMISSAO: TDateField;
    fdqryLISTA_ExportaProdutoTXTPTXT_HORA: TTimeField;
    fdqryTB_EXPORTA_PRODUTO_TXTPTXT_EMPRESA: TIntegerField;
    fdqryTB_EXPORTA_PRODUTO_TXTPTXT_ID: TIntegerField;
    fdqryTB_EXPORTA_PRODUTO_TXTPTXT_USUARIO: TIntegerField;
    fdqryTB_EXPORTA_PRODUTO_TXTPTXT_EMISSAO: TDateField;
    fdqryTB_EXPORTA_PRODUTO_TXTPTXT_HORA: TTimeField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMExportaProdutoTXT: TDMExportaProdutoTXT;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
