unit UDMGeradorRelatorios;

interface

uses
  System.SysUtils, System.Classes, frxClass, frxFDComponents, FireDAC.Stan.Intf,
  FireDAC.Comp.Client, frxDMPExport, frxExportImage, frxExportCSV, frxExportPDF,
  frxExportHTML, frxExportText, frxExportRTF, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,

  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, frxExportMail, frxExportBaseDialog;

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
    frxFDComponents1: TfrxFDComponents;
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
    fdqry_ultimotagrelMAIORPASTA: TStringField;
    fdqry_relatoriosNOME_PASTA: TStringField;
    frxPreview: TfrxReport;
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

uses UDMBase, UClassGlobal, uBotDAO;

{$R *.dfm}

function TDMGeradorRelatorios.frxPreviewUserFunction(const MethodName: string;
  var Params: Variant): Variant;
begin
//  if Uppercase(MethodName) = 'VALORPOREXTENSO' then
//    Result := TGlobal.getInstance.valorPorExtenso(Params[0]);
end;

end.
