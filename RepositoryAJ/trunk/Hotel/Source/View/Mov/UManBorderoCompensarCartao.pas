unit UManBorderoCompensarCartao;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit,
  Data.DB,
  cxGridDBTableView,
  JvDBControls, cxGridLevel, cxGrid, cxDBEdit,
  JvDBCombobox, cxTextEdit, Vcl.Mask,
  Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxImageComboBox, Vcl.ImgList, cxGridCustomTableView,
  cxGridTableView, cxGridCustomView, cxCurrencyEdit, JvBaseEdits, JvExStdCtrls,
  JvCombobox, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinscxPCPainter;

type
  TFrmManBorderoCompCartao = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label7: TLabel;
    Label19: TLabel;
    Label21: TLabel;
    dbedtBDC_ID: TcxDBTextEdit;
    dbedtBDC_DT_EMISSAO: TJvDBDateEdit;
    dbedtBDC_BANCO: TcxDBTextEdit;
    edtNomeBanco: TcxTextEdit;
    dbedtBDC_BANCO_AGENCIA: TcxDBTextEdit;
    dbedtBDC_CONTA: TJvDBComboEdit;
    dbcbbBDC_STATUS: TJvDBComboBox;
    pnlTotais: TPanel;
    Label9: TLabel;
    Label10: TLabel;
    btnExcluirRec: TBitBtn;
    btnSelRec: TBitBtn;
    dbedtFC_QTDE_RECEBIMENTO: TcxDBCurrencyEdit;
    dbedtFC_VALOR_RECEBIMENTO: TcxDBCurrencyEdit;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    Label8: TLabel;
    dbedtBDC_TAXA_CARTAO: TJvDBCalcEdit;
    Label3: TLabel;
    dbedtBDC_DT_COMPENSADO: TJvDBDateEdit;
    btnReclcular: TBitBtn;
    cxgrdRecebimentosDBTableView1BDCR_SEQUENCIAL: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BDCR_RECEBIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BDCR_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_VALOR_DESC_CARTAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_CLIENTE: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1BDCR_VALOR_COMPENSADO: TcxGridDBColumn;
    ilRecebimento: TImageList;
    Label4: TLabel;
    dbedtFC_VALOR_COMPENSADO: TcxDBCurrencyEdit;
    Label17: TLabel;
    dbtxtBDC_DT_LANCAMENTO: TDBText;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnSelRecClick(Sender: TObject);
    procedure btnExcluirRecClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtBDC_CONTAButtonClick(Sender: TObject);
    procedure dbedtBDC_CONTAChange(Sender: TObject);
    procedure dbedtBDC_CONTAExit(Sender: TObject);
    procedure dbedtBDC_CONTAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnReclcularClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosContaBancaria();
  public
    { Public declarations }
  end;

var
  FrmManBorderoCompCartao: TFrmManBorderoCompCartao;

implementation

{$R *.dfm}

uses UDMBorderoCompCartao, UClassBorderoCompensarCartao, UClassGlobal,
  UManBorderoCompensarCartaoSelecionarRec, UClassContaBancaria, UntPesquisar;

{ TFrmManBorderoCompCartao }

procedure TFrmManBorderoCompCartao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    pnlCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
    btnSelRec.Visible := ((Acao = 'I') or (Acao = 'A'));
    btnExcluirRec.Visible := ((Acao = 'I') or (Acao = 'A'));

    if ((Acao = 'I') or (Acao = 'A')) and (dbedtBDC_CONTA.Enabled) then
      dbedtBDC_CONTA.SetFocus;
  end;
end;

procedure TFrmManBorderoCompCartao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Borderô de Compensação de Cartão?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoCompensarCartao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCompCartao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja cancelar o Borderô de Compensação de Recebimentos no Cartão ?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Borderô de Compensação de Recebimentos no Cartão?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassBorderoCompensarCartao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCompCartao.btnExcluirRecClick(Sender: TObject);
begin
  inherited;
  if (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.RecordCount > 0) then
    DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.Delete;
  UClassBorderoCompensarCartao.CalcularValorBordero(Acao);
  if (DMBorderoCompCartao.fdtrnsBorderoCompCartao.Active) then
    DMBorderoCompCartao.fdtrnsBorderoCompCartao.CommitRetaining;
end;

procedure TFrmManBorderoCompCartao.btnReclcularClick(Sender: TObject);
begin
  inherited;
  try
    if (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.RecordCount = 0) then
    begin
      btnSelRec.SetFocus;
      raise Exception.Create('Não foi selecionado nenhum recebimento para Racalcular Desconto do Cartão');
    end;

    if (DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_TAXA_CARTAO.AsCurrency <= 0) then
    begin
      dbedtBDC_TAXA_CARTAO.SetFocus;
      raise Exception.Create('Não foi a TAXA CARTÃO para Racalcular Desconto do Cartão');
    end;

    if (MessageDlg('Tem certeza que deseja Recalcular o valor desconto pelo Cartão nos recebimentos abaixo ?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;

    UClassBorderoCompensarCartao.RecalcularValorDescCartao;
    UClassBorderoCompensarCartao.AbrirQueryItens(ParametroAbertura);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCompCartao.btnSelRecClick(Sender: TObject);
var
  pAberturaSelRecebimentos: TParametro;
begin
  inherited;
  // Abre Formulário de Seleção de Recebimentos
  pAberturaSelRecebimentos.pInteger01 := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger;
  FrmManBorderoCCSelRec := TFrmManBorderoCCSelRec.Create(Self, '', pAberturaSelRecebimentos);
  try
    FrmManBorderoCCSelRec.ShowModal;
    // Abrir Query dos ítens
    UClassBorderoCompensarCartao.FecharQueryItens;
    UClassBorderoCompensarCartao.AbrirQueryItens(ParametroAbertura);
    // Atualizar os valores do bordero
    UClassBorderoCompensarCartao.CalcularValorBordero(Acao);

  finally
    FrmManBorderoCCSelRec.Release;
  end;
  cxgrdRecebimentos.SetFocus;
end;

procedure TFrmManBorderoCompCartao.CarregarDadosContaBancaria;
Var
  vContaBancaria: TContaBancaria;
begin
  edtNomeBanco.Text := EmptyStr;
  if (dbedtBDC_CONTA.Text = EmptyStr) then
    exit;
  vContaBancaria := UClassContaBancaria.RetornarDadosContaBancaria(dbedtBDC_CONTA.Text, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO.AsString , DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA.AsString );
  try
    if (vContaBancaria.CbcNumeroConta <> EmptyStr) then
    begin
      edtNomeBanco.Text := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoNomeBanco;
      if ((Acao = 'I') or (Acao = 'A')) then
      begin
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO.AsString         := vContaBancaria.CbcBancoAgencia.BcaCodigoBanco.BcoCodigoBanco;
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA.AsString := vContaBancaria.CbcBancoAgencia.BcaCodigoAgencia;
      end;
    end
    else
    begin
      MessageDlg('Não existe Conta Bancária Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_CONTA.Clear;
      DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO.Clear;
      DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA.Clear;
      dbedtBDC_CONTA.SetFocus;
    end;
  finally
    FreeAndNil(vContaBancaria);
  end;

end;

procedure TFrmManBorderoCompCartao.dbedtBDC_CONTAButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassContaBancaria.RetornarQueryPesquisa, 620, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Conta Bancária';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_CONTA.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_numero_conta').AsString;
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco_agencia').AsString;
        DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO.AsString := UClassContaBancaria.RetornarQueryPesquisa.FieldByName('cbc_banco').AsString;
        CarregarDadosContaBancaria;
      end
      else
        dbedtBDC_CONTA.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassContaBancaria.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCompCartao.dbedtBDC_CONTAChange(Sender: TObject);
begin
  inherited;
  if (DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO.State in [dsEdit, dsInsert]) then
  begin
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO.Clear;
    DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_BANCO_AGENCIA.Clear;
    edtNomeBanco.Clear;
  end;
end;

procedure TFrmManBorderoCompCartao.dbedtBDC_CONTAExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosContaBancaria;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCompCartao.dbedtBDC_CONTAKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((Key = VK_RETURN) and (dbedtBDC_CONTA.Text = EmptyStr)) then
    dbedtBDC_CONTAButtonClick(self);
end;

procedure TFrmManBorderoCompCartao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F8) then
      btnSelRec.Click;
    if (Key = VK_F9) then
      btnExcluirRec.Click;
    if (Key = VK_F2) then
      btnReclcular.Click;
  end
end;

procedure TFrmManBorderoCompCartao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCompensarCartao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManBorderoCompCartao.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMBorderoCompCartao.fdqryLISTA_BD_COMP_CARTAO_REC.RecordCount = 0) then
  begin
    mensagem := 'Não foi selecionado nenhum Recebimento a ser baixado - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    btnSelRec.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Conta Bancária', dbedtBDC_CONTA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtBDC_CONTA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
