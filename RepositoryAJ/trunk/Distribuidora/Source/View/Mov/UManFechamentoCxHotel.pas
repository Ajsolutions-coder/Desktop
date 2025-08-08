unit UManFechamentoCxHotel;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxTextEdit, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  cxDBEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxCurrencyEdit,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass,
  frxDBSet;

type
  TFrmManFechamentoCxHotel = class(TFrmManPadrao)
    grpTotais: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    dbedtFCX_VALOR_TOTAL: TcxDBCurrencyEdit;
    dbedtFCX_VALOR_CAIXA: TcxDBCurrencyEdit;
    dbedtFCX_VALOR_DIFERENCA: TcxDBCurrencyEdit;
    grpValores: TGroupBox;
    cxgrdValoresCaixa: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxGridLevel6: TcxGridLevel;
    pnlCabecalho: TPanel;
    tsMovimentosCaixa: TTabSheet;
    pnl1: TPanel;
    cxgrdMovCaixa: TcxGrid;
    cxgrdbtblvwMovCaixa: TcxGridDBTableView;
    cxGridLevel2: TcxGridLevel;
    cxgrdbclmncxgrdbtblvw1FCXI_DIFERENCA: TcxGridDBColumn;
    cxstylCor4: TcxStyle;
    cxgrdbclmncxgrdbtblvw1FCXI_VALOR_DEBITO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1FCXI_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1FCXI_VALOR_MOEDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1FCXI_VALOR_CAIXA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1FCXI_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ID: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DEBITO_CREDITO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_VALOR: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_USUARIO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_HISTORICO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_STATUS: TcxGridDBColumn;
    cxgrdbclmnMovCaixaPLC_CODIGO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaPLC_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnMovCaixaUSU_NOME: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ESPECIE_MOEDA: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ORIGEM: TcxGridDBColumn;
    cxgrdbclmnMovCaixaMOV_ID_ORIGEM: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tsBorderoPagamento: TTabSheet;
    pnl2: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdbtblvwCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1BDP_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_TOTAL_PAGAR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1FOR_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_DINHEIRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_CHEQUE_EMITIDO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_CHEQUE_REC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDP_VALOR_PAGO_CARTAO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    tsBorderoRecebimento: TTabSheet;
    pnl3: TPanel;
    cxgrd1: TcxGrid;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2BDR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_TOTAL_RECEBER: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_TOTAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_JUROS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_CREDITO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_DINHEIRO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2BDR_VALOR_RECEBIDO_CARTAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1BDR_VALOR_MOV_BANCARIA: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    tsChequeRecebido: TTabSheet;
    pnl4: TPanel;
    cxgrdChequeRecebido: TcxGrid;
    cxgrdbtblvwCadastroDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    cxgrdbclmnCadastroDBTableView3CHR_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_SITUACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_NUMERO_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_NUMERO_AGENCIA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_NUMERO_CONTA: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_VALOR_CHEQUE: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CHR_VENCIMENTO_ORIGINAL: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView3CLI_RSOCIAL_NOME: TcxGridDBColumn;
    grp1: TGroupBox;
    lbl8: TLabel;
    lbl17: TLabel;
    dbedtFCX_CAIXA: TJvDBComboEdit;
    edtNomeCaixa: TcxTextEdit;
    grp2: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtFCX_CAIXA_DESTINO: TJvDBComboEdit;
    edtNomeCaixaDestino: TcxTextEdit;
    grpCabecalho: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    dbedtFCX_ID: TcxDBTextEdit;
    dbedtFCX_DT_FECHAMENTO: TJvDBDateEdit;
    dbedtFCX_DT_LANCAMENTO: TcxDBTextEdit;
    dbcbbFCX_STATUS: TJvDBComboBox;
    lbl3: TLabel;
    lbl4: TLabel;
    dbedtFCX_CAIXA2: TJvDBComboEdit;
    edtNomeUsuario: TcxTextEdit;
    lbl11: TLabel;
    dbedtFC_VALOR_CREDITO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_DEBITO: TcxDBCurrencyEdit;
    lbl14: TLabel;
    BitBtn1: TBitBtn;
    frxPREVIEW_CAIXA: TfrxReport;
    frxdbPREVIEW_CX: TfrxDBDataset;
    frxdbPREVIEW_CX_ITEM: TfrxDBDataset;
    tsHospedagens: TTabSheet;
    cxgrd2: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    gridItensDBTableView1HOS_ID: TcxGridDBColumn;
    gridItensDBTableView1HOS_STATUS: TcxGridDBColumn;
    gridItensDBTableView1HOS_APARTAMENTO: TcxGridDBColumn;
    gridItensDBTableView1HOS_DT_INICIO: TcxGridDBColumn;
    gridItensDBTableView1HOS_DT_TERMINO: TcxGridDBColumn;
    gridItensDBTableView1HOS_CLIENTE: TcxGridDBColumn;
    gridItensDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    gridItensDBTableView1HOS_QTDE_HOSPEDE: TcxGridDBColumn;
    gridItensDBTableView1HOS_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    cxgrdbtblvwcxgrd2DBTableView1: TcxGridDBTableView;
    cxgrdlvlcxgrd2Level1: TcxGridLevel;
    cxgrdbtblvwcxgrd2DBTableView2: TcxGridDBTableView;
    gridItensDBTableView1cxgrdbtblvwcxgrd2DBTableView2REC_VALOR: TcxGridDBColumn;
    gridItensDBTableView1cxgrdbtblvwcxgrd2DBTableView2REC_ESPECIE_MOEDA: TcxGridDBColumn;
    tsFrigobar: TTabSheet;
    cxgrdFrigobar: TcxGrid;
    cxgrdbtblvw: TcxGridDBTableView;
    cxgrdbtblvw3: TcxGridDBTableView;
    cxgrdlvl: TcxGridLevel;
    cxgrdbclmnHPRD_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnHPRD_QUANTIDADE: TcxGridDBColumn;
    TabSheet1: TTabSheet;
    pnlOrcamento: TPanel;
    cxGrid1: TcxGrid;
    cxgrdbtblvwOrcamento: TcxGridDBTableView;
    cxgrdCadastroDBTableView1ORC_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_NR_ITENS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1ORC_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwOrcamentoCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbtblvwOrcamentoUSU_NOME: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtFCX_CAIXAExit(Sender: TObject);
    procedure dbedtFCX_CAIXAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtFCX_CAIXAButtonClick(Sender: TObject);
    procedure dbedtFCX_DT_FECHAMENTOExit(Sender: TObject);
    procedure cxgrdbtblvw1EditValueChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure dbedtFCX_CAIXA_DESTINOExit(Sender: TObject);
    procedure dbedtFCX_CAIXA_DESTINOButtonClick(Sender: TObject);
    procedure dbedtFCX_CAIXA_DESTINOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
    procedure CarregarDadosCaixaDestino();
    procedure CarregarDadosUsuario();
    procedure AjustarControleTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManFechamentoCxHotel: TFrmManFechamentoCxHotel;
  vDescCxOrigem, vDescCxDestino, vNomeUsuario: string;

implementation

{$R *.dfm}

uses UDMFechamentoCxFin, UClassFechamentoCxFin, UClassGlobal, UClassCaixa,
  UntPesquisar, UDMCaixa, UDMBase, UClassUsuario;

procedure TFrmManFechamentoCxHotel.AjustarControleTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := (Acao = 'I') or ((Acao = 'A'));
    CarregarDadosCaixa;
    CarregarDadosCaixaDestino;
    CarregarDadosUsuario;
    if ((Acao = 'I') or ((Acao = 'A'))) and (dbedtFCX_CAIXA.Enabled) then
      dbedtFCX_CAIXA.SetFocus
    else
    if ((Acao = 'I') or ((Acao = 'A'))) then
      cxgrdValoresCaixa.SetFocus;
  end;
end;

procedure TFrmManFechamentoCxHotel.BitBtn1Click(Sender: TObject);
begin
  inherited;
  try
    frxPREVIEW_CAIXA.variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    frxPREVIEW_CAIXA.variables['vDescOrigem'] := QuotedStr(vDescCxOrigem);
    frxPREVIEW_CAIXA.variables['vDescDestino'] := QuotedStr(vDescCxDestino);
    frxPREVIEW_CAIXA.variables['vDescUsuario'] := QuotedStr(vNomeUsuario);
    frxPREVIEW_CAIXA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;

end;

procedure TFrmManFechamentoCxHotel.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'I')and (not((MessageDlg('Deseja Cancelar a inclusão do Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrYes))) then
      Exit;
    UClassFechamentoCxFin.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCxHotel.btnConfirmarClick(Sender: TObject);
var
  vFechamento: Integer; // Armazenar id do fechamento para imprimir
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    vFechamento := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger;
    if (Acao = 'I') and not(MessageDlg('Tem certeza que deseja Fechar o Caixa?', mtConfirmation, mbYesNo, 0) = mrYes) then
      Exit;
    if ((Acao = 'C')and not((MessageDlg('Deseja Cancelar o Fechamento de Caixa?', mtConfirmation, mbYesNo, 0) = mrYes))) then
      Exit;
    UClassFechamentoCxFin.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCxHotel.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  if (dbedtFCX_CAIXA.Text = EmptyStr) then
  begin
    edtNomeCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtFCX_CAIXA.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtFCX_CAIXA.Clear;
      dbedtFCX_CAIXA.SetFocus;
      Exit;
    end;
    edtNomeCaixa.Text := vCaixa.PCaxNome;
    vDescCxOrigem := vCaixa.PCaxNome;
    dbedtFCX_CAIXA.Enabled := (vCaixa.PCaxTipo <> 'P');
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManFechamentoCxHotel.CarregarDadosCaixaDestino;
var
  vCaixa: TCaixa;
begin
  if (dbedtFCX_CAIXA_DESTINO.Text = EmptyStr) then
  begin
    edtNomeCaixaDestino.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(dbedtFCX_CAIXA_DESTINO.Text));
  try
    if (Acao = 'I') and (vCaixa.PCaxId = 0) then
    begin
      MessageDlg('Caixa não encontrada, verifique!', mtWarning, [mbOk], 0);
      dbedtFCX_CAIXA_DESTINO.Clear;
      dbedtFCX_CAIXA_DESTINO.SetFocus;
      Exit;
    end;
    edtNomeCaixaDestino.Text := vCaixa.PCaxNome;
    vDescCxDestino := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TFrmManFechamentoCxHotel.CarregarDadosUsuario;
Var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Text := EmptyStr;
  vUsuario := TUsuario.Create;
  try
    if (not (DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO.AsInteger > 0)) then
      exit;
    vUsuario := UClassUsuario.RetornarDadosUsuario(DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO.AsInteger);
    edtNomeUsuario.Text := vUsuario.UsuNome;
    vNomeUsuario := vUsuario.UsuNome;
    // se Não encontrar CIDADE para o ID informado
    if (vUsuario.UsuId = 0) then
    begin
      MessageDlg('Não existe Usuário Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_USUARIO.Clear;
    end;
  finally
    vUsuario.Free;
  end;
end;

procedure TFrmManFechamentoCxHotel.cxgrdbtblvw1EditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  try
    UClassFechamentoCxFin.CalcularFechamentoItem();
    DMFechamentoCxFin.fdqryLISTA_FECHAMENTO_CX_ITEM.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_CAIXAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa(), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixa;
      dbedtFCX_CAIXA.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_CAIXAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
    UClassFechamentoCxFin.FecharCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_CAIXAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFCX_CAIXA.Text = EmptyStr) then
    dbedtFCX_CAIXAButtonClick(sender);
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_CAIXA_DESTINOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCaixa.RetornarQueryPesquisa('T'), 900, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_CAIXA_DESTINO.AsInteger := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsInteger;
      CarregarDadosCaixaDestino;
      dbedtFCX_CAIXA_DESTINO.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassCaixa.FecharQueryPesquisa;
  end;
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_CAIXA_DESTINOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixaDestino;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_CAIXA_DESTINOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFCX_CAIXA_DESTINO.Text = EmptyStr) then
    dbedtFCX_CAIXA_DESTINOButtonClick(sender);
end;

procedure TFrmManFechamentoCxHotel.dbedtFCX_DT_FECHAMENTOExit(Sender: TObject);
begin
  inherited;
  try
    UClassFechamentoCxFin.FecharCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFechamentoCxHotel.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdbtblvwMovCaixa.DataController.Filter.AutoDataSetFilter := True;
  try
    UClassFechamentoCxFin.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FINFCX_ID.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFechamentoCxFin.fdqryTB_FECHAMENTO_CX_FIN), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManFechamentoCxHotel.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CAIXA DESTINO', dbedtFCX_CAIXA_DESTINO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtFCX_CAIXA_DESTINO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
