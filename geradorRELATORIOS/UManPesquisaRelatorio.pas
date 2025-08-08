unit UManPesquisaRelatorio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, UGeradorRelatorio, TDBXtreerelatorio, UDMBase,
  UDMGeradorRelatorios, System.ImageList, Vcl.ImgList, cxControls, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxContainer, cxEdit, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxImage, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, dxLayoutControl,
  Vcl.ToolWin, Vcl.Buttons;

type
  TFrmManPesquisaRelatorio = class(TFrmManPadrao)
    il_rel: TImageList;
    ilTreeView: TImageList;
    tlb1: TToolBar;
    btnRecolher: TToolButton;
    btnExpandir: TToolButton;
    btnBuscar: TToolButton;
    btnLimpar: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnRecolherClick(Sender: TObject);
    procedure btnExpandirClick(Sender: TObject);
    procedure btnBuscarClick(Sender: TObject);
    procedure btnLimparClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  procedure ConstruirArvoreRelatorios(Filtro: String = '');

    var
      vRelatorio, vNomeRel: String;
  end;

var
  FrmManPesquisaRelatorio: TFrmManPesquisaRelatorio;
  Tree_PastaRelatorio: TDBXTreeRel;


implementation

{$R *.dfm}

procedure TFrmManPesquisaRelatorio.btnBuscarClick(Sender: TObject);
var Filtro: String;
begin
  LockWindowUpdate(Self.Handle);
  try
    InputQuery('Buscar Relatório', 'Relatório: ', Filtro);
    if filtro <> '' then
       ConstruirArvoreRelatorios(Filtro);
  finally
    LockWindowUpdate(0);
  end;
end;
procedure TFrmManPesquisaRelatorio.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManPesquisaRelatorio.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  if not(Tree_PastaRelatorio.Selected.StateIndex > 0)  then
  begin
    if not(Sender is TDBXTreeRel) then
      MessageDlg('Selecione o Relatório.', mtWarning, [mbOk], 0);
    Exit;
  end;
  vRelatorio := IntToStr(Tree_PastaRelatorio.Selected.StateIndex);
  vNomeRel := Tree_PastaRelatorio.Selected.Text;
  ModalResult := mrOk;
end;

procedure TFrmManPesquisaRelatorio.btnExpandirClick(Sender: TObject);
begin
  inherited;
  LockWindowUpdate(Self.Handle);
  try
    Tree_PastaRelatorio.FullExpand;
  finally
    LockWindowUpdate(0);
  end;

end;

procedure TFrmManPesquisaRelatorio.btnLimparClick(Sender: TObject);
var Filtro: String;
begin
  LockWindowUpdate(Self.Handle);
  try
    ConstruirArvoreRelatorios;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmManPesquisaRelatorio.btnRecolherClick(Sender: TObject);
var Filtro: String;
begin
  inherited;
  LockWindowUpdate(Self.Handle);
  try
    Tree_PastaRelatorio.Select(Tree_PastaRelatorio.Items.GetFirstNode,[]);
    Tree_PastaRelatorio.FullCollapse;
  finally
    LockWindowUpdate(0);
  end;
end;

procedure TFrmManPesquisaRelatorio.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;

  Screen.Cursor := crSQLWait;
  Tree_PastaRelatorio := TDBXTreeRel.Create(Self);
  Tree_PastaRelatorio.Parent := pnlDados;
  Tree_PastaRelatorio.align := alClient;
  Tree_PastaRelatorio.Connection := DMBase.fdconBase;
  Tree_PastaRelatorio.Transaction := DMGeradorRelatorios.fdtrnsRel;
  Tree_PastaRelatorio.Tabela := 'RELATORIOPASTA';
  Tree_PastaRelatorio.MostrarRelatorios := True;
  Tree_PastaRelatorio.MostrarInvisivel  := True;
  Tree_PastaRelatorio.Images := il_rel;
  Tree_PastaRelatorio.BuildTree('Pasta dos Relatórios');
  Tree_PastaRelatorio.BringToFront;
  Tree_PastaRelatorio.ReadOnly := True;
  Tree_PastaRelatorio.Font.Size := 10;
  Tree_PastaRelatorio.OnDblClick := btnConfirmarClick;
//  Tree_PastaRelatorio.OnKeyPress := ArvoreKeyPress;
  Screen.Cursor := crDefault;
  LockWindowUpdate(Self.Handle);
  try
    Tree_PastaRelatorio.FullExpand;
  finally
    LockWindowUpdate(0);
  end;
  Tree_PastaRelatorio.SetFocus;
end;

procedure TFrmManPesquisaRelatorio.ConstruirArvoreRelatorios(Filtro: String = '');
begin
  Screen.Cursor := crSQLWait;
  Tree_PastaRelatorio := TDBXTreeRel.Create(FrmManPesquisaRelatorio);
  Tree_PastaRelatorio.Parent := pnlDados;
  Tree_PastaRelatorio.align := alClient;
  Tree_PastaRelatorio.Connection := DMBase.fdconBase;
  Tree_PastaRelatorio.Transaction := DMGeradorRelatorios.fdtrnsRel;
  Tree_PastaRelatorio.Tabela := 'RELATORIOPASTA';
  Tree_PastaRelatorio.Filtro := Filtro;
  Tree_PastaRelatorio.MostrarRelatorios := True;
  Tree_PastaRelatorio.MostrarInvisivel  := True;
  Tree_PastaRelatorio.Images := il_rel;
  Tree_PastaRelatorio.BuildTree('Pasta dos Relatórios');
  Tree_PastaRelatorio.BringToFront;
  Tree_PastaRelatorio.ReadOnly := True;
  Tree_PastaRelatorio.Font.Size := 10;
  Tree_PastaRelatorio.OnDblClick := btnConfirmarClick;
//  Tree_PastaRelatorio.OnKeyPress := ArvoreKeyPress;
  Screen.Cursor := crDefault;
  LockWindowUpdate(Self.Handle);
  try
    Tree_PastaRelatorio.FullExpand;
  finally
    LockWindowUpdate(0);
  end;
  Tree_PastaRelatorio.SetFocus;
end;


end.
