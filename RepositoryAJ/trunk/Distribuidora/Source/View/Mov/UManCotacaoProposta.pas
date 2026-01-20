unit UManCotacaoProposta;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinsDefaultPainters,
  Vcl.Menus, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxGridLevel, dxLayoutContainer, cxGridViewLayoutContainer, cxGridLayoutView,
  cxGridDBLayoutView, cxGridCustomLayoutView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  Vcl.StdCtrls, cxButtons, dxLayoutControl, Vcl.ComCtrls, Vcl.ExtCtrls,
  JvToolEdit, JvDBControls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Buttons, Vcl.Mask, JvExMask,
  JvBaseEdits, cxDBEdit, cxMemo, JvExStdCtrls, JvCombobox, JvDBCombobox,
  dxSkinBasic, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxScrollbarAnnotations;

type
  TFrmManCotacaoProposta = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl3: TLabel;
    lbl8: TLabel;
    grpObservacao: TGroupBox;
    dbmmoCOTP_OBSERVACAO: TcxDBMemo;
    Label3: TLabel;
    Label5: TLabel;
    grpProposta: TGroupBox;
    Label9: TLabel;
    Label14: TLabel;
    Label16: TLabel;
    Label18: TLabel;
    dbedtCOTP_ID: TcxDBTextEdit;
    dbedtCOTP_VALOR_TOTAL: TcxDBTextEdit;
    dbedtCOTP_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtCOTP_QUANTIDADE: TJvDBCalcEdit;
    Label1: TLabel;
    Label2: TLabel;
    lbl17: TLabel;
    btnAlterarCliente: TSpeedButton;
    btnIncluirCliente: TSpeedButton;
    Label4: TLabel;
    dbedtCOTP_FORNECEDOR: TJvDBComboEdit;
    Label6: TLabel;
    dbedtCOTP_UN: TcxDBTextEdit;
    lbl10: TLabel;
    dbcbbCOTP_FATOR_CONVERSAO: TJvDBComboBox;
    Label7: TLabel;
    dbedtCOTP_QTDE_CONVERSAO: TJvDBCalcEdit;
    Label8: TLabel;
    dbedtCOTP_VALOR_UNIT_CONVERTIDO: TJvDBCalcEdit;
    dbedtCOTP_QTDE_CONVERTIDO: TJvDBCalcEdit;
    Label10: TLabel;
    Label11: TLabel;
    dbedtCOTP_DIAS_ENTREGAR: TJvDBCalcEdit;
    dbedtCOTP_PRAZO_PAGTO: TJvDBCalcEdit;
    Label12: TLabel;
    edtCodigoProd: TcxTextEdit;
    edtDescricaoProd: TcxTextEdit;
    edtUnidProd: TcxTextEdit;
    edtQtdeItem: TJvCalcEdit;
    edtValorItem: TJvCalcEdit;
    edtDtLimite: TJvDateEdit;
    edtNomeFornecedor: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbedtCOTP_FORNECEDORButtonClick(Sender: TObject);
    procedure dbedtCOTP_FORNECEDORExit(Sender: TObject);
    procedure dbedtCOTP_QUANTIDADEExit(Sender: TObject);
    procedure dbedtCOTP_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbcbbCOTP_FATOR_CONVERSAOExit(Sender: TObject);
    procedure dbedtCOTP_QTDE_CONVERSAOExit(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure btnAlterarClienteClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosConvUN();
    procedure AjustarcontrolesTela(pSituacao: string);
    procedure CarregarDadosFornecedor();
    procedure CarregarDadosItem();
  public
    { Public declarations }
  end;

var
  FrmManCotacaoProposta: TFrmManCotacaoProposta;

implementation

{$R *.dfm}

uses UDMCotacao, UClassCotacaoProposta, UClassGlobal, UClassFornecedor,
  UDMFornecedor, UntPesquisar, UClassCotacaoItem, UManFornecedor;

procedure TFrmManCotacaoProposta.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosItem;

    if (Acao <> 'E') then
    begin
      if (dbedtCOTP_FORNECEDOR.Enabled) then
        dbedtCOTP_FORNECEDOR.SetFocus
      else
      if (Acao = 'A') then
      begin
        dbedtCOTP_VALOR_UNITARIO.SetFocus;
      end;
    end;
  end
end;

procedure TFrmManCotacaoProposta.btnAlterarClienteClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMCotacao.fdqryTB_COTACAO_ITEMCOTI_FORNECEDOR.AsInteger > 0))then
    Exit;
  vAberturaFornecedor.pInteger01 := DMCotacao.fdqryTB_COTACAO_ITEMCOTI_FORNECEDOR.AsInteger;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'A', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbedtCOTP_FORNECEDOR.SetFocus;
  end;
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;

procedure TFrmManCotacaoProposta.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Proposta da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    TCotacaoProposta.FinalizarCadastro('CAN', Acao);
    ModalResult := mrCancel;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_PROPOSTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoProposta.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item da Cotação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    TCotacaoProposta.FinalizarCadastro('CON', Acao);
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoProposta.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaFornecedor: TParametro;
begin
  inherited;
  vAberturaFornecedor.pInteger01 := 0;
  try
    FrmManFornecedor := TFrmManFornecedor.Create(Self, 'I', vAberturaFornecedor);
    FrmManFornecedor.ShowModal;
  finally
    FrmManFornecedor.Release;
    dbedtCOTP_FORNECEDOR.SetFocus;
  end;
  // Comita Transação Fornecedor para gravar no banco
  // e não dar erro de chave estrangeira ao gravar Pagamento
  if (DMFornecedor.fdtrnsFornecedor.Active) then
    DMFornecedor.fdtrnsFornecedor.CommitRetaining;
  // Refresh Pesquisa Fornecedor para Fornecedor Incluído ficar Acessivel no Pagamento
  DMFornecedor.fdqryPESQUISA_FORNECEDOR.Refresh;
end;


procedure TFrmManCotacaoProposta.CarregarDadosConvUN;
begin

end;

procedure TFrmManCotacaoProposta.CarregarDadosFornecedor;
var
  vFornecedor: TFornecedor;
begin
  if not(DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.AsInteger > 0) then
    Exit;
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.Clear;
        dbedtCOTP_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.Clear;
        dbedtCOTP_FORNECEDOR.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado.');
      end;
      edtNomeFornecedor.Text := vFornecedor.ForRSocialNome;
    end;
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManCotacaoProposta.CarregarDadosItem;
var
  vCotacaoItem: TCotacaoItem;
begin
  vCotacaoItem := TCotacaoItem.RetornarDadosCotacaoItem(DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_COTACAO.Asinteger,
                                                        DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_ITEM.Asinteger);
  try
    edtCodigoProd.Text := vCotacaoItem.CotiCodigo;
    edtDescricaoProd.Text := vCotacaoItem.CotiDescricao;
    edtUnidProd.Text := vCotacaoItem.CotiUn;
    edtQtdeItem.Value := vCotacaoItem.CotiQuantidade;
    edtValorItem.Value := vCotacaoItem.CotiValorUnitarioAtual;
    edtDtLimite.Date := vCotacaoItem.CotiDtLimite;
  finally
    FreeAndNil(vCotacaoItem);
  end;
end;

procedure TFrmManCotacaoProposta.dbcbbCOTP_FATOR_CONVERSAOExit(Sender: TObject);
begin
  inherited;
  TCotacaoProposta.CalcularValor(Acao);
end;

procedure TFrmManCotacaoProposta.dbedtCOTP_FORNECEDORButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, DMFornecedor.fdqryPESQUISA_FORNECEDOR, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedores';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.AsInteger := DMFOrnecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
        CarregarDadosFornecedor;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_PROPOSTA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCotacaoProposta.dbedtCOTP_FORNECEDORExit(Sender: TObject);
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

procedure TFrmManCotacaoProposta.dbedtCOTP_QTDE_CONVERSAOExit(Sender: TObject);
begin
  inherited;
  TCotacaoProposta.CalcularValor(Acao);
end;

procedure TFrmManCotacaoProposta.dbedtCOTP_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  TCotacaoProposta.CalcularValor(Acao);
end;

procedure TFrmManCotacaoProposta.dbedtCOTP_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  TCotacaoProposta.CalcularValor(Acao);
end;

procedure TFrmManCotacaoProposta.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  TCotacaoProposta.FecharQueryLookups();
end;

procedure TFrmManCotacaoProposta.FormShow(Sender: TObject);
begin
  inherited;
  try
    TCotacaoProposta.AbrirQueryLookups(Acao);
    TCotacaoProposta.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_ID.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCotacao.fdqryTB_COTACAO_PROPOSTA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManCotacaoProposta.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'FORNECEDOR', DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOTP_FORNECEDOR.SetFocus;
    Result := False;
    Exit;
  end;

  if ((Acao = 'I') or (Acao = 'A')) and (TCotacaoProposta.VerificaExistenciaFornecedor(DMCotacao.fdqryTB_COTACAOCOT_ID.AsInteger,
                                                                                       DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_FORNECEDOR.AsInteger,
                                                                                       DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_ITEM.AsInteger,
                                                                                       DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_ID.AsInteger) > 0)
  then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    mensagem :=  'Já existe proposta desse fornecedor.';
    Result := False;
    Exit;
  end;

  if (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOTP_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMCotacao.fdqryTB_COTACAO_PROPOSTACOTP_VALOR_UNITARIO.AsFloat <= 0) then
  begin
    mensagem := 'PREÇO PROPOSTA não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOTP_VALOR_UNITARIO.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
