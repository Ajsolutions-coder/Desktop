unit UCadBlocoApto;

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
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, dxBarBuiltInMenu,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  ACBrBase, ACBrEnterTab, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, cxImageList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, cxClasses,
  cxProgressBar, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls,
  Vcl.Buttons, cxButtons;

type
  TfrmCadBlocoApto = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1BAP_BLOCO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BAP_DESCRICAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmCadBlocoApto: TfrmCadBlocoApto;

implementation

{$R *.dfm}

uses UDMBlocoApto, UClassBlocoApto, UManBlocoApto, UClassRegistroUtilizado,
  UClassGlobal;

procedure TfrmCadBlocoApto.AbrirFormularioManutencao;
begin
  if (DMBlocoApto.fdqryLISTA_BLOCO_APTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;

  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'BLOCO APTO', DMBlocoApto.fdqryLISTA_BLOCO_APTOBAP_BLOCO.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('BLOCO APTO', DMBlocoApto.fdqryLISTA_BLOCO_APTOBAP_BLOCO.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMBlocoApto.fdqryLISTA_BLOCO_APTOBAP_BLOCO.AsInteger;
    frmManBlocoApto := TfrmManBlocoApto.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManBlocoApto.ShowModal;
  finally
    frmManBlocoApto.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('BLOCO APTO', DMBlocoApto.fdqryLISTA_BLOCO_APTOBAP_BLOCO.AsString);
  end;
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.Refresh;
  edtFiltro.SetFocus;
end;

procedure TfrmCadBlocoApto.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadBlocoApto.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadBlocoApto.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadBlocoApto.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmCadBlocoApto.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassBlocoApto.FecharQueryLista();
  DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Text := SqlPadrao;
end;

procedure TfrmCadBlocoApto.FormShow(Sender: TObject);
begin
  vAction:='act_Cad_Bloco_Apto';
  inherited;


  // Guarda Sql Query
  SqlPadrao := DMBlocoApto.fdqryLISTA_BLOCO_APTO.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassBlocoApto.FecharQueryLista;
  UClassBlocoApto.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
