unit UManTelaRelatorios;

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
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.ComCtrls,
  JvExExtCtrls, JvExtComponent, JvRollOut, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, cxImageList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, cxClasses, cxProgressBar, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, cxButtons, TDBXTreeRelatorio;

type
  TfrmManTelaRelatorios = class(TFrmCadPadrao)
    il_rel: TImageList;
  private
    { Private declarations }
    var
      Tree_PastaRelatorio: TDBXTreeRel;
  public
    { Public declarations }
    procedure ConstruirArvoreRelatorios(Filtro: String = '');
    procedure CliqueArvoreRel(Sender: TObject);
    procedure ArvoreKeyPress(Sender: TObject; var Key: Char);
    procedure CliqueArvoreRelHint(Sender: TObject);
  end;

var
  frmManTelaRelatorios: TfrmManTelaRelatorios;

implementation

{$R *.dfm}

uses UDMBase, UDMGeradorRelatorios, UGeradorRelatorio;

{ TfrmManTelaRelatorios }

procedure TfrmManTelaRelatorios.ArvoreKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
    UGeradorRelatorio.AbreRelatorio(Tree_PastaRelatorio.Selected.StateIndex);
end;

procedure TfrmManTelaRelatorios.CliqueArvoreRel(Sender: TObject);
begin
  UGeradorRelatorio.AbreRelatorio(Tree_PastaRelatorio.Selected.StateIndex);
end;

procedure TfrmManTelaRelatorios.CliqueArvoreRelHint(Sender: TObject);
begin
  Tree_PastaRelatorio.hint :=  IntToStr(Tree_PastaRelatorio.Selected.StateIndex);
end;

procedure TfrmManTelaRelatorios.ConstruirArvoreRelatorios(Filtro: String);
begin
  if Assigned(Tree_PastaRelatorio) then
    FreeAndNil(Tree_PastaRelatorio);


  Screen.Cursor := crSQLWait;
  Tree_PastaRelatorio := TDBXTreeRel.Create(Self);
  Tree_PastaRelatorio.Parent := pnlArvoreRelatorio;
  Tree_PastaRelatorio.align := alClient;
  Tree_PastaRelatorio.Connection := DMBase.fdconBase;
  Tree_PastaRelatorio.Transaction := DMGeradorRelatorios.fdtrnsRel;
  Tree_PastaRelatorio.Tabela := 'RELATORIOPASTA';
  Tree_PastaRelatorio.Filtro := Filtro;
  Tree_PastaRelatorio.MostrarRelatorios := True;
  Tree_PastaRelatorio.MostrarInvisivel  := False;
  Tree_PastaRelatorio.Images := il_rel;
  Tree_PastaRelatorio.showhint := true;
//  Tree_PastaRelatorio.StateImages := il_rel;
  Tree_PastaRelatorio.BuildTree('Pasta dos Relatórios');
  Tree_PastaRelatorio.BringToFront;
  Tree_PastaRelatorio.ReadOnly := True;
  Tree_PastaRelatorio.Font.Size := 10;
  Tree_PastaRelatorio.OnDblClick := CliqueArvoreRel;
  Tree_PastaRelatorio.OnKeyPress := ArvoreKeyPress;
  Tree_PastaRelatorio.OnClick    := CliqueArvoreRelHint;
  Screen.Cursor := crDefault;
  btnExpandir.Click;
end;

end.
