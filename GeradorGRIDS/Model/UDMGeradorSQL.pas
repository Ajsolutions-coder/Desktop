unit UDMGeradorSQL;

interface

uses
  System.SysUtils, System.Classes, frxClass, frxFDComponents, FireDAC.Stan.Intf,
  FireDAC.Comp.Client, frxDMPExport, frxExportImage, frxExportCSV, frxExportPDF,
  frxExportHTML, frxExportText, frxExportRTF, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,

  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, frxExportMail, FireDAC.UI.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.FB, FireDAC.Phys.FBDef,
  FireDAC.VCLUI.Wait;

type
  TDMGeradorSQL = class(TDataModule)
    fdtrnsSQL: TFDTransaction;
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
    fdqry_relatoriosTIMER: TIntegerField;
    fdqry_relatorioTIMER: TIntegerField;
    fdqry_relatoriosGRID: TMemoField;
    fdqry_relatorioGRID: TMemoField;
    fdqry_relatoriosGRAFICO: TMemoField;
    fdqry_relatorioGRAFICO: TMemoField;
    fdqry_novo: TFDQuery;
    DSqry_novo: TDataSource;
    fdqry_relatoriosALERTA: TStringField;
    fdqry_relatorioALERTA: TStringField;
    fdqry_relatoriosEXPORTAR: TStringField;
    fdqry_relatoriosULTIMA_ALTERACAO: TSQLTimeStampField;
    fdqryPESQUISA_SQL: TFDQuery;
    dsPESQUISA_SQL: TDataSource;
    fdqryPESQUISA_SQLCDARQUIVO: TStringField;
    fdqryPESQUISA_SQLCDPASTAMAE: TStringField;
    fdqryPESQUISA_SQLNOME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
    var
    vId: Integer;
    vVariosIds: String;
  end;

var
  DMGeradorSQL: TDMGeradorSQL;
implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;


{$R *.dfm}

end.
