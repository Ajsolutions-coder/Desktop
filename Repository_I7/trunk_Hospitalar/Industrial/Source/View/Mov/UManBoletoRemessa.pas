unit UManBoletoRemessa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, Vcl.ImgList,
  dxGDIPlusClasses, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, System.ImageList,
  cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  cxContainer, cxTextEdit, UntPesquisar, cxDBEdit, JvExStdCtrls, JvCombobox,
  JvBaseEdits;

type
  TFrmManBoletoRemessa = class(TFrmManPadrao)
    grp5: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1BOL_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BOL_SACADO_CNPJ_CPF: TcxGridDBColumn;
    cxgrdlvlCadastroLevel1: TcxGridLevel;
    tsArquivosGerados: TTabSheet;
    btnGerarRemessa: TBitBtn;
    pnl1: TPanel;
    grp1: TGroupBox;
    cxgrdArquivosRemessa: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1USU_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_USUARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_STATUS: TcxGridDBColumn;
    ilBoleto: TImageList;
    cxgrdbclmncxgrdbtblvw1BLTR_ARQUIVO: TcxGridDBColumn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    lblAberto: TLabel;
    lbl2: TLabel;
    img4: TImage;
    img7: TImage;
    lbl5: TLabel;
    img2: TImage;
    btnCancelarRemessa: TBitBtn;
    btnConfEnvio: TBitBtn;
    cxgrdbtblvw1BOLC_BANCO: TcxGridDBColumn;
    cxgrdbtblvw1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdbtblvw1BOLC_CEDENTE_AGENCIA: TcxGridDBColumn;
    cxgrdbtblvw1BOLC_CEDENTE_CONTA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOL_CARTEIRA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOLC_BANCO: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOLC_BANCO_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1AGENCIA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1CONTA: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1BOL_SELECIONADO: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView1REC_CLIENTE: TcxGridDBColumn;
    pnlTituloItens: TPanel;
    lbl57: TLabel;
    lbl60: TLabel;
    Label1: TLabel;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtDataFinal: TJvDateEdit;
    edtDataInicial: TJvDateEdit;
    btnFiltrar: TBitBtn;
    cxgrdbtblvw1BLTR_NR_REMESSA: TcxGridDBColumn;
    pnlCabecalho: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtConfBoleto: TJvComboEdit;
    edtBanco: TcxTextEdit;
    edtConvenio: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TcxTextEdit;
    pnlDadosProtesto: TPanel;
    jvTipoDias: TJvComboBox;
    lbl1: TLabel;
    lbl41: TLabel;
    edtDias: TJvCalcEdit;
    cxgrdbclmncxgrdbtblvw1BLTR_PROTESTO_TIPO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1BLTR_PROTESTO_DIAS: TcxGridDBColumn;
    chkAltera: TCheckBox;
    BalloonHint1: TBalloonHint;
    Label2: TLabel;
    cbbTipoOcorrencia: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnGerarRemessaClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnCancelarRemessaClick(Sender: TObject);
    procedure btnConfEnvioClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtConfBoletoButtonClick(Sender: TObject);
    procedure edtConfBoletoExit(Sender: TObject);
    procedure edtConfBoletoEnter(Sender: TObject);
    procedure edtDiasExit(Sender: TObject);
    procedure chkAlteraMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure chkAlteraClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosConvenio();
  public
    { Public declarations }
  end;

var
  FrmManBoletoRemessa: TFrmManBoletoRemessa;
  vHint: THintWindow;
  vConf: integer;
implementation

{$R *.dfm}

uses UClassBoleto, UClassGlobal, UDMBoleto;

procedure TFrmManBoletoRemessa.AjustarControleTela(pSituacao: string);
begin
  // Habilitar botões
  btnConfirmar.Visible := False;
  btnCancelar.Visible  := False;
  btnFechar.Visible    := True;
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnGerarRemessa.Visible := True;
    btnGerarRemessa.Enabled := True;
    btnConfEnvio.Visible := False;
    btnConfEnvio.Enabled := False;
    btnCancelarRemessa.Visible := False;
    btnCancelarRemessa.Enabled := False;
  end
  else
  begin
    btnGerarRemessa.Visible    := pgcManutencao.ActivePage = tsDadosPrincipais;
    btnGerarRemessa.Enabled    := pgcManutencao.ActivePage = tsDadosPrincipais;
    btnConfEnvio.Visible       := pgcManutencao.ActivePage = tsArquivosGerados;
    btnConfEnvio.Enabled       := pgcManutencao.ActivePage = tsArquivosGerados;
    btnCancelarRemessa.Visible := pgcManutencao.ActivePage = tsArquivosGerados;
    btnCancelarRemessa.Enabled := pgcManutencao.ActivePage = tsArquivosGerados;
  end;
end;

procedure TFrmManBoletoRemessa.btnCancelarRemessaClick(Sender: TObject);
var
  vTipo: String;
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja cancelar o envio da remessa?', mtConfirmation, mbYesNo, 0) = mrYes ) then
  begin
    UClassBoleto.CancelarRemessa(DMBoleto.fdqryLISTA_REMESSA_BOLETOBLTR_ID.AsInteger);
    MessageDlg('Remessa cancelada com Sucesso!', mtInformation, [mbOK], 0);
    vTipo := 'R';
    case cbbTipoOcorrencia.ItemIndex of
      0: vTipo := 'R';
      1: vTipo := 'S';
    end;
    UClassBoleto.AbrirQueryBoletoSemRemessa(edtDataInicial.Date, edtDataFinal.Date, vTipo);
    UClassBoleto.AbrirQueryRemessa;
  end;
end;

procedure TFrmManBoletoRemessa.btnConfEnvioClick(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Tem certeza que deseja confirmar o envio da remessa?', mtConfirmation, mbYesNo, 0) = mrYes ) then
  begin
    UClassBoleto.AtualizarStatusBoletosRemessa(DMBoleto.fdqryLISTA_REMESSA_BOLETOBLTR_ID.AsInteger, 'E');
    UClassBoleto.AtualizarStatusRemessa(DMBoleto.fdqryLISTA_REMESSA_BOLETOBLTR_ID.AsInteger, 'E');
    MessageDlg('Remessa enviada com Sucesso!', mtInformation, [mbOK], 0);
    UClassBoleto.AbrirQueryRemessa;
  end;
end;

procedure TFrmManBoletoRemessa.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBoleto.SelecionarBoletosSemRemessa('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBoletoRemessa.btnFiltrarClick(Sender: TObject);
var
  vTipo: String;
begin
  inherited;
  try
    if not(DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger > 0) then
    begin
      edtConfBoleto.SetFocus;
      raise Exception.Create('Convênio não Informado - Verifique');
    end;

    vTipo := 'R';
    case cbbTipoOcorrencia.ItemIndex of
      0: vTipo := 'R';
      1: vTipo := 'S';
    end;

    // Abrir Boletos sem remessa
    UClassBoleto.AbrirQueryBoletoSemRemessa(edtDataInicial.Date, edtDataFinal.Date, vTipo);
    // abrir Query de Remessas
    UClassBoleto.AbrirQueryRemessa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmManBoletoRemessa.btnGerarRemessaClick(Sender: TObject);
var
  valor          : Double;
  vChecaProtesto : Boolean;
  vTipo: string;
begin
  inherited;
  valor          := 0;
  // Percorrer todos os boletos sem remessa
  try
    if not(DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger > 0) then
    begin
      edtConfBoleto.SetFocus;
      raise Exception.Create('Convênio não Informado - Verifique');
    end;

    if not(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.active) or not(DMBoleto.fdqryLISTA_BOLETO_SEM_REMESSA.RecordCount > 0) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Nenhum Boleto informado - Verifique');
    end;

    vHint := TGlobal.GetInstance.MensagemAviso('GERANDO REMESSA...', 1000);
    try
      valor          := edtDias.Value;
      vChecaProtesto := chkAltera.Checked;

      vTipo := 'R';
      case cbbTipoOcorrencia.ItemIndex of
        0: vTipo := 'R';
        1: vTipo := 'S';
      end;

      UClassBoleto.GerarRemessa(Round(valor), jvTipoDias.text, vTipo, vChecaProtesto);
      // abrir Query de Remessas
      UClassBoleto.AbrirQueryBoletoSemRemessa(edtDataInicial.Date, edtDataFinal.Date, vTipo);
      // abrir Query de Remessas
      UClassBoleto.AbrirQueryRemessa;
    finally
      FreeAndNil(vHint);
    end;
    MessageDlg('Remessa gerada com Sucesso!', mtInformation, [mbOK], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBoleto.SelecionarBoletosSemRemessa('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.CarregarDadosConvenio;
var
  vBoletoConfig: TBoletoConfig;
  vAberturaConf: TParametro;
begin
  UClassBoleto.FecharQueryBoletoConf;
  if (edtConfBoleto.Text = EmptyStr) then
  begin
    edtBanco.Clear;
    edtConvenio.Clear;
    edtAgencia.Clear;
    edtConta.Clear;
    Exit;
  end;
  vBoletoConfig := UClassBoleto.RetornarDadosBoletoConfig(StrToInt(edtConfBoleto.Text), TGlobal.GetInstance.EmpId);
  try
    edtBanco.Text := vBoletoConfig.BolBoletoBanco + ' - ' + vBoletoConfig.BolBoletoNomeBanco;
    edtConvenio.Text          := vBoletoConfig.BolBoletoConvenio;
    edtAgencia.Text           := vBoletoConfig.BolBoletoAgencia;
    edtConta.Text             := vBoletoConfig.BolBoletoConta;
    if (vBoletoConfig.BolBoletoConf = 0) then
    begin
      edtConfBoleto.Clear;
      edtBanco.Clear;
      edtConvenio.Clear;
      edtAgencia.Clear;
      edtConta.Clear;
      edtConfBoleto.SetFocus;
      raise Exception.Create('Convênio informado não existe.');
    end;
    vAberturaConf.pInteger01 := StrToIntDef(edtConfBoleto.Text, 0);
    UClassBoleto.AbrirQueryBoletoConf(vAberturaConf);
  finally
    FreeAndNil(vBoletoConfig);
  end;
end;

procedure TFrmManBoletoRemessa.chkAlteraClick(Sender: TObject);
begin
  inherited;
  If chkAltera.Checked = True then
  begin
     pnlDadosProtesto.Enabled := True;
     pnlDadosProtesto.Color   := $00CEFFFF;
  end
  else
  begin
     pnlDadosProtesto.Enabled := False;
     pnlDadosProtesto.Color   := clBtnFace;
  end;
end;

procedure TFrmManBoletoRemessa.chkAlteraMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  chkAltera.Hint := 'Marque esta caixa para que possa alterar as configurações default do Sistema.' + #13 + 'Deixará de pegar as configurações normais da Empresa,' + #13 + 'e esta Remessa sairá conforme os dias digitados aqui.' + #13 + 'Somente esta Remessa';
end;

procedure TFrmManBoletoRemessa.edtConfBoletoButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassBoleto.RetornaQueryPesquisaConfig, 990, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtConfBoleto.Text := DMBoleto.fdqryPESQUISA_BOL_CONFBOLC_ID.AsString;
        CarregarDadosConvenio;
        edtConfBoleto.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassBoleto.FecharQueryPesquisaConfig;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.edtConfBoletoEnter(Sender: TObject);
begin
  inherited;
  vConf := DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger;
end;

procedure TFrmManBoletoRemessa.edtConfBoletoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio;
    if (vConf <> DMBoleto.fdqryTB_BOLETO_CONFBOLC_ID.AsInteger) then
    begin
      UClassBoleto.SelecionarBoletosSemRemessa('N');
      UClassBoleto.FecharQueryBoletoSemRemessa;
      UClassBoleto.FecharQueryRemessa;
      DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
    end;
  except
    on E : Exception do
    begin
      UClassBoleto.SelecionarBoletosSemRemessa('N');
      UClassBoleto.FecharQueryBoletoSemRemessa;
      DMBoleto.ACBrBoleto.ListadeBoletos.Clear;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.edtDiasExit(Sender: TObject);
begin
  inherited;
  if (edtDias.Value > 0) then
     begin
        if (MessageDlg('Esta remessa será gerada com ORDEM DE PROTESTO. Confirma?', mtConfirmation, mbYesNo, 0) = mrYes ) then
           begin
              if (MessageDlg('Realmente irão PROTESTAR após ' + edtdias.Text + ' dias de vencido?', mtConfirmation, mbYesNo, 0) = mrYes ) then
                 begin
                 end
              else
                 begin
                    jvTipoDias.Text := ' ';
                    edtDias.Value   := 0;
                    edtConfBoleto.SetFocus;
                 end;
           end
        else
           begin
              jvTipoDias.Text := ' ';
              edtDias.Value   := 0;
              edtConfBoleto.SetFocus;
           end;
     end;
end;

procedure TFrmManBoletoRemessa.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  try
    UClassBoleto.SelecionarBoletosSemRemessa('N');
    UClassBoleto.FecharQueryBoletoConf();
    UClassBoleto.FecharQueryBoletoSemRemessa;
    UClassBoleto.FecharQueryRemessa;
    cxgrdbtblvwCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := False;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
  begin
    btnFiltrar.Click;
  end;
end;

procedure TFrmManBoletoRemessa.FormShow(Sender: TObject);
begin
  inherited;
  pnlDadosProtesto.Enabled := False;
  pnlDadosProtesto.Color   := clBtnFace;
  cxgrdbtblvwCadastroDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  edtDataFinal.Date := getDate;
  edtConfBoleto.SetFocus;
  try
    // Abrir Boletos sem remessa
    UClassBoleto.AbrirQueryBoletoSemRemessa(0, getDate, 'R');
    // abrir Query de Remessas
    UClassBoleto.AbrirQueryRemessa;
    UClassBoleto.SelecionarBoletosSemRemessa('S');
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBoletoRemessa.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  AjustarControleTela('');
end;

end.
