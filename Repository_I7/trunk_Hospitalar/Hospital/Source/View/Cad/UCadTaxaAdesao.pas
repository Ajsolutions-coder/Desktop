unit UCadTaxaAdesao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxControls, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, dxBarBuiltInMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, cxImageList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxProgressBar, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, cxButtons;

type
  TfrmCadTaxaAdesao = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1REC_OBSERVACAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      pCliente: Integer;
      pDocumento: string;
  end;

var
  frmCadTaxaAdesao: TfrmCadTaxaAdesao;

implementation

uses
  UDMRecebimento, UClassRecebimento, UClassGlobal, UFrmManTaxaAdesao;

{$R *.dfm}

procedure TfrmCadTaxaAdesao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassRecebimento.ImprimirRecibo(DMRecebimento.fdqryLISTA_ADESAOREC_CLIENTE.AsString,
                                   'TAXA',
                                   DMRecebimento.fdqryLISTA_ADESAOREC_DOCUMENTO.AsString);
end;

procedure TfrmCadTaxaAdesao.btnIncluirClick(Sender: TObject);
var
  pAdesao: TParametro;
begin
  try
    pAdesao.pInteger01 := pCliente;
    frmManTaxaAdesao := TfrmManTaxaAdesao.Create(Self, 'A', pAdesao);
    frmManTaxaAdesao.ShowModal
  finally
    frmManTaxaAdesao.Release;
  end;
  DMRecebimento.fdqryLISTA_ADESAO.Refresh;
end;

procedure TfrmCadTaxaAdesao.btnSairClick(Sender: TObject);
begin
  inherited;

  UClassRecebimento.FecharQueryListaTaxaAdesao;
  Self.Close;

end;

procedure TfrmCadTaxaAdesao.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Cliente';
  inherited;
  // Abrir a Query que apresenta os dados no GRID
  UClassRecebimento.FecharQueryListaTaxaAdesao;
  UClassRecebimento.AbrirQueryListaTaxaAdesao(pCliente);
end;

end.
