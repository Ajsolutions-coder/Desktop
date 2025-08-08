unit UManRepresentada;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxContainer, JvDBControls,
  cxDBLookupComboBox,
  JvDBCombobox,
  cxTextEdit, cxDBEdit,
  Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  cxDBData, cxImageComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridCustomView, dxGDIPlusClasses, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, JvBaseEdits, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask,
  JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.Buttons,
  cxCheckBox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, ACBrCEP, Vcl.Menus, cxButtons, cxMemo, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxDateRanges, dxScrollbarAnnotations, cxCalc,
  cxCurrencyEdit, Vcl.Imaging.jpeg, System.ImageList, Vcl.ImgList;

type
  TFrmManRepresentada = class(TFrmManPadrao)
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnl1: TPanel;
    pnl2: TPanel;
    grpContato: TGroupBox;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label20: TLabel;
    dbedtREP_TELEFONE: TcxDBTextEdit;
    dbedtREP_FAX: TcxDBTextEdit;
    dbedtREP_CELULAR: TcxDBTextEdit;
    dbedtREP_EMAIL: TcxDBTextEdit;
    dbedtREP_CONTATO: TcxDBTextEdit;
    grpEndereco: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label18: TLabel;
    lbUF: TLabel;
    Label19: TLabel;
    lbCodMunicipio: TLabel;
    dbedtREP_ENDERECO: TcxDBTextEdit;
    dbedtREP_COMPLEMENTO: TcxDBTextEdit;
    dbedtREP_NUMERO: TcxDBTextEdit;
    dbedtREP_BAIRRO: TcxDBTextEdit;
    dbcbbREP_CIDADE: TcxDBLookupComboBox;
    dbmskREP_CEP: TcxDBMaskEdit;
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    btnConsultarCNPJCPF: TSpeedButton;
    dbedtREP_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtREP_RSOCIAL_NOME: TcxDBTextEdit;
    dbedtREP_IE_RG: TcxDBTextEdit;
    dbedtREP_ID: TcxDBTextEdit;
    edtdbREP_DT_CADASTRO: TJvDBDateEdit;
    dbcbbREP_STATUS: TJvDBComboBox;
    edtdbREP_DT_INSTITUICAO: TJvDBDateEdit;
    dbcbbREP_TIPO_PESSOA: TJvDBComboBox;
    dbmskREP_CNPJ_CPF: TcxDBMaskEdit;
    pgcDiversos: TPageControl;
    tsDiversos: TTabSheet;
    pnl3: TPanel;
    grpConta: TGroupBox;
    cbbREP_BANCO: TcxDBLookupComboBox;
    lbl5: TLabel;
    dbedtREP_AGENCIA: TcxDBTextEdit;
    lbl6: TLabel;
    dbedtREP_NUMERO_CONTA: TcxDBTextEdit;
    lbl21: TLabel;
    btnIncluirBanco: TSpeedButton;
    lbl51: TLabel;
    dbedtREP_TITULAR_CONTA: TcxDBTextEdit;
    tsObservacao: TTabSheet;
    cxdbmREP_OBSERVACAO: TcxDBMemo;
    pnl4: TPanel;
    grpDiversos: TGroupBox;
    lbl45: TLabel;
    dbedtREP_PRAZO_ENTREGA: TJvDBCalcEdit;
    grpComissao: TGroupBox;
    Label4: TLabel;
    dbedtREP_COMISSAO_FATURAMENTO: TJvDBCalcEdit;
    Label23: TLabel;
    dbedtREP_COMISSAO_RECEBIMENTO: TJvDBCalcEdit;
    grpComercializacao: TGroupBox;
    cxdbmREP_COMERCIALIZACAO: TcxDBMemo;
    tsFinanceiro: TTabSheet;
    pgcFinanceiro: TPageControl;
    tsRecebimentosAbertos: TTabSheet;
    pnlRecebimentosAbertos: TPanel;
    pnlLegendaRec: TPanel;
    btnBorderoRec: TBitBtn;
    btnImprimirRec: TBitBtn;
    btnImprimirItens: TBitBtn;
    grp2: TGroupBox;
    lbl12: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    lbl17: TLabel;
    lbl18: TLabel;
    img13: TImage;
    img14: TImage;
    img15: TImage;
    img17: TImage;
    img19: TImage;
    Panel1: TPanel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl20: TLabel;
    Label25: TLabel;
    lbl67: TLabel;
    edtRecAbertoDebito: TcxCurrencyEdit;
    edtRecAbertoJuros: TcxCurrencyEdit;
    edtRecAbertoCredito: TcxCurrencyEdit;
    edtRecAbertoTotal: TcxCurrencyEdit;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtTotalSelecionado: TcxCurrencyEdit;
    cxgrdRecAbertos: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxgrdGridDBTableViewSelecionado: TcxGridDBColumn;
    cxgrdbclmn9: TcxGridDBColumn;
    cxgrdbclmn10: TcxGridDBColumn;
    cxgrdbclmn11: TcxGridDBColumn;
    cxgrdbclmn12: TcxGridDBColumn;
    cxgrdbclmn13: TcxGridDBColumn;
    cxGridDBTableView3REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxGridDBTableView3DIAS_ATRASO: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR: TcxGridDBColumn;
    cxGridDBTableView3VALOR_JUROS: TcxGridDBColumn;
    cxGridDBTableView3FC_VALOR_DOCUMENTO: TcxGridDBColumn;
    cxGridDBTableView3FC_VALOR_ABERTO: TcxGridDBColumn;
    cxGridDBTableView3REC_COBRAR_JUROS: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR_DESCONTO: TcxGridDBColumn;
    cxGridDBTableView3REC_VALOR_ACRESCIMO: TcxGridDBColumn;
    gridItensDBTableViewGridDBTableView3REC_OBSERVACAO: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    tsRecebimentosBaixados: TTabSheet;
    pnlRecebimentosBaixados: TPanel;
    Panel2: TPanel;
    grp1: TGroupBox;
    lbl23: TLabel;
    lbl25: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    img4: TImage;
    img5: TImage;
    img8: TImage;
    img10: TImage;
    lbl29: TLabel;
    img12: TImage;
    Panel3: TPanel;
    lbl8: TLabel;
    lbl7: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    edtRecBaixadoDebito: TcxCurrencyEdit;
    edtRecBaixadoTotal: TcxCurrencyEdit;
    edtRecBaixadoCredito: TcxCurrencyEdit;
    edtRecBaixadoJuros: TcxCurrencyEdit;
    cxgrdRecBaixados: TcxGrid;
    cxgrdbtblvwRecBx: TcxGridDBTableView;
    cxgrdbclmnGridDBTableView4REC_STATUS: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_TIPO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_ID: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView4REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecBxFC_DIAS_ATRASO: TcxGridDBColumn;
    cxgrdbclmnRecBxDATA_ULT_REC: TcxGridDBColumn;
    cxgrdbtblvwRecBxREC_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecBxREC_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmnRecBxFC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnRecBxFC_VALOR_PAGO: TcxGridDBColumn;
    cxgrdbclmnRecBxREC_COBRAR_JUROS: TcxGridDBColumn;
    cxgrdbtblvwRecBaixadosDBTableView1: TcxGridDBTableView;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ACAO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_DT_ACAO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_VALOR: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ORIGEM_MOVIMENTO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_ORIGEM_NUMERO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1RIT_USUARIO: TcxGridDBColumn;
    cxgrdbclmnRecBaixadosDBTableView1USU_NOME: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxgrdRecBaixadosLevel1: TcxGridLevel;
    ilFinanceiro: TImageList;
    ilImagem: TImageList;
    grp3: TGroupBox;
    lbl9: TLabel;
    lbl13: TLabel;
    edtDescPlanoContas: TcxTextEdit;
    dbedtREP_PLANO_CONTAS: TJvDBComboEdit;
    edtCodPlanoContas: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtVDR_CEPKeyPress(Sender: TObject; var Key: Char);
    procedure dbcbbREP_CIDADEExit(Sender: TObject);
    procedure dbedtREP_RSOCIAL_NOMEKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtREP_FANTASIA_APELIDOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtREP_ENDERECOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtREP_NUMEROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtREP_COMPLEMENTOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtREP_BAIRROKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtREP_CONTATOKeyPress(Sender: TObject; var Key: Char);
    procedure dbedtVDR_CNPJ_CPFKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbcbbREP_TIPO_PESSOAChange(Sender: TObject);
    procedure dbmskVDR_CNPJ_CPFExit(Sender: TObject);
    procedure dbmskREP_CEPExit(Sender: TObject);
    procedure btnConsultarCNPJCPFClick(Sender: TObject);
    procedure btnIncluirBancoClick(Sender: TObject);
    procedure pgcFinanceiroChange(Sender: TObject);
    procedure btnBorderoRecClick(Sender: TObject);
    procedure dbedtREP_PLANO_CONTASButtonClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosCidade();
    procedure CarregarDadosPlanoContas();

    procedure CalcularTotalRecebimentosAbertos;
    procedure CalcularTotalRecebimentosBaixados;
    function TotalRecebimentosVencidos(pID: integer): Currency;
    procedure TotalizarSelecao();
    procedure DesmarcarCobrarJuros();

  public
    { Public declarations }
  end;

var
  FrmManRepresentada: TFrmManRepresentada;
  vAcaoTabelaServ: String;

implementation

{$R *.dfm}

uses UDMRepresentada, UClassRepresentada, UClassGlobal, UClassCidade, UDMAuditoria,
  UClassAuditoria, UManFornecedor, UDMFornecedor, UClassFornecedor, UntPesquisar, UDMBase, UDMCidade, UDMBanco, UManConsultaCNPJ, UManBanco, UManBorderoRecebimento,
  UClassBorderoRecebimento, UDMBorderoRecebimento, UClassPlanoContas,
  UDMPlanoContas;

procedure TFrmManRepresentada.AjustarControlesTela;
begin
  pnlDados.Enabled := True;

  if (Acao <> 'R') then
    pgcManutencao.ActivePage := tsDadosPrincipais;

  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosCidade();

  //Tipo Serviço

  if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J') then
    dbmskREP_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskREP_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;

  btnBorderoRec.Enabled := (Acao = 'R') and (TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Recebimento').pNomeAcao <> EmptyStr);
  btnImprimirRec.Visible := False;//(Acao = 'R');
  btnImprimirItens.Visible := False;//(Acao = 'R');
end;

procedure TFrmManRepresentada.btnBorderoRecClick(Sender: TObject);
begin
  inherited;

  TotalizarSelecao;

  if (edtTotalSelecionado.Value = 0) then
  begin
    MessageDlg('Nenhum recebimento selecionado.', mtWarning, [mbOK], 0);
    Exit;
  end;
  try
    //Incluo o bordero
    UClassRepresentada.IncluirBorderoRecebimento;
    //Mostro o resultado na tela
    ParametroAbertura.pInteger01 := UClassRepresentada.vBorderoRecebimento;
    FrmManBorderoRecebimento := TFrmManBorderoRecebimento.Create(Self, 'A', ParametroAbertura);
    FrmManBorderoRecebimento.ShowModal;
  finally
    if (UClassRepresentada.vBorderoRecebimento > 0) then
    begin
      try
        try
          //Abrir Query Filtrando
          UClassBorderoRecebimento.AbrirQueryReciboPagamento(UClassRepresentada.vBorderoRecebimento,
                                                             DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger);
          //Gerar Relatório
          if (DMBorderoRecebimento.fdqryReciboPagamento.RecordCount > 0) then
          begin
            if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_TIPO_IMPRESSAO.AsString = 'R') then
              UClassBorderoRecebimento.ImprimirReciboPagamento
            else
              UClassBorderoRecebimento.ImprimirReciboPagamentoFast;
          end;
        finally
          UClassBorderoRecebimento.FecharQueryReciboPagamento;
          DMBorderoRecebimento.fdqryTB_ECF.Close;
        end;
      except
        on E : Exception do
        begin
          MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
        end;
      end;
    end;

    UClassRepresentada.vBorderoRecebimento := 0;
    FrmManBorderoRecebimento.Release;

    //UClassCliente.AbrirQueryRecebimentosAbertos(DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger);
    DMRepresentada.fdqryLISTA_REC_ABERTO.Refresh;
  end;
end;

procedure TFrmManRepresentada.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Representada?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassRepresentada.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRepresentada.fdqryTB_Representada), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRepresentada.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Representada?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRepresentada.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRepresentada.fdqryTB_Representada), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRepresentada.btnConsultarCNPJCPFClick(Sender: TObject);
begin
  inherited;
  if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J') then
  begin
    // Consultar CNPJ
    try
      FrmManConsultaCNPJ := TFrmManConsultaCNPJ.Create(Self, 'IMP', ParametroAbertura);
      FrmManConsultaCNPJ.medtCNPJ.Text := Trim(dbmskREP_CNPJ_CPF.Text);
      if (FrmManConsultaCNPJ.ShowModal = mrOk) then
      begin
        DMRepresentada.fdqryTB_REPRESENTADAREP_RSOCIAL_NOME.AsString     := FrmManConsultaCNPJ.ACBrConsultaCNPJ.RazaoSocial;
        DMRepresentada.fdqryTB_REPRESENTADAREP_DT_INSTITUICAO.AsDateTime  := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Abertura;
        DMRepresentada.fdqryTB_REPRESENTADAREP_FANTASIA_APELIDO.AsString := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Fantasia;
        DMRepresentada.fdqryTB_REPRESENTADAREP_ENDERECO.AsString         := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Endereco;
        DMRepresentada.fdqryTB_REPRESENTADAREP_NUMERO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Numero;
        DMRepresentada.fdqryTB_REPRESENTADAREP_COMPLEMENTO.AsString      := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Complemento;
        DMRepresentada.fdqryTB_REPRESENTADAREP_BAIRRO.AsString           := FrmManConsultaCNPJ.ACBrConsultaCNPJ.Bairro;
        DMRepresentada.fdqryTB_REPRESENTADAREP_CEP.AsString              := TGlobal.GetInstance.RemoveMascara(FrmManConsultaCNPJ.ACBrConsultaCNPJ.CEP);
      end;
    finally
      FrmManConsultaCNPJ.Release;
    end;
  end;
end;

procedure TFrmManRepresentada.btnIncluirBancoClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'I', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TFrmManRepresentada.CalcularTotalRecebimentosAbertos;
var
  registro: TBookmark;
  vValorDebito, vValorCredito, vValorJuros, vValorTotal: Currency;
begin
  vValorDebito := 0;
  vValorCredito := 0;
  vValorJuros := 0;
  vValorTotal := 0;
  // Percorre Recebimentos Abertos e Calcula totais apenas se Query estiver ativa
  if (DMRepresentada.fdqryLISTA_REC_ABERTO.Active) then
  begin
    //  Recebimentos Abertos
    registro := DMRepresentada.fdqryLISTA_REC_ABERTO.GetBookmark;
    DMRepresentada.fdqryLISTA_REC_ABERTO.DisableControls;
    DMRepresentada.fdqryLISTA_REC_ABERTO.First;

    while not(DMRepresentada.fdqryLISTA_REC_ABERTO.Eof) do
    begin
      // Se for Debito
      if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
      begin
        if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
        begin
          vValorDebito := (vValorDebito + DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_ABERTO.AsFloat - DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat);
          vValorJuros := (vValorJuros + DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_JUROS.AsFloat)
        end
        else
          vValorDebito := (vValorDebito + DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat);
      end
      else // Se For Juros
      if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        vValorJuros := (vValorJuros + DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat)
      else // Se For Crédito
      if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        vValorCredito := (vValorCredito + DMRepresentada.fdqryLISTA_REC_ABERTOVALOR_DOC_ABERTO.AsFloat);

      DMRepresentada.fdqryLISTA_REC_ABERTO.Next;
    end;
    DMRepresentada.fdqryLISTA_REC_ABERTO.EnableControls;
    if (Registro <> nil) and (DMRepresentada.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
      DMRepresentada.fdqryLISTA_REC_ABERTO.GotoBookmark(Registro);
      DMRepresentada.fdqryLISTA_REC_ABERTO.FreeBookmark(Registro);
    end;

    // Total Recebido = (Debito + Juros - Crédito)
    vValorTotal := (vValorDebito + vValorJuros - vValorCredito);
  end;
  edtRecAbertoDebito.Value   := vValorDebito;
  edtRecAbertoJuros.Value    := vValorJuros;
  edtRecAbertoCredito.Value  := vValorCredito;
  edtRecAbertoTotal.Value    := vValorTotal;
end;

procedure TFrmManRepresentada.CalcularTotalRecebimentosBaixados;
begin

end;

procedure TFrmManRepresentada.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lbUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMRepresentada.fdqryTB_REPRESENTADAREP_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMRepresentada.fdqryTB_REPRESENTADAREP_CIDADE.AsInteger, EmptyStr);
    lbUF.Caption := vCidade.CidUF;
    lbCodMunicipio.Caption := vCidade.CidCodMunicipio;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMRepresentada.fdqryTB_REPRESENTADAREP_CEP.AsString = EmptyStr)then
      DMRepresentada.fdqryTB_REPRESENTADAREP_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMRepresentada.fdqryTB_REPRESENTADAREP_CIDADE.Clear;
      dbcbbREP_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManRepresentada.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtCodPlanoContas.Clear;
  edtDescPlanoContas.Clear;
  if not(DMRepresentada.fdqryTB_REPRESENTADAREP_PLANO_CONTAS.AsInteger > 0) then
    Exit;
//
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(DMRepresentada.fdqryTB_REPRESENTADAREP_PLANO_CONTAS.AsInteger, EmptyStr);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vPlanoContas.pId = 0) then
      begin
        MessageDlg('Contas não encontrada, verifique!', mtWarning, [mbOk], 0);
        DMRepresentada.fdqryTB_REPRESENTADAREP_PLANO_CONTAS.Clear;
        dbedtREP_PLANO_CONTAS.SetFocus;
        Exit;
      end;
      if (vPlanoContas.pTem_Filho = 'S') then   // Testar se não for ultimo nivel não pode ser informado
      begin
        MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
        if (Acao = 'I') or (Acao = 'A') then
          DMRepresentada.fdqryTB_REPRESENTADAREP_PLANO_CONTAS.Clear;
        dbedtREP_PLANO_CONTAS.SetFocus;
        Exit;
      end;

      DMRepresentada.fdqryTB_REPRESENTADAREP_PLANO_CONTAS.AsInteger := vPlanoContas.pId;
    end;
    edtCodPlanoContas.Text  := vPlanoContas.pCodigo;
    edtDescPlanoContas.Text := vPlanoContas.pDescricao;
  finally
    //FreeAndNil(vPlanoContas);
  end;
end;

procedure TFrmManRepresentada.dbcbbREP_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRepresentada.fdqryTB_Representada), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRepresentada.dbcbbREP_TIPO_PESSOAChange(Sender: TObject);
begin
  inherited;
  if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J') then
    dbmskREP_CNPJ_CPF.Properties.EditMask := '00\.000\.000/0000-00;0;_'
  else
    dbmskREP_CNPJ_CPF.Properties.EditMask := '000\.000\.000\-00;0;_';
end;

procedure TFrmManRepresentada.dbedtREP_BAIRROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtVDR_CEPKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtVDR_CNPJ_CPFKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (not(TGlobal.GetInstance.VerificarCaracterNumerais(key))) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtREP_COMPLEMENTOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtREP_CONTATOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtREP_ENDERECOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtREP_FANTASIA_APELIDOKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtREP_NUMEROKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbedtREP_PLANO_CONTASButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa('R', 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMRepresentada.fdqryTB_REPRESENTADAREP_PLANO_CONTAS.AsInteger := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsInteger;
      CarregarDadosPlanoContas;
      dbedtREP_PLANO_CONTAS.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;

end;

procedure TFrmManRepresentada.dbedtREP_RSOCIAL_NOMEKeyPress(Sender: TObject;
  var Key: Char);
begin
  inherited;
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TFrmManRepresentada.dbmskREP_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMRepresentada.fdqryTB_REPRESENTADAREP_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMRepresentada.fdqryTB_REPRESENTADAREP_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMRepresentada.fdqryTB_REPRESENTADAREP_ENDERECO.AsString    := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False);
        DMRepresentada.fdqryTB_REPRESENTADAREP_COMPLEMENTO.AsString := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False);

        DMRepresentada.fdqryTB_REPRESENTADAREP_BAIRRO.AsString      := TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False);

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMRepresentada.fdqryTB_REPRESENTADAREP_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TFrmManRepresentada.dbmskVDR_CNPJ_CPFExit(Sender: TObject);
begin
  inherited;
    if (Trim(DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString) <> EmptyStr) then
  begin
    if UClassRepresentada.ExisteCNPJCPF(DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger, DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString) then
    begin
      MessageDlg(TGlobal.GetInstance.iif(DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ', mtWarning, [mbOk], 0);
      dbmskREP_CNPJ_CPF.SetFocus;
    end;

    if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString)) then
      begin
        MessageDlg(mensagem, mtWarning, [mbOk], 0);
        dbmskREP_CNPJ_CPF.SetFocus;
      end;
    end
    else
    if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'F') then
    begin
      if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString)) then
      begin
        MessageDlg(mensagem, mtWarning, [mbOk], 0);
        dbmskREP_CNPJ_CPF.SetFocus;
      end;
    end
  end;
end;

procedure TFrmManRepresentada.DesmarcarCobrarJuros;
var
  qtSel: Integer;
  reg: TBookmark;
begin
//  if not(DMRepresentada.fdqryLISTA_REC_ABERTO.Active) then
//    Exit;
//  // Atualizar dados rodapé
//  qtSel := 0;
//  reg := DMRepresentada.fdqryLISTA_REC_ABERTO.GetBookmark;
//  DMRepresentada.fdqryLISTA_REC_ABERTO.DisableControls;
//  try
//    DMRepresentada.fdqryLISTA_REC_ABERTO.First;
//    while (not (DMRepresentada.fdqryLISTA_REC_ABERTO.Eof)) do
//    begin
//      if (DMRepresentada.fdqryTB_reCLIENTECLI_DIAS_CARENCIA.AsInteger > 0) then
//      begin
//        if (DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > DMCliente.fdqryTB_CLIENTECLI_DIAS_CARENCIA.AsInteger) then
//          UClassCliente.AtualizarCobrarJurosCliente(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger, 'S')
//        else
//          UClassCliente.AtualizarCobrarJurosCliente(DMCliente.fdqryLISTA_REC_ABERTOREC_ID.AsInteger, 'N');
//      end;
//      DMCliente.fdqryLISTA_REC_ABERTO.Next;
//    end;
//    if (DMCliente.fdtrnsCliente.Active) then
//      DMCliente.fdtrnsCliente.CommitRetaining;
//  finally
//    if (reg <> nil) and (DMCliente.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
//    begin
//       DMCliente.fdqryLISTA_REC_ABERTO.GotoBookmark(reg);
//       DMCliente.fdqryLISTA_REC_ABERTO.FreeBookmark(reg);
//    end;
//    DMCliente.fdqryLISTA_REC_ABERTO.EnableControls;
//  end;
//  DMCliente.fdqryLISTA_REC_ABERTO.Refresh;
end;

procedure TFrmManRepresentada.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TFrmManRepresentada.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Representada';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_REPRESENTADA', 'rep_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRepresentada.fdqryTB_REPRESENTADA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
  try
    UClassRepresentada.IniciarCadastro(Acao, ParametroAbertura);

    AjustarControlesTela();

    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbREP_TIPO_PESSOA.SetFocus;

    if (Acao = 'R') then
    begin
      pgcManutencao.ActivePage := tsFinanceiro;
      pgcFinanceiroChange(sender);
      DesmarcarCobrarJuros;
      cxgrdRecAbertos.SetFocus;
      btnFechar.Visible := True;
      btnCancelar.Visible := False;
      btnConfirmar.Visible := False;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRepresentada.fdqryTB_REPRESENTADA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRepresentada.pgcFinanceiroChange(Sender: TObject);
begin
  inherited;
  // se acessar a Aba de Recebimentos Baixados e Query ainda não estiver aberta abre a query
  if (pgcFinanceiro.ActivePage = tsRecebimentosAbertos) and not(DMRepresentada.fdqryLISTA_REC_ABERTO.active) then
  begin
    UClassRepresentada.AbrirQueryRecebimentosAbertos(DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger);
    CalcularTotalRecebimentosAbertos;
    TotalizarSelecao;
  end;
  if (pgcFinanceiro.ActivePage = tsRecebimentosBaixados) and not(DMRepresentada.fdqryLISTA_REC_BAIXADO.Active) then
  begin
    UClassRepresentada.AbrirQueryRecebimentosBaixados(DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger);
    CalcularTotalRecebimentosBaixados;
  end;
end;

procedure TFrmManRepresentada.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_REPRESENTADA', DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsString, DMRepresentada.fdtrnsRepresentada)
  else
  if (pgcManutencao.ActivePage = tsFinanceiro) then
  begin
    if (tsRecebimentosAbertos.TabVisible) then
      pgcFinanceiro.ActivePage := tsRecebimentosAbertos
    else
    if (tsRecebimentosBaixados.TabVisible) then
      pgcFinanceiro.ActivePage := tsRecebimentosBaixados;

    pgcFinanceiroChange(sender);
  end;
end;

procedure TFrmManRepresentada.TotalizarSelecao;
var
  qtCredSelecionado, qtRecSelecionado, qtJurosSelecionado, qtSel: Integer;
  vlCredSelecionado, vlRecSelecionado, vlJurosSelecionado: Real;
  reg: TBookmark;
begin
  //Aqui apelei
  CalcularTotalRecebimentosAbertos;

  if not(DMRepresentada.fdqryLISTA_REC_ABERTO.Active) then
    Exit;

  // Atualizar dados rodapé
  qtCredSelecionado := 0;
  qtRecSelecionado := 0;
  qtJurosSelecionado := 0;
  qtSel := 0;
  vlCredSelecionado := 0;
  vlRecSelecionado := 0;
  vlJurosSelecionado := 0;
  reg := DMRepresentada.fdqryLISTA_REC_ABERTO.GetBookmark;
  DMRepresentada.fdqryLISTA_REC_ABERTO.DisableControls;
  try
    DMRepresentada.fdqryLISTA_REC_ABERTO.First;
    while (not (DMRepresentada.fdqryLISTA_REC_ABERTO.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_SELECIONADO.AsString = 'S') then
      begin
        if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'CR') then
        begin
          inc(qtCredSelecionado);
          vlCredSelecionado := vlCredSelecionado + DMRepresentada.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
        end
        else
        if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'DP') then
        begin
          if (DMRepresentada.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat > (DMRepresentada.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMRepresentada.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMRepresentada.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0))) then
          begin
            inc(qtRecSelecionado);
            if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') then
              //vlRecSelecionado := vlRecSelecionado + DMCliente.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat - DMCliente.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat - TGlobal.GetInstance.iif(DMCliente.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMRepresentada.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0)
              vlRecSelecionado := vlRecSelecionado + DMRepresentada.fdqryLISTA_REC_ABERTOFC_VALOR_DOCUMENTO.AsFloat
            else
              vlRecSelecionado := vlRecSelecionado + DMRepresentada.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;

            if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_COBRAR_JUROS.AsString = 'S') and (DMRepresentada.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat +  TGlobal.GetInstance.iif(DMRepresentada.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMRepresentada.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0) > 0) then
            begin
              inc(qtJurosSelecionado);
              vlJurosSelecionado := vlJurosSelecionado + DMRepresentada.fdqryLISTA_REC_ABERTOJUROS_ABERTO.AsFloat + TGlobal.GetInstance.iif(DMRepresentada.fdqryLISTA_REC_ABERTODIAS_ATRASO.AsInteger > 0, DMRepresentada.fdqryLISTA_REC_ABERTOREC_VALOR_MULTA.AsFloat, 0);
            end
          end
          else
          begin
            inc(qtJurosSelecionado);
            vlJurosSelecionado := vlJurosSelecionado + DMRepresentada.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
          end;
        end
        else
        if (DMRepresentada.fdqryLISTA_REC_ABERTOREC_TIPO.AsString = 'JR') then
        begin
          inc(qtJurosSelecionado);
          vlJurosSelecionado := vlJurosSelecionado + DMRepresentada.fdqryLISTA_REC_ABERTOFC_VALOR_ABERTO.AsFloat;
        end;
        inc(qtSel);
      end;

      DMRepresentada.fdqryLISTA_REC_ABERTO.Next;
    end;
  finally
    if (reg <> nil) and (DMRepresentada.fdqryLISTA_REC_ABERTO.RecordCount > 0) then
    begin
       DMRepresentada.fdqryLISTA_REC_ABERTO.GotoBookmark(reg);
       DMRepresentada.fdqryLISTA_REC_ABERTO.FreeBookmark(reg);
    end;
    DMRepresentada.fdqryLISTA_REC_ABERTO.EnableControls;
  end;

  // Atualizar Labels
  edtTotalSelecionado.Text := FormatFloat('#,###,##0.00', vlRecSelecionado);
  edtTotalSelecionado.Refresh;
end;

function TFrmManRepresentada.TotalRecebimentosVencidos(pID: integer): Currency;
begin

end;

function TFrmManRepresentada.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'RAZÃO SOCIAL', dbedtREP_RSOCIAL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREP_RSOCIAL_NOME.SetFocus;
    Result := False;
    Exit;
  end;
   // Validar CNPJ
  if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CNPJ','', DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.Clear;
      dbmskREP_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end;

  // Validar IE
    if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'IE',lbUF.Caption , dbedtREP_IE_RG.text)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      dbedtREP_IE_RG.SetFocus;
      Result := false;
     Exit;
    end;
  end
  else
  if (DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'F') then
  begin
    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString)) then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.Clear;
      dbmskREP_CNPJ_CPF.SetFocus;
       Result := False;
      Exit;
    end;
  end;

  if (UClassRepresentada.ExisteCNPJCPF(DMRepresentada.fdqryTB_REPRESENTADAREP_ID.AsInteger, DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.AsString)) then
  begin
    mensagem := TGlobal.GetInstance.iif(DMRepresentada.fdqryTB_REPRESENTADAREP_TIPO_PESSOA.AsString = 'J','CNPJ', 'CPF') +' já cadastrado ';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    DMRepresentada.fdqryTB_REPRESENTADAREP_CNPJ_CPF.Clear;
    dbmskREP_CNPJ_CPF.SetFocus;
    Result := False;
    Exit;
  end;

   // Endereço
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENDEREÇO', dbedtREP_ENDERECO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREP_ENDERECO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NÚMERO', dbedtREP_NUMERO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREP_NUMERO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'BAIRRO', dbedtREP_BAIRRO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtREP_BAIRRO.SetFocus;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', dbcbbREP_CIDADE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbREP_CIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  // Validar Cep
  if not (TGlobal.GetInstance.ValidarDocumento(mensagem, 'CEP','', DMRepresentada.fdqryTB_REPRESENTADAREP_CEP.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbmskREP_CEP.SetFocus;
    Result := false;
    Exit;
  end;

  Result := True;
end;

end.
