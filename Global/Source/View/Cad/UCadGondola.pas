unit UCadGondola;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxClasses, cxGridLevel, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCheckBox, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxLabel,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, Vcl.Menus, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, cxButtons, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxBarBuiltInMenu, cxImageList, dxSkinWXI,
  dxUIAClasses, cxProgressBar;

type
  TFrmCadGondola = class(TFrmCadPadrao)
    cxgrdbclmnCadastroDBTableView1GDL_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GDL_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1GDL_SELECIONADO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1GDL_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1GDL_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1GDL_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1GDL_UN: TcxGridDBColumn;
    cxgrdCadastroDBTableView1GDL_CODIGO_BARRAS: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnMarcar: TcxButton;
    btnDesmarcar: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmCadGondola: TFrmCadGondola;

implementation

{$R *.dfm}

uses UDMGondola, UClassGondola, UClassRegistroUtilizado, UManGondola,
  UClassGlobal, UClassImpressoras;

procedure TFrmCadGondola.AbrirFormularioManutencao;
begin
  if (DMGondola.fdqryLISTA_GONDOLA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao = 'A') or (vAcaoManutencao = 'E') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'GONDOLA', DMGondola.fdqryLISTA_GONDOLAGDL_PRODUTO.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('GONDOLA', DMGondola.fdqryLISTA_GONDOLAGDL_PRODUTO.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMGondola.fdqryLISTA_GONDOLAGDL_ID.AsInteger;
    FrmManGondola := TFrmManGondola.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManGondola.ShowModal;
  finally
    FrmManGondola.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('GONDOLA', DMGondola.fdqryLISTA_GONDOLAGDL_PRODUTO.AsString);
  end;
  DMGondola.fdqryLISTA_GONDOLA.Refresh;
  edtFiltro.SetFocus;
end;

procedure TFrmCadGondola.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGondola.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassGondola.AlterarSelecao('N');
    DMGondola.fdqryLISTA_GONDOLA.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmCadGondola.btnExcluirClick(Sender: TObject);
begin
  inherited;
  //primeiro verifico se o registro na lista esta em edição com o dsEdit
  if (DMGondola.fdqryLISTA_GONDOLA.State in [dsEdit,dsInsert]) then
    DMGondola.fdqryLISTA_GONDOLA.Post; //se estiver em edição eu mando gravar
  if (DMGondola.fdtrnsGondola.Active) then //se a conexão estiver aberta
    DMGondola.fdtrnsGondola.CommitRetaining; //jogo os dados para o banco mas não fecho a transação

  if (MessageDlg('Deseja excluir os Produtos selecionados?', mtConfirmation, mbYesNo, 0) = mrYes) then
    UClassGondola.ExcluirProdutosGondolaSelecionados;
  DMGondola.fdqryLISTA_GONDOLA.Refresh;
end;

procedure TFrmCadGondola.btnImprimirClick(Sender: TObject);
var
  vImpressora: TImpressora;
  Impressora : String;
begin
  inherited;
  if (DMGondola.fdqryLISTA_GONDOLA.State in [dsEdit]) then
    DMGondola.fdqryLISTA_GONDOLA.Post;

  if (DMGondola.fdtrnsGondola.Active) then
    DMGondola.fdtrnsGondola.Commit;

  if (TGlobal.GetInstance.UsuImpressora > 0) then
  begin
    vImpressora := UClassImpressoras.RetornaDadosImpressora(TGlobal.GetInstance.UsuImpressora);
    Impressora := '';
    try
      if (vImpressora.ImpId > 0) and (vImpressora.ImpCaminho <> EmptyStr) then
      begin
        Impressora := vImpressora.ImpCaminho;
      end;
    finally
      FreeAndNil(vImpressora);
    end;
  end;

  if Impressora <> '' then
    AbrirImpressao(DMGondola.fdqryLISTA_GONDOLAGDL_ID.AsInteger, '', 0, Impressora)
  else
    AbrirImpressao(DMGondola.fdqryLISTA_GONDOLAGDL_ID.AsInteger);
end;

procedure TFrmCadGondola.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGondola.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassGondola.AlterarSelecao('S');
    DMGondola.fdqryLISTA_GONDOLA.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmCadGondola.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmCadGondola.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassGondola.FecharQueryLista();
  DMGondola.fdqryLISTA_GONDOLA.SQL.Text := SqlPadrao;
end;

procedure TFrmCadGondola.FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_F9 then
  begin
//    mniEtiquetadeRoupas1.Click;
    Key := 0;
  end;
end;

procedure TFrmCadGondola.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Cad_Gondola';
  inherited;
  // Guarda Sql Query
  SqlPadrao := DMGondola.fdqryLISTA_GONDOLA.SQL.Text;
  // Abrir a Query que apresenta os dados no GRID
  UClassGondola.FecharQueryLista;
  UClassGondola.AbrirQueryLista();
  edtFiltro.SetFocus;
end;

end.
