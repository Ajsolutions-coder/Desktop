unit UManProdPrecoLicitacao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, JvDBControls, JvExStdCtrls, JvCombobox,
  JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit, JvBaseEdits,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray;

type
  TFrmManProdPrecoLicitacao = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label1: TLabel;
    Label17: TLabel;
    Label6: TLabel;
    dbedtPRPL_ID: TcxDBTextEdit;
    dbedtPRPL_DATA_INICIO: TJvDBDateEdit;
    dbedtPRPL_DATA_TERMINO: TJvDBDateEdit;
    Label23: TLabel;
    edtPRPL_PRODUTO: TJvDBComboEdit;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    Label24: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    dbedtPRPL_PRECO_VENDA: TJvDBCalcEdit;
    Label2: TLabel;
    lbl40: TLabel;
    lbl3: TLabel;
    btnAlterarTipoServ: TSpeedButton;
    btnIncluirtipoServ: TSpeedButton;
    dbedtPRPL_TIPO_SERVICO: TJvDBComboEdit;
    edtDescricaoTipoServ: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtPRPL_PRODUTOExit(Sender: TObject);
    procedure edtPRPL_PRODUTOButtonClick(Sender: TObject);
    procedure edtPRPL_PRODUTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dbedtPRPL_TIPO_SERVICOButtonClick(Sender: TObject);
    procedure dbedtPRPL_TIPO_SERVICOExit(Sender: TObject);
    procedure dbedtPRPL_TIPO_SERVICOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela(pSituacao : String);
    procedure CarregarDadosProduto;
    procedure CarregarDadosTipoServ;
  public
    { Public declarations }
  end;

var
  FrmManProdPrecoLicitacao: TFrmManProdPrecoLicitacao;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCliente, UDMCliente, UntPesquisar, UClassProduto,
  UFrmPesquisarProduto, UDMProduto, UClassTipoServico, UDMTipoServico, UManProduto;

procedure TFrmManProdPrecoLicitacao.AjustarControleTela(pSituacao : String);
begin
  pnlDados.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosProduto;

  if (pSituacao = 'SHOW') then
  begin
    edtPRPL_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManProdPrecoLicitacao.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMCliente.fdqryTB_PRECO_LICITACAOPRPL_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMCliente.fdqryTB_PRECO_LICITACAOPRPL_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (edtPRPL_PRODUTO.Enabled) then
      edtPRPL_PRODUTO.SetFocus
    else
      edtPRPL_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManProdPrecoLicitacao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' nos Preços de Licitação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassCliente.FinalizarCadastroProdPrecoLicitacao('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_PRECO_LICITACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdPrecoLicitacao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Preço de Licitação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCliente.FinalizarCadastroProdPrecoLicitacao('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_PRECO_LICITACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdPrecoLicitacao.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManProdPrecoLicitacao.CarregarDadosProduto;
var
  vObjProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if (edtPRPL_PRODUTO.Text = EmptyStr) then
    Exit;

  vObjProduto := UClassProduto.RetornarDadosProduto(DMCliente.fdqryTB_PRECO_LICITACAOPRPL_PRODUTO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vObjProduto.PrdId = 0) then
      begin
        DMCliente.fdqryTB_PRECO_LICITACAOPRPL_PRODUTO.Clear;
        edtPRPL_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não Existe');
      end;
    end;
    edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure TFrmManProdPrecoLicitacao.CarregarDadosTipoServ;
var
  vTipoServico: TTipoServico;
begin
  edtDescricaoTipoServ.Clear;
  if (dbedtPRPL_TIPO_SERVICO.Text = EmptyStr) then
    Exit;
  vTipoServico := UClassTipoServico.RetornaDadosTipoServico(DMCliente.fdqryTB_PRECO_LICITACAOPRPL_TIPO_SERVICO.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A')then
    begin
      if (vTipoServico.TpsID = 0) then
      begin
        DMCliente.fdqryTB_PRECO_LICITACAOPRPL_TIPO_SERVICO.Clear;
        dbedtPRPL_TIPO_SERVICO.SetFocus;
        raise Exception.Create('Tipo Serviço informado não cadastrado');
      end;
    end;
    edtDescricaoTipoServ.Text := vTipoServico.TpsDescricao;
  finally
    FreeAndNil(vTipoServico);
  end;
end;

procedure TFrmManProdPrecoLicitacao.dbedtPRPL_TIPO_SERVICOButtonClick(
  Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTipoServico.RetornarQueryPesquisa(), 600, 500);
  FrmPesquisar.Caption := Self.Caption + 'Tipo Serviço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMCliente.fdqryTB_PRECO_LICITACAOPRPL_TIPO_SERVICO.AsInteger := DMTipoServico.fdqryPESQUISA_TIPO_SERVICOTPS_ID.AsInteger;
      CarregarDadosTipoServ;
    end;
  finally
    FrmPesquisar.Release;
    UClassTipoServico.FecharQueryPesquisa;
  end;
end;

procedure TFrmManProdPrecoLicitacao.dbedtPRPL_TIPO_SERVICOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipoServ;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdPrecoLicitacao.dbedtPRPL_TIPO_SERVICOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtPRPL_TIPO_SERVICO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtPRPL_TIPO_SERVICOButtonClick(Sender);
end;

procedure TFrmManProdPrecoLicitacao.edtPRPL_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr,
                                              EmptyStr,
                                              EmptyStr,
                                              True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_PRECO_LICITACAOPRPL_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
      end;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdPrecoLicitacao.edtPRPL_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_PRECO_LICITACAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdPrecoLicitacao.edtPRPL_PRODUTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtPRPL_PRODUTO.text = EmptyStr) then
    edtPRPL_PRODUTOButtonClick(self);
end;

procedure TFrmManProdPrecoLicitacao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.IniciarCadastroProdPrecoLicitacao(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCliente.fdqryTB_PRECO_LICITACAOPRPL_CLIENTE.AsInteger;
    ParametroAbertura.pInteger02 := DMCliente.fdqryTB_PRECO_LICITACAOPRPL_PRODUTO.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_PRECO_LICITACAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdPrecoLicitacao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', edtPRPL_PRODUTO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtPRPL_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DE INICIO', dbedtPRPL_DATA_INICIO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRPL_DATA_INICIO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA DO TERMINO', dbedtPRPL_DATA_TERMINO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRPL_DATA_TERMINO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMCliente.fdqryTB_PRECO_LICITACAOPRPL_DATA_INICIO.AsDateTime > DMCliente.fdqryTB_PRECO_LICITACAOPRPL_DATA_TERMINO.AsDateTime) then
  begin
    mensagem := 'A Data de Término não pode ser maior que a Data de Inicio - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRPL_DATA_TERMINO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRECO DE VENDA', dbedtPRPL_PRECO_VENDA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRPL_PRECO_VENDA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;


end.
