unit UDMGeradorRelatorios;

interface

uses
  System.SysUtils, System.Classes, frxClass, frxFDComponents, FireDAC.Stan.Intf,
  FireDAC.Comp.Client, frxDMPExport, frxExportImage, frxExportCSV, frxExportPDF,
  frxExportHTML, frxExportText, frxExportRTF, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,

  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, frxExportMail, frxExportBaseDialog, frxExportXLSX,
  frxExportXLS;

type
  TDMGeradorRelatorios = class(TDataModule)
    frxBMPExport1: TfrxBMPExport;
    frxJPEGExport1: TfrxJPEGExport;
    frxTIFFExport1: TfrxTIFFExport;
    frxRTFExport1: TfrxRTFExport;
    frxSimpleTextExport1: TfrxSimpleTextExport;
    frxHTMLExport1: TfrxHTMLExport;
    frxPDFExport1: TfrxPDFExport;
    frxCSVExport1: TfrxCSVExport;
    frxGIFExport1: TfrxGIFExport;
    frxDotMatrixExport1: TfrxDotMatrixExport;
    frxPreview: TfrxReport;
    fdtrnsRel: TFDTransaction;
    fdqry_relatorio: TFDQuery;
    fdqry_relatorioCDARQUIVO: TStringField;
    fdqry_relatorioCDPASTAMAE: TStringField;
    fdqry_relatorioNOME: TStringField;
    fdqry_relatorioDESCRICAO: TStringField;
    fdqry_relatorioARQUIVO: TBlobField;
    fdqry_relatorios: TFDQuery;
    fdqry_relatoriosCDARQUIVO: TStringField;
    fdqry_relatoriosCDPASTAMAE: TStringField;
    fdqry_relatoriosNOME: TStringField;
    fdqry_relatoriosDESCRICAO: TStringField;
    fdqry_relatoriosARQUIVO: TBlobField;
    fdqry_ultimotagpasta: TFDQuery;
    fdqry_ultimotagpastaMAIORPASTA: TStringField;
    fdqry_ultimotagrel: TFDQuery;
    fdqry_relatoriosNOME_PASTA: TStringField;
    frxXLSExport1: TfrxXLSExport;
    frxXLSXExport1: TfrxXLSXExport;
    fdqry_ultimotagrelMAIORPASTA: TStringField;
    fdqry_relatoriosEXPORTAR: TStringField;
    fdqry_relatoriosPERIODO_APP: TStringField;
    fdqry_relatoriosVENDEDOR_APP: TStringField;
    fdqry_relatoriosCLIENTE_APP: TStringField;
    fdqry_relatoriosEMPRESA_APP: TStringField;
    fdqry_relatorioEXPORTAR: TStringField;
    fdqry_relatorioPERIODO_APP: TStringField;
    fdqry_relatorioVENDEDOR_APP: TStringField;
    fdqry_relatorioCLIENTE_APP: TStringField;
    fdqry_relatorioEMPRESA_APP: TStringField;
    fdqry_relatorioULTIMA_ALTERACAO: TSQLTimeStampField;
    fdqry_relatoriosULTIMA_ALTERACAO: TSQLTimeStampField;
    frxFDComponents1: TfrxFDComponents;
    function frxPreviewUserFunction(const MethodName: string;
      var Params: Variant): Variant;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMGeradorRelatorios: TDMGeradorRelatorios;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal;

{$R *.dfm}

function TDMGeradorRelatorios.frxPreviewUserFunction(const MethodName: string;
  var Params: Variant): Variant;
begin
  if Uppercase(MethodName) = 'VALORPOREXTENSO' then
    Result := TGlobal.getInstance.valorPorExtenso(Params[0]);

  if Uppercase(MethodName) = 'FRFILEEXISTS' then
    Result := TGlobal.getInstance.FrFileExists(Params[0]);

  if Uppercase(MethodName) = 'EXECUTARSQL' then
    Result := TGlobal.getInstance.ExecutarSQL(Params[0]);

end;

end.
