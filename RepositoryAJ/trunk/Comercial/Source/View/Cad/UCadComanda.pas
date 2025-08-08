unit UCadComanda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UDMComanda, UCadPadrao, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxControls, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  Data.DB, cxDBData, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, cxClasses, cxGridLevel,
  cxGridCustomView, cxGrid, cxCheckBox, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  Vcl.StdCtrls, cxButtons, Vcl.Buttons, Vcl.ExtCtrls, UClassComanda,
  UClassRegistroUtilizado, UManComanda, UDMBase, cxImageComboBox, dxGDIPlusClasses,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, cxProgressBar;

type
  TFrmCadComanda = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1COM_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COM_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_RSOCIAL_NOME: TcxGridDBColumn;
    actmgrLegenda: TActionManager;
    actLivre: TAction;
    actAberta: TAction;
    actConsumindo: TAction;
    actFechada: TAction;
    actReservada: TAction;
    actOciosa: TAction;
    actInativa: TAction;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure actLivreExecute(Sender: TObject);
    procedure actAbertaExecute(Sender: TObject);
    procedure actConsumindoExecute(Sender: TObject);
    procedure actFechadaExecute(Sender: TObject);
    procedure actReservadaExecute(Sender: TObject);
    procedure actOciosaExecute(Sender: TObject);
    procedure actInativaExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadComanda: TFrmCadComanda;

implementation

{$R *.dfm}

procedure TFrmCadComanda.AbrirFormularioManutencao;
begin
  if (DMComanda.fdqryLISTA_Comanda.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'Comanda', DMComanda.fdqryLISTA_ComandaCOM_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('Comanda', DMComanda.fdqryLISTA_ComandaCOM_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMComanda.fdqryLISTA_ComandaCOM_ID.AsInteger;
    FrmManComanda := TFrmManComanda.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManComanda.ShowModal;
  finally
    FrmManComanda.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('Comanda', DMComanda.fdqryLISTA_ComandaCOM_ID.AsString);
  end;
  DMComanda.fdqryLISTA_Comanda.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadComanda.actAbertaExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'A', True);
end;

procedure TFrmCadComanda.actConsumindoExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'C', True);
end;

procedure TFrmCadComanda.actFechadaExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'F', True);
end;

procedure TFrmCadComanda.actInativaExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'I', True);
end;

procedure TFrmCadComanda.actLivreExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'L', True);
end;

procedure TFrmCadComanda.actOciosaExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'O', True);
end;

procedure TFrmCadComanda.actReservadaExecute(Sender: TObject);
begin
  inherited;
  UClassComanda.FiltrarQuery('COM_STATUS', 'R', True);
end;

procedure TFrmCadComanda.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadComanda.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassComanda.FecharQueryLista();
  DMComanda.fdqryLISTA_Comanda.SQL.Text := SqlPadrao;
end;

procedure TFrmCadComanda.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Comanda';
  inherited;

  // Guarda Sql Query
  SqlPadrao := DMComanda.fdqryLISTA_Comanda.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassComanda.FecharQueryLista;
  UClassComanda.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
