unit UMovDelivery;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses,
  cxContainer, cxTextEdit, cxCurrencyEdit, cxDBEdit, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxExtEditorProducers, dxPScxEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsCore,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, System.ImageList,
  system.IniFiles, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  cxButtons, IdUDPServer, IdGlobal, IdSocketHandle, IdBaseComponent,
  IdComponent, IdUDPBase, System.StrUtils, Vcl.ComCtrls;

type
  TFrmMovDelivery = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    lblAberto: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    img4: TImage;
    img5: TImage;
    img7: TImage;
    Label5: TLabel;
    Image2: TImage;
    cxgrdCadastroDBTableView1ECF_DESCRICAO: TcxGridDBColumn;
    grpTroco: TGroupBox;
    dbedtORC_VALOR_TROCO: TcxDBCurrencyEdit;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VDR_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_MOVIMENTO: TcxGridDBColumn;
    btnConfiguracao: TBitBtn;
    cxgrdCadastroDBTableView1ORC_COMANDA: TcxGridDBColumn;
    N2: TMenuItem;
    idBina: TIdUDPServer;
    pnlDelivery: TPanel;
    cxgrdCadastroDBTableView1ORC_STATUS_DELIVERY: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_TIPO_ENTREGA: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl4: TLabel;
    img6: TImage;
    btnStatusDelivery: TBitBtn;
    grp2: TGroupBox;
    lblSatusDelivery: TLabel;
    FechamentodeCaixaC1: TMenuItem;
    ListagemTaxaEntrega1: TMenuItem;
    CTRLIIniciaroCaixa1: TMenuItem;
    GroupBox1: TGroupBox;
    lblStatusCaixa: TLabel;
    statPrincipal: TStatusBar;
    tmrAtualizar: TTimer;
    btnLimparFiltro: TBitBtn;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2ORCP_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2ORCP_VALOR: TcxGridDBColumn;
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdCadastroDBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExportarClick(Sender: TObject);
    procedure btnConsultarPrecoClick(Sender: TObject);
    procedure btnConfiguracaoClick(Sender: TObject);
    procedure idBinaUDPRead(AThread: TIdUDPListenerThread;
      const AData: TIdBytes; ABinding: TIdSocketHandle);
    procedure btnStatusDeliveryClick(Sender: TObject);
    procedure FechamentodeCaixaC1Click(Sender: TObject);
    procedure ListagemTaxaEntrega1Click(Sender: TObject);
    procedure CTRLIIniciaroCaixa1Click(Sender: TObject);
    procedure tmrAtualizarTimer(Sender: TObject);
    procedure btnLimparFiltroClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
    procedure AbrirFormularioManutencaoStatus();
    procedure ConfiguraParaLerBina;

    procedure EmitirSuprimentoSangria(pTipo: string);

    procedure AtualizarStatusCaixa();

    procedure ZerarTempo();

  public
    { Public declarations }
    vAbrirVenda: Boolean;
  end;

var
  FrmMovDelivery: TFrmMovDelivery;
  vTotEscape: Integer;

implementation

{$R *.dfm}

uses UDMOrcamento, UManOrcamento, UClassGlobal, UClassOrcamento,
  UClassRegistroUtilizado, UDMBase, UFtrOrcamento, UManFechamentoCaixa,
  UManOrcamentoExportar, UManOrcamentoTipoMovimento, UManConsultaProduto, UFrmOrcamentoSuprimentoSangria, UCadOrcamentoConfig, UFrmManMapaMesaTouch, UFrmManTecladoComandaTouch, UFrmManAlteraStatusDelivery, UFrmManBalcaoTouch, URelTaxaEntrega;

{ TFrmMovDelivery }

procedure TFrmMovDelivery.AbrirFormularioManutencao;
begin
  try
    tmrAtualizar.Enabled := False;

    if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
    begin
      if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString)) then
      begin
        MessageDlg(vMensagem, mtWarning, [mbOK], 0);
        Exit;
      end
      else
        UClassRegistroUtilizado.IncluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString, vAcaoManutencao);
    end;

    if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    try
      ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
      ParametroAbertura.pString01 := 'S';
      frmManBalcaoTouch := TfrmManBalcaoTouch.Create(Self, vAcaoManutencao, ParametroAbertura);
      frmManBalcaoTouch.ShowModal;
    finally
      frmManBalcaoTouch.Release;
      UClassRegistroUtilizado.ExcluirRegistroUtilizado('ORCAMENTO', DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsString);
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;

    if (vAcaoManutencao = 'I') then
      DMOrcamento.fdqryLISTA_ORCAMENTO.first;

    if (not(TGlobal.GetInstance.UsuarioParmasoft) and not(TGlobal.GetInstance.Demo)) then
    begin
      Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
      btnIncluir.Enabled := (Permissao.pIncluir = 'S');
      btnExcluir.Enabled := (Permissao.pExcluir = 'S');
      btnAlterar.Enabled := (Permissao.pAlterar = 'S');
      btnCancelar.Enabled := (Permissao.pCancelar = 'S');
      btnImprimir.Enabled := True;
    end;

    if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
    begin
      lblSatusDelivery.Caption := 'Última chamada' +
                                  sLineBreak +
                                  'recebida ' +
                                  TGlobal.GetInstance.FormataTelefone((ParametroAbertura.pString06 + ParametroAbertura.pString07));
      lblSatusDelivery.Refresh;

      ParametroAbertura.pString06 := EmptyStr;
      ParametroAbertura.pString07 := EmptyStr;
    end;

    cxgrdCadastro.SetFocus;

    tmrAtualizar.Enabled := True;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
      tmrAtualizar.Enabled := True;
    end;
  end;
end;

procedure TFrmMovDelivery.AbrirFormularioManutencaoStatus;
begin
  try
    if (DMOrcamento.fdqryLISTA_ORCAMENTO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
      Exit;

    try
      ParametroAbertura.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
      frmManAlteraStatusDelivery := TfrmManAlteraStatusDelivery.Create(Self, 'A', ParametroAbertura);
      frmManAlteraStatusDelivery.ShowModal;
    finally
      frmManAlteraStatusDelivery.Release;
    end;

    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
    cxgrdCadastro.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmMovDelivery.AtualizarStatusCaixa;
var
  vDiaStatus: Boolean;
begin
  vDiaStatus := UClassOrcamento.VerificaSeDiaIniciado;
  btnIncluir.Enabled := vDiaStatus;
  btnAlterar.Enabled := vDiaStatus;
  btnCancelar.Enabled := vDiaStatus;
  if (vDiaStatus) then
    lblStatusCaixa.Caption := 'ABERTO'
  else
    lblStatusCaixa.Caption := 'FECHADO';
end;

procedure TFrmMovDelivery.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDelivery.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDelivery.btnConfiguracaoClick(Sender: TObject);
begin
  inherited;
  tmrAtualizar.Enabled := False;
  Application.CreateForm(TfrmCadOrcamentoConfig, frmCadOrcamentoConfig);
  try
    frmCadOrcamentoConfig.ShowModal;
  finally
    FreeAndNil(frmCadOrcamentoConfig);
  end;
  //Carrogo as configurações
  UClassOrcamento.CarregarConfiguracaoECF(True);
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
  if (DMOrcamento.fdqryTB_ECF.RecordCount > 0) then
  begin
    //Habilito os botões
    if not(DMOrcamento.fdqryTB_ECF.Active) then
    begin
      btnIncluir.Enabled := False;
      btnExcluir.Enabled := False;
      btnAlterar.Enabled := False;
      btnCancelar.Enabled := False;
      btnImprimir.Enabled := False;
    end
    else
    if (not(TGlobal.GetInstance.UsuarioParmasoft) and not(TGlobal.GetInstance.Demo)) then
    begin
      Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
      btnIncluir.Enabled := (Permissao.pIncluir = 'S');
      btnExcluir.Enabled := (Permissao.pExcluir = 'S');
      btnAlterar.Enabled := (Permissao.pAlterar = 'S');
      btnCancelar.Enabled := (Permissao.pCancelar = 'S');
      btnImprimir.Enabled := True;
    end;

    if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
    begin
      tmrAtualizar.Enabled := True;
      statPrincipal.Visible := True;
      ZerarTempo;
    end;

    //Venda Continua
    if (DMOrcamento.fdqryTB_ECFECF_ORCAMENTO_VENDA_CONTINUA.AsString = 'C') then
      keybd_event(VK_F2, 0, 0, 0);
  end;
end;

procedure TFrmMovDelivery.btnConsultarPrecoClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TFrmManConsultaProduto, FrmManConsultaProduto);
  try
    FrmManConsultaProduto.ShowModal;
  finally
    FreeAndNil(FrmManConsultaProduto);
  end;
end;

procedure TFrmMovDelivery.btnExportarClick(Sender: TObject);
var
  vParametroExportar: TParametro;
begin
  inherited;
  try
    vParametroExportar.pInteger01 := DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger;
    FrmManOrcamentoExportar := TFrmManOrcamentoExportar.Create(Self, 'I', vParametroExportar);
    FrmManOrcamentoExportar.ShowModal;
  finally
    FrmManOrcamentoExportar.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovDelivery.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
    tmrAtualizar.Enabled := False;

  if not(UClassOrcamento.VerificarPermissao('Filtrar Orçamento')) then
    exit;

  try
    btnFiltrar.Enabled := False;
    btnLimparFiltro.Enabled := True;
    btnLimparFiltro.Visible := True;

    FrmFtrOrcamento.ShowModal;
    DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmMovDelivery.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassOrcamento.ImprimirTicketOrcamento(DMOrcamento.fdqryLISTA_ORCAMENTOORC_ID.AsInteger, True);
end;

procedure TFrmMovDelivery.btnIncluirClick(Sender: TObject);
begin
  inherited;
   AbrirFormularioManutencao;
end;

procedure TFrmMovDelivery.btnLimparFiltroClick(Sender: TObject);
begin
  inherited;
  btnFiltrar.Enabled := True;
  btnLimparFiltro.Enabled := False;
  //btnLimparFiltro.Visible := False;

  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
    tmrAtualizar.Enabled := True;

  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
end;

procedure TFrmMovDelivery.btnStatusDeliveryClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencaoStatus;
end;

procedure TFrmMovDelivery.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovDelivery.ConfiguraParaLerBina;
var
  sHnd: HWND;
  S, Registro: string;
  I: INTEGER;
begin
  //----------------- Ler até 6 linhas --------------//
  // Placa de som 1
  idBina.Bindings.add.port := 6511; // Linha 1
  idBina.Bindings.add.port := 6512; // Linha 2

  // Placa de som 2
  idBina.Bindings.add.port := 6513; // Linha 3
  idBina.Bindings.add.port := 6514; // Linha 4

  //Plaxca de som 3
  idBina.Bindings.add.port := 6515; // Linha 5
  idBina.Bindings.add.port := 6516; // Linha 6

  if FileExists(DMOrcamento.fdqryTB_ECFECF_CAMINHO_BINA.AsString) then
  begin
    // Ativa o leitor da porta
    idBina.Active := TRUE;
    //-- Verifica se o PlugIn está rodando -----------------------
    sHnd := FindWindow(Pchar('TFormBraiDPlugInFSK'),PChar('FormBraiDPlugInFSK'));
    if(sHnd=0)then
      WinExec(PAnsiCHAR(WideString('C:\PlugInRepeater\PlugInBraiDRepeater.exe ' + '04871082000109-BRP20180001-SB')),1);
  end;
  self.SetFocus;
end;

procedure TFrmMovDelivery.CTRLIIniciaroCaixa1Click(Sender: TObject);
begin
  inherited;
  if not UClassOrcamento.VerificaSeDiaIniciado then
  begin
//    if (VerificarPermissao('Suprimento')) then
//    begin
//      Self.EmitirSuprimentoSangria('S');
      UClassOrcamento.IncluirInicioDia(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);
      AtualizarStatusCaixa;
      MessageDlg('Caixa aberto com sucesso.' , mtInformation, [mbOk], 0);
//    end;
  end;
end;

procedure TFrmMovDelivery.cxgrdCadastroDBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  btnCancelar.Enabled := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString <> 'C') and (Permissao.pCancelar = 'S'));
  btnStatusDelivery.Enabled  := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString <> 'C') and (Permissao.pAlterar = 'S'));
end;

procedure TFrmMovDelivery.EmitirSuprimentoSangria(pTipo: string);
var
  ParametroAberturaSupSan: TParametro;
begin
    //Abre tela para digitar o suprimento
  if (pTipo = 'S') then
    ParametroAberturaSupSan.pString01 := 'Suprimento'
  else
  if (pTipo = 'R') then
    ParametroAberturaSupSan.pString01 := 'Sangria';
  try
    FrmOrcamentoSuprimentoSangria := TFrmOrcamentoSuprimentoSangria.Create(Self, '', ParametroAberturaSupSan);
    if (FrmOrcamentoSuprimentoSangria.ShowModal = mrOk) then
    begin
      MessageDlg(ParametroAberturaSupSan.pString01 + ' emitido com sucesso.' , mtWarning, [mbOk], 0);
    end;
  finally
    FreeAndNil(FrmOrcamentoSuprimentoSangria);
  end;
end;

procedure TFrmMovDelivery.FechamentodeCaixaC1Click(Sender: TObject);
var
  vParametroFechamento: TParametro;
begin
  inherited;
  try
//    vParametroFechamento.pInteger01 := 0;
//    vParametroFechamento.pInteger02 := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
//    vParametroFechamento.pInteger03 := 0;
//    vParametroFechamento.pString01 := 'N';

    vParametroFechamento.pInteger01 := 0;
    vParametroFechamento.pInteger02 := DMOrcamento.fdqryTB_ECFECF_ID.AsInteger;
    vParametroFechamento.pString01 := 'N';

    vParametroFechamento.pString02 := DMOrcamento.fdqryTB_ECFECF_FC_CX_IMPORTADO.AsString;
    vParametroFechamento.pInteger03 := DMOrcamento.fdqryTB_ECFECF_CAIXA.AsInteger;
    vParametroFechamento.pData01 := 0;

    FrmManFechamentoCaixa := TFrmManFechamentoCaixa.Create(Self, 'I', vParametroFechamento);
    FrmManFechamentoCaixa.vDelivery := True;
    if (FrmManFechamentoCaixa.ShowModal = mrOk) then
    begin
      UClassOrcamento.FinalizaInicioDia(UClassOrcamento.RetornarDiaIniciado);
      AtualizarStatusCaixa;
    end;
  finally
    FrmManFechamentoCaixa.Release;
  end;
  DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
  if (vAcaoManutencao = 'I') then
    DMOrcamento.fdqryLISTA_ORCAMENTO.first;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovDelivery.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
//  if (vTotEscape = 2) then
//  begin
    UClassOrcamento.FecharQueryECF;
    UClassOrcamento.FecharQueryLista();
    DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text := SqlPadrao;
    FreeAndNil(FrmFtrOrcamento);
    FrmMovDelivery.Release;
    FrmMovDelivery := nil;
    ParametroAbertura.pString01 := EmptyStr;
//  end;
end;

procedure TFrmMovDelivery.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  //Tecla [CTRL+G] - Abrir Gaveta
  if ((Shift = [ssCtrl]) and (Key = Ord('G'))) then
  begin
    if (UClassOrcamento.VerificarPermissao('Abrir Gaveta')) then
    begin
      UClassOrcamento.AbrirGaveta;
    end;
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('F'))) then
  begin
    FechamentodeCaixaC1Click(Self);
    Exit;
  end;
  if ((Shift = [ssCtrl]) and (Key = Ord('I'))) then
  begin
    CTRLIIniciaroCaixa1Click(Self);
    Exit;
  end;
  if ((Key = VK_F7) and (btnLimparFiltro.Enabled)) then
  begin
    btnLimparFiltroClick(Self);
    Exit;
  end;
  if ((Key = VK_F9) and (btnStatusDelivery.Enabled)) then
  begin
    btnStatusDelivery.Click;
    Exit;
  end;
end;

procedure TFrmMovDelivery.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_Delivery';

  inherited;
  Self.Height := 734;
  Self.Width := 1150;
  pnlDelivery.Visible := False;

  // Guarda Sql Query
  SqlPadrao := DMOrcamento.fdqryLISTA_ORCAMENTO.SQL.Text;

  UClassOrcamento.CarregarConfiguracaoECF(True);
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrOrcamento, FrmFtrOrcamento);
  // Abrir a Query que apresenta os dados no GRID
  UClassOrcamento.FecharQueryLista;
  UClassOrcamento.AbrirQueryLista(DMOrcamento.fdqryTB_ECFECF_ID.AsInteger);

  if not(DMOrcamento.fdqryTB_ECF.Active) then
  begin
    btnIncluir.Enabled := False;
    btnExcluir.Enabled := False;
    btnAlterar.Enabled := False;
    btnCancelar.Enabled := False;
    btnImprimir.Enabled := False;
  end
  else
  if (not(TGlobal.GetInstance.UsuarioParmasoft) and not(TGlobal.GetInstance.Demo)) then
  begin
    Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(vAction);
    btnIncluir.Enabled := (Permissao.pIncluir = 'S');
    btnExcluir.Enabled := (Permissao.pExcluir = 'S');
    btnAlterar.Enabled := (Permissao.pAlterar = 'S');
    btnCancelar.Enabled := (Permissao.pCancelar = 'S');
    btnImprimir.Enabled := True;
  end;

  btnCancelar.Enabled := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString <> 'C') and (Permissao.pCancelar = 'S'));
  //btnAlterar.Enabled  := ((DMOrcamento.fdqryLISTA_ORCAMENTOORC_STATUS.AsString = 'D') and (Permissao.pAlterar = 'S'));

  //Modulo Delivery
  if (DMOrcamento.fdqryTB_ECFECF_DELIVERY.AsString = 'S') then
  begin
    ConfiguraParaLerBina;
    pnlDelivery.Visible := True;
    lblSatusDelivery.Caption := 'Pronto.' +
                                sLineBreak +
                                'Esperando chamada...';
    lblSatusDelivery.Refresh
  end;

  AtualizarStatusCaixa;

  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    statPrincipal.Visible := True;
    ZerarTempo;
  end;
end;

procedure TFrmMovDelivery.idBinaUDPRead(AThread: TIdUDPListenerThread;
  const AData: TIdBytes; ABinding: TIdSocketHandle);
var
  S, sL1, sL2, sD, sF: string;
begin
  // showmessage('received on port: ' + inttostr(ABinding.port));
  // &&DATA_CODAREA->17@
  // &&DATA_PHONE->3829-6381@
  // &&L1_INDEX_PHONE->1738296381@
  // &&L2_INDEX_PHONE->1738296381@

  S := BytesToString(AData); //Ler
  S := AnsiReplaceStr(S,'@',''); //Remover "@" (Unit StrUtils)
  S := AnsiReplaceStr(S,'&',''); //Remover "&" (Unit StrUtils)
  //memo1.Lines.Add(S);

  //-----------------------------------------------------------------------------
  sD  := 'DATA_CODAREA->'; //Procurar DDD
  sF  := 'DATA_PHONE->';   //Procurar Phone
  sL1 := 'L1_INDEX_PHONE->';// Procurar linha 1 (aqui recebe, também, o DDD+Fone)
  sL2 := 'L2_INDEX_PHONE->';// Procurar linha 2 (aqui recebe, também, o DDD+Fone)
  //-----------------------------------------------------------------------------

  //DDD
  if(POS(sD,S)>0) then
    ParametroAbertura.pString06 := Copy(S, POS(sD,S) + Length(sD), 2);

  //Fone
  if(POS(sF,S)>0) then
  begin
    ParametroAbertura.pString07 := TGlobal.GetInstance.SubstituirCaracterEspecial(Copy(TGlobal.GetInstance.RemoveMascara(Copy(S, POS(sF,S) + Length(sF), 30)), 1, 9), True);
    lblSatusDelivery.Caption := 'Chamada em andamento' +
                                sLineBreak +
                                TGlobal.GetInstance.FormataTelefone((ParametroAbertura.pString06 + ParametroAbertura.pString07));
    lblSatusDelivery.Refresh;
  end;
end;

procedure TFrmMovDelivery.ListagemTaxaEntrega1Click(Sender: TObject);
begin
  inherited;
  try
    Application.CreateForm(TfrmRelTaxaEntrega, FrmRelTaxaEntrega);
    FrmRelTaxaEntrega.ShowModal;
  finally
    FreeAndNil(FrmRelTaxaEntrega);
  end;
end;

procedure TFrmMovDelivery.tmrAtualizarTimer(Sender: TObject);
begin
  inherited;
  //Mostra horas
  //statPrincipal.Panels[0].Text := 'Data: ' + DateToStr(getDate) + '  -  Hora: ' + TimeToStr(getNow);
  //Se atualização estiver configurado
  if (DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger > 0) then
  begin
    if (vTimePreparacao > STrToTime('00:00:00')) then
    begin
      vTimePreparacao := vTimePreparacao - StrToTime('00:00:01');
      statPrincipal.Panels[0].Text := 'Próxima atualização ' + TimeToStr(vTimePreparacao);
      if (TimeToStr(vTimePreparacao) = '00:00:00') then
      begin
        DMOrcamento.fdqryLISTA_ORCAMENTO.Refresh;
        ZerarTempo;
      end;
    end;
  end;

end;

procedure TFrmMovDelivery.ZerarTempo;
begin
  vTimePreparacao := StrToTime('00:00:' + FormatFloat('00', DMOrcamento.fdqryTB_ECFECF_TEMPO_ATUALIZACAO.AsInteger));
end;

end.

