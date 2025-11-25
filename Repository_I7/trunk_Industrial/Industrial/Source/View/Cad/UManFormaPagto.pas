unit UManFormaPagto;

interface


uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxContainer,
  Data.DB, cxGridLevel,
  cxGridCustomTableView, cxGridDBTableView,
  cxGrid, JvBaseEdits, JvDBControls, cxTextEdit,
  cxDBEdit, JvCombobox, JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, cxGridTableView,
  cxGridCustomView, cxCheckBox, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, dxGDIPlusClasses,
  UClassAuditoria, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, UDMPlanoContas, UClassPlanoContas, UntPesquisar,
  UClassBoleto, UDMBoleto;

type
  TFrmManFormaPagto = class(TFrmManPadrao)
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_TABELA_DESC: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1AUD_DESC_REGISTRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlCabecalho: TPanel;
    grpPlanoContas: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label11: TLabel;
    edtDescPlanoContas: TcxTextEdit;
    dbedtFPG_PLANO_CONTAS: TJvDBComboEdit;
    edtCodPlanoContas: TcxTextEdit;
    grpDadosConta: TGroupBox;
    Label6: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    edtBanco: TcxTextEdit;
    edtAgencia: TcxTextEdit;
    edtConta: TcxTextEdit;
    pnlTopo: TPanel;
    Label1: TLabel;
    Label5: TLabel;
    Label21: TLabel;
    Label2: TLabel;
    lblTaxaCartao: TLabel;
    lbl6: TLabel;
    dbedtFPG_ID: TcxDBTextEdit;
    dbedtFPG_DESCRICAO: TcxDBTextEdit;
    dbcbbFPG_STATUS: TJvDBComboBox;
    dbedtFPG_TAXA_CARTAO: TJvDBCalcEdit;
    dbcbbFPG_ESPECIE_MOEDA: TJvDBComboBox;
    pnlClient: TPanel;
    grpAcrescDesc: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    dbcbbFPG_ACRES_DESC: TJvDBComboBox;
    dbedtFPG_VALOR_ACRES_DESC: TJvDBCalcEdit;
    grpValorMinimo: TGroupBox;
    Label4: TLabel;
    dbedtFPG_VALOR_MINIMO: TJvDBCalcEdit;
    gpbDespesaAcessoria: TGroupBox;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtFPG_VALOR_DESPESA: TJvDBCalcEdit;
    dbedtFPG_VALOR_PEDIDO_DESPESA: TJvDBCalcEdit;
    gpbPermissoes: TGroupBox;
    dbchkFPG_AJUSTAR: TcxDBCheckBox;
    dbchkFPG_APLICAR_ACRES_DESC: TcxDBCheckBox;
    dbchkFPG_EXPORTAR: TcxDBCheckBox;
    cxDBCheckBox1: TcxDBCheckBox;
    grpNFe: TGroupBox;
    Label12: TLabel;
    Label13: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    JvDBCalcEdit1: TJvDBCalcEdit;
    dbedtFPG_BOLETO_CONF: TJvDBComboEdit;
    grpParcelas: TGroupBox;
    lbl1: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    btnGerarParcelas: TBitBtn;
    edtIntervaloDias: TJvCalcEdit;
    dbcbbFPG_ENTRADA: TJvDBComboBox;
    dbedtFPG_NR_PARCELAS: TJvDBCalcEdit;
    cxgrdFormaPagto: TcxGrid;
    cxgrdFormaPagtoDBTableView1: TcxGridDBTableView;
    cxgrdFormaPagtoDBTableView1FPGP_SEQUENCIA: TcxGridDBColumn;
    cxgrdFormaPagtoDBTableView1FPGP_PRAZO_DIAS: TcxGridDBColumn;
    cxgrdFormaPagtoDBTableView1FPGP_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdFormaPagtoLevel1: TcxGridLevel;
    dbcbbFPG_FORMA_PAGTO_NFE: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnGerarParcelasClick(Sender: TObject);
    procedure cxgrdFormaPagtoDBTableView1EditValueChanged(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
    procedure dbcbbFPG_ESPECIE_MOEDAChange(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtFPG_PLANO_CONTASButtonClick(Sender: TObject);
    procedure dbedtFPG_PLANO_CONTASExit(Sender: TObject);
    procedure dbedtFPG_BOLETO_CONFExit(Sender: TObject);
    procedure dbedtFPG_BOLETO_CONFButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela();
    procedure CarregarDadosPlanoContas();
    procedure CarregarDadosConvenio();
  public
    { Public declarations }
  end;

var
  FrmManFormaPagto: TFrmManFormaPagto;

implementation

{$R *.dfm}

uses UDMFormaPagto, UClassFormaPagto, UClassGlobal;

procedure TFrmManFormaPagto.AjustarControleTela;
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  btnGerarParcelas.Enabled := (Acao = 'I') or (Acao = 'A');
  grpParcelas.Enabled := (Acao = 'I') or (Acao = 'A');
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  pgcManutencao.ActivePage := tsDadosPrincipais;
  CarregarDadosPlanoContas;
  CarregarDadosConvenio;
  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtFPG_DESCRICAO.SetFocus;
end;

procedure TFrmManFormaPagto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFormaPagto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFormaPagto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os forma pagamento de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFormaPagto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.btnGerarParcelasClick(Sender: TObject);
begin
  inherited;
  try
    if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS.AsInteger = 0) then
    begin
      dbedtFPG_NR_PARCELAS.SetFocus;
      raise Exception.Create('Informe o Número de Parcelas');
    end;
    if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString = EmptyStr) then
    begin
      dbcbbFPG_ENTRADA.SetFocus;
      raise Exception.Create('Informe se Forma de Pagamento terá entrada ou não');
    end;

    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
      if (MessageDlg('As Parcelas serão excluídas e incluídas novamente. Tem certeza q deseja continuar ?', mtConfirmation, mbYesNo, 0) = mrNo) then  Exit;
    UClassFormaPagto.GerarParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger,
                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS.AsInteger,
                                   edtIntervaloDias.AsInteger,
                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString,
                                   DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ESPECIE_MOEDA.AsString);
    UClassFormaPagto.FecharQueryListaParcelas;
    UClassFormaPagto.AbrirQueryListaParcelas(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger);
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.AsString := UClassFormaPagto.MontarDescricaoResumida();

    btnCancelar.Visible := (Acao = 'I');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.CarregarDadosConvenio;
var
  vBoletoConfig: TBoletoConfig;
  vAberturaConf: TParametro;
begin
  edtBanco.Clear;
  edtAgencia.Clear;
  edtConta.Clear;
  if not(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_BOLETO_CONF.AsInteger > 0) then
    Exit;
  vBoletoConfig := UClassBoleto.RetornarDadosBoletoConfig(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_BOLETO_CONF.AsInteger);
  try
    edtBanco.Text := vBoletoConfig.BolBoletoBanco + ' - ' + vBoletoConfig.BolBoletoNomeBanco;
    edtAgencia.Text           := vBoletoConfig.BolBoletoAgencia;
    edtConta.Text             := vBoletoConfig.BolBoletoConta;
    if (vBoletoConfig.BolBoletoConf = 0) then
    begin
      edtBanco.Clear;
      edtAgencia.Clear;
      edtConta.Clear;
      DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_BOLETO_CONF.Clear;
      raise Exception.Create('Convênio informado não existe.');
    end;
  finally
    FreeAndNil(vBoletoConfig);
  end;
end;

procedure TFrmManFormaPagto.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodPlanoContas.Clear;
  edtDescPlanoContas.Clear;
  if not(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.Clear;
        dbedtFPG_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.PTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.Clear;
        dbedtFPG_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescPlanoContas.Text := vPlanoContas.pDescricao;
  finally
//    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManFormaPagto.cxgrdFormaPagtoDBTableView1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
  registro: TBookmark;
begin
  inherited;
  try
    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.State in [dsEdit, dsInsert]) then
      DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.Post;
    DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA.AsString := UClassFormaPagto.MontarDescricaoResumida();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.dbcbbFPG_ESPECIE_MOEDAChange(Sender: TObject);
begin
  inherited;
  dbedtFPG_TAXA_CARTAO.Enabled := dbcbbFPG_ESPECIE_MOEDA.Text = 'CARTÃO';
end;

procedure TFrmManFormaPagto.dbedtFPG_BOLETO_CONFButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassBoleto.RetornaQueryPesquisaConfig, 990, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Convênios';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_BOLETO_CONF.AsInteger := DMBoleto.fdqryPESQUISA_BOL_CONFBOLC_ID.AsInteger;
        CarregarDadosConvenio;
        dbedtFPG_BOLETO_CONF.SetFocus;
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

procedure TFrmManFormaPagto.dbedtFPG_BOLETO_CONFExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosConvenio();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.dbedtFPG_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    try
      UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
      FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
        CarregarDadosPlanoContas();
        dbedtFPG_PLANO_CONTAS.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassPlanoContas.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.dbedtFPG_PLANO_CONTASExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure TFrmManFormaPagto.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Forma_Pagto';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_FORMA_PAGTO', 'fpg_empresa');
    UClassFormaPagto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsInteger;
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFormaPagto.fdqryTB_FORMA_PAGTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TFrmManFormaPagto.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_FORMA_PAGTO', DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ID.AsString, DMFormaPagto.fdtrnsFormaPagto, False);
  end
end;

function TFrmManFormaPagto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtFPG_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFPG_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORMA PAGTO NF-e 4.0', dbcbbFPG_FORMA_PAGTO_NFE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbFPG_FORMA_PAGTO_NFE.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ESPECIE_MOEDA.AsString = 'BL') and not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CONVÊNIO', dbedtFPG_BOLETO_CONF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFPG_BOLETO_CONF.SetFocus;
    Result := False;
    Exit;
  end;

  if not(DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.RecordCount > 0) then
  begin
    mensagem := 'Não foi gerado parcelas para Forma de Pagamento. VERIFIQUE!!!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnGerarParcelas.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMFormaPagto.fdqryTB_FORMA_PAGTOFPG_ENTRADA.AsString = 'S') then
  begin
    DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELAS.First;
    if (DMFormaPagto.fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_ESPECIE_MOEDA.AsString = 'CC') then
    begin
      mensagem := 'Primeira parcela no Cartão, Forma de Pagamento não pode ter ENTRADA. VERIFIQUE!!!';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdFormaPagto.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  Result := True;
end;

end.
