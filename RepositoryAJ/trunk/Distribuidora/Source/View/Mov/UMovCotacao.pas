unit UMovCotacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UCadPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinsDefaultPainters,
  cxControls, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, dxBarBuiltInMenu,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Vcl.ExtCtrls, FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, cxClasses, cxTextEdit, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, cxButtons, JvToolEdit, Vcl.Mask, JvExMask, JvExStdCtrls,
  JvCombobox, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions,
  Vcl.ActnList, Vcl.PlatformDefaultStyleActnCtrls, cxImageComboBox, dxSkinBasic,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations,
  cxSchedulerStorage, cxSchedulerCustomControls, cxSchedulerDateNavigator,
  cxDateNavigator, JvExExtCtrls, JvExtComponent, JvRollOut, System.ImageList,
  Vcl.ImgList, cxImageList, cxProgressBar, Vcl.Buttons, cxCheckBox, dxSkinWXI,
  dxUIAClasses;

type
  TFrmMovCotacao = class(TFrmCadPadrao)
    cxgrdCadastroDBTableView1COT_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_EMPRESA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_VALOR_CUSTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_LIMITE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COT_DT_FECHAMENTO: TcxGridDBColumn;
    ActionManager1: TActionManager;
    actRecebido: TAction;
    actCancelados: TAction;
    actAberto: TAction;
    actEnviado: TAction;
    actDigitado: TAction;
    mntmN1: TMenuItem;
    mntmControledeImpresses1: TMenuItem;
    cxgrdbclmnCadastroDBTableView1COT_DT_LANCAMENTO: TcxGridDBColumn;
    procedure actDigitadoExecute(Sender: TObject);
    procedure actEnviadoExecute(Sender: TObject);
    procedure actAbertoExecute(Sender: TObject);
    procedure actCanceladosExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnConfigurarClick(Sender: TObject);
    procedure actRecebidoExecute(Sender: TObject);
    procedure edtPessoaButtonClick(Sender: TObject);
    procedure edtPessoaExit(Sender: TObject);
    procedure mniAuditoria1Click(Sender: TObject);
    procedure btnConfiguraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirManutencao();
    procedure CarregarDadosFornecedor;
  public
    { Public declarations }
  end;

var
  FrmMovCotacao: TFrmMovCotacao;

implementation

{$R *.dfm}

uses UDMCotacao, UClassCotacao, UClassGlobal, UDMBase, UManCotacaoConf,
  UClassCotacaoConf, UClassFornecedor, UntPesquisar, UDMFornecedor;

procedure TFrmMovCotacao.AbrirManutencao;
begin
  try
    if (DMCotacao.fdqryLISTA_COTACAO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    ParametroAbertura.pInteger01 := DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger;
    ParametroAbertura.pInteger01 := TCotacao.AbrirManutencao(Self, vAcaoManutencao, ParametroAbertura);
    if (ParametroAbertura.pInteger01 > 0) and (DMCotacao.fdqryLISTA_COTACAO.Active) then
    begin
      DMCotacao.fdqryLISTA_COTACAO.Refresh;
      if (vAcaoManutencao = 'I') then
        DMCotacao.fdqryLISTA_COTACAO.Locate('COT_ID', ParametroAbertura.pInteger01);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmMovCotacao.actAbertoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovCotacao.actCanceladosExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovCotacao.actDigitadoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovCotacao.actEnviadoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovCotacao.actRecebidoExecute(Sender: TObject);
begin
  inherited;
  //
end;

procedure TFrmMovCotacao.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovCotacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovCotacao.btnConfiguraClick(Sender: TObject);
begin
  inherited;
  try
    TCotacaoConf.AbrirManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end

end;

procedure TFrmMovCotacao.btnConfigurarClick(Sender: TObject);
begin
  inherited;
  try
    TCotacaoConf.AbrirManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

procedure TFrmMovCotacao.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovCotacao.btnFiltrarClick(Sender: TObject);
var
  ObjCotacao: TCotacao;
begin
  inherited;
//  ObjCotacao := TCotacao.Create;
//  try
//    case (cbbStatus.ItemIndex) of
//      0 : ObjCotacao.CotStatus := EmptyStr;
//      1 : ObjCotacao.CotStatus := 'D';
//      2 : ObjCotacao.CotStatus := 'A';
//      3 : ObjCotacao.CotStatus := 'F';
//      4 : ObjCotacao.CotStatus := 'C';
//    end;
//
//    case (cbbTipoData.ItemIndex) of
//      0 : ObjCotacao.CotTipoData := 'E';
//      1 : ObjCotacao.CotTipoData := 'L';
//      2 : ObjCotacao.CotTipoData := 'F';
//    end;
//
//    ObjCotacao.CotDtInicial        := edtDataInicial.Date;
//    ObjCotacao.CotDtFinal          := edtDataFinal.Date;
//    ObjCotacao.CotFornecedor       := StrToIntDef(edtPessoa.Text, 0);
//
//    TCotacao.FiltrarQuery(ObjCotacao, MontarFiltroGrid, MontarOrderBy);
//  finally
//    FreeAndNil(ObjCotacao);
//  end;
end;


procedure TFrmMovCotacao.btnImprimirClick(Sender: TObject);
begin
  inherited;
  AbrirImpressao(DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger);
end;

procedure TFrmMovCotacao.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovCotacao.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirManutencao;
end;

procedure TFrmMovCotacao.CarregarDadosFornecedor;
//var
//  vCliente: TFornePessoa;
begin
//  edtNomePessoa.Clear;
//  if (edtPessoa.Text = EmptyStr) then
//    Exit;
//  vCliente := UClassPessoa.RetornarDadosPessoa(StrToIntDef(edtPessoa.Text, 0));
//  try
//    if (vCliente.PesId = 0) then
//    begin
//      edtPessoa.Clear;
//      edtPessoa.SetFocus;
//      raise Exception.Create('Pessoa informada não Existe');
//    end;
//    edtNomePessoa.Text := vCliente.PesRSocialNome;
//  finally
//    FreeAndNil(vCliente);
//  end;
end;

procedure TFrmMovCotacao.edtPessoaButtonClick(Sender: TObject);
begin
  inherited;
//  UClassPessoa.AbrirQueryPesquisa('V');
//  FrmPesquisar := TFrmPesquisar.Create(Self, DMPessoa.fdqryPESQUISA_PESSOA, 800, 600);
//  try
//    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
//    try
//      if (FrmPesquisar.ShowModal = mrOk) then
//      begin
//        edtPessoa.Text := DMPessoa.fdqryPESQUISA_PESSOAPES_ID.AsString;
//        CarregarDadosFornecedor;
//      end;
//    finally
//      UClassPessoa.FecharQueryPesquisa;
//      FreeAndNil(FrmPesquisar);
//    end;
//  except
//    on E : Exception do
//    begin
//      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
//    end;
//  end;
end;

procedure TFrmMovCotacao.edtPessoaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovCotacao.FormDestroy(Sender: TObject);
begin
  inherited;
  TCotacao.FecharQueryLista;
  DMCotacao.fdqryLISTA_COTACAO.SQL.Text := SqlPadrao;
end;

procedure TFrmMovCotacao.FormShow(Sender: TObject);
begin
  vNomeTabela := 'TB_COTACAO';
  vDescricaoTabela := 'Cotações';
  vAction := 'act_Mov_Cotacao';
  SqlPadrao := DMCotacao.fdqryLISTA_COTACAO.SQL.Text;
  inherited;
  if not(DMCotacao.fdqryLISTA_COTACAO.Active) then
    TCotacao.AbrirQueryLista();
  // por padrao esse botao ta invisivel no padrao ai quando eu ajusto a funcao na tela desejada eu coloco visivel
//  ImpressaoporWhatsApp.Visible := true;
end;

procedure TFrmMovCotacao.mniAuditoria1Click(Sender: TObject);
begin
  inherited;
  //AbrirAuditoriaRegistro(DMCotacao.fdqryLISTA_COTACAOCOT_ID.AsInteger);
end;

end.
