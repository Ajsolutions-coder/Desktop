unit UManMovimentoProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, JvBaseEdits, JvDBControls,
  cxCurrencyEdit, cxDBEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, UClassGlobal,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFrmManMovimentoProduto = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl10: TLabel;
    dbedtMVP_DT_EMISSAO: TJvDBDateEdit;
    dbedtMVP_ID: TcxDBTextEdit;
    grpProdutos: TGroupBox;
    pnlTituloItens: TPanel;
    dbedtMVPI_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtMVP_VALOR_DIFERENCA: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    dbedtMVP_VALOR_ENTRADA: TJvDBCalcEdit;
    dbedtMVP_VALOR_SAIDA: TJvDBCalcEdit;
    cxgrdbtblvwItensMVPI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwItensMVPI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvwItensMVPI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensMVPI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbtblvwItensMVPI_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwItensMVPI_UNIDADE: TcxGridDBColumn;
    cxgrdbtblvwItensMVPI_TIPO_MOV: TcxGridDBColumn;
    cxgrdbtblvwItensPRD_DESCRICAO: TcxGridDBColumn;
    Label1: TLabel;
    dbcbbMVP_DESTINATARIO: TJvDBComboBox;
    lbl2: TLabel;
    lbl3: TLabel;
    dbedtMVP_DEST_ID: TJvDBComboEdit;
    Label2: TLabel;
    Label3: TLabel;
    dbedtMVP_TIPO: TJvDBComboEdit;
    edtDescTipoMov: TcxTextEdit;
    btnIncluirTipo: TSpeedButton;
    btnAlterarTipo: TSpeedButton;
    dbedtMVP_DEST_NOME: TcxDBTextEdit;
    cxgrdbtblvwItensMVPI_DT_EMISSAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbedtMVP_TIPOButtonClick(Sender: TObject);
    procedure btnIncluirTipoClick(Sender: TObject);
    procedure btnAlterarTipoClick(Sender: TObject);
    procedure dbedtMVP_TIPOExit(Sender: TObject);
    procedure dbedtMVP_DEST_IDExit(Sender: TObject);
    procedure dbedtMVP_DEST_IDButtonClick(Sender: TObject);
    procedure dbedtMVP_TIPOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtMVP_DEST_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbcbbMVP_DESTINATARIOExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirFormularioManutencao();
    procedure AjustarControleTela(pSituacao: string);
    procedure CarregarDadosTipo();
    procedure CarregarDadosCliente;
    procedure CarregarDadosForncedor;
    procedure PesquisarCliente;
    procedure PesquisarFornecedor;

  public
    { Public declarations }
  end;

var
  FrmManMovimentoProduto: TFrmManMovimentoProduto;
  ParametroAberturaItem: Tparametro;

implementation

{$R *.dfm}

uses UDMMovProduto, UClassMovimentoProduto, UManMovimentoProdutoItem,
  UntPesquisar, UClassMovProdutoTipo, UDMMovProdutoTipo, UManMovProdutoTipo,
  UClassCliente, UClassFornecedor, UDMCliente, UDMFornecedor;

procedure TFrmManMovimentoProduto.AbrirFormularioManutencao;
begin
  if (DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAberturaItem.pInteger01 := DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsInteger;
    ParametroAberturaItem.pInteger02 := DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEMMVPI_SEQUENCIA.AsInteger;
    FrmManMovimentoProdutoItem := TFrmManMovimentoProdutoItem.Create(Self, vAcaoManutencao, ParametroAberturaItem);
    FrmManMovimentoProdutoItem.ShowModal;
  finally
    FrmManMovimentoProdutoItem.Release;
  end;
  DMMovProduto.fdqryLISTA_MOV_PRODUTO_ITEM.Refresh;
  UClassMovimentoProduto.CalcularValorMovProduto(Acao);
  cxgrdItens.SetFocus;
end;

procedure TFrmManMovimentoProduto.AjustarControleTela(pSituacao: string);
begin                         
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    grpCabecalho.Enabled   := (Acao = 'I') or (Acao = 'A');
    btnIncluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnAlterarItem.Enabled := (Acao = 'I') or (Acao = 'A');
    btnExcluirItem.Enabled := (Acao = 'I') or (Acao = 'A');
    CarregarDadosTipo;                
    AjustarControleTela('DEST');    
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtMVP_DT_EMISSAO.SetFocus;
  end
  else
  if (pSituacao = 'DEST') then
  begin
    dbcbbMVP_DESTINATARIO.Enabled := not(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.AsInteger > 0);
  end;
end;

procedure TFrmManMovimentoProduto.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'A';
  AbrirFormularioManutencao;
end;

procedure TFrmManMovimentoProduto.btnAlterarTipoClick(Sender: TObject);
var
  vAberturaGrupo: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMMovProduto.fdqryTB_MOV_PRODUTOMVP_TIPO.AsInteger > 0))then
    Exit;
  vAberturaGrupo.pInteger01 := DMMovProduto.fdqryTB_MOV_PRODUTOMVP_TIPO.AsInteger;
  try
    FrmManMovProdutoTipo := TFrmManMovProdutoTipo.Create(Self, 'A', vAberturaGrupo);
    FrmManMovProdutoTipo.ShowModal;
  finally
    FrmManMovProdutoTipo.Release;
    dbedtMVP_TIPO.SetFocus;
  end;
end;

procedure TFrmManMovimentoProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassMovimentoProduto.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar o Pedido de Venda?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassMovimentoProduto.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'E';
  AbrirFormularioManutencao;
end;

procedure TFrmManMovimentoProduto.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'I';
  AbrirFormularioManutencao;
end;

procedure TFrmManMovimentoProduto.btnIncluirTipoClick(Sender: TObject);
var
  vAberturaTransportador: TParametro;
begin
  inherited;
  vAberturaTransportador.pInteger01 := 0;
  try
    FrmManMovProdutoTipo := TFrmManMovProdutoTipo.Create(Self, 'I', vAberturaTransportador);
    FrmManMovProdutoTipo.ShowModal;
  finally
    FrmManMovProdutoTipo.Release;
    dbedtMVP_TIPO.SetFocus;
  end;
end;

procedure TFrmManMovimentoProduto.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoManutencao := 'V';
  AbrirFormularioManutencao;
end;

procedure TFrmManMovimentoProduto.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  vCliente := UClassCliente.RetornarDadosCliente(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.AsInteger);
  try
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.Clear;
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.Clear;
        dbedtMVP_DEST_ID.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.Clear;
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.Clear;
        dbedtMVP_DEST_ID.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado.');
      end;
      DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.AsString := vCliente.CliRSocialNome;
    end;
    AjustarControleTela('DEST');
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManMovimentoProduto.CarregarDadosForncedor;
var
  vFornecedor: TFornecedor;
begin
  vFornecedor := UClassFornecedor.RetornarDadosFornecedor(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.AsInteger);
  try                    
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vFornecedor.ForId = 0) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.Clear;
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.Clear;
        dbedtMVP_DEST_ID.SetFocus;
        raise Exception.Create('Fornecedor informado não Existe');
      end;
      if (vFornecedor.ForStatus = 'I') then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.Clear;
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.Clear;
        dbedtMVP_DEST_ID.SetFocus;
        raise Exception.Create('Fornecedor INATIVO não pode ser informado.');
      end;
      DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.AsString := vFornecedor.ForRSocialNome;
    end;
    AjustarControleTela('DEST');
  finally
    FreeAndNil(vFornecedor);
  end;
end;

procedure TFrmManMovimentoProduto.CarregarDadosTipo;
var
  vTipo : TMovProdutoTipo;
begin
  if not(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_TIPO.AsInteger > 0) then
    Exit;
  vTipo := UClassMovProdutoTipo.RetornarDadosMovProdutoTipo(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_TIPO.AsInteger);
  edtDescTipoMov.Text := vTipo.MvptDescricao;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vTipo.MvptId = 0) then
    begin
      DMMovProduto.fdqryTB_MOV_PRODUTOMVP_TIPO.Clear;
      edtDescTipoMov.Clear;
      dbedtMVP_TIPO.SetFocus;
      raise Exception.Create('Tipo de Moimento informado não existe.');
    end;
  end;
end;

procedure TFrmManMovimentoProduto.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled)then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click;
  end;                            
end;

procedure TFrmManMovimentoProduto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassMovimentoProduto.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMMovProduto.fdqryTB_MOV_PRODUTOMVP_ID.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManMovimentoProduto.PesquisarCliente;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
        CarregarDadosCliente;
      end;
    finally
      FrmPesquisar.Release;
      UClassCliente.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.PesquisarFornecedor;
begin
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassFornecedor.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Fornecedor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.AsInteger := DMFornecedor.fdqryPESQUISA_FORNECEDORFOR_ID.AsInteger;
        CarregarDadosForncedor;
      end;
    finally
      FrmPesquisar.Release;
      UClassFornecedor.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMMovProduto.fdqryTB_MOV_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.dbcbbMVP_DESTINATARIOExit(Sender: TObject);
begin
  inherited;
  dbedtMVP_DEST_IDExit(Sender);
end;

procedure TFrmManMovimentoProduto.dbedtMVP_DEST_IDButtonClick(Sender: TObject);
begin
  inherited;
  try
    if (DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DESTINATARIO.AsString = 'C') then
      PesquisarCliente
    else
    if (DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DESTINATARIO.AsString = 'F') then
      PesquisarFornecedor;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.dbedtMVP_DEST_IDExit(Sender: TObject);
begin
  inherited;
  try
    if not(DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_ID.AsInteger > 0) then
    begin
      DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DEST_NOME.Clear;
      AjustarControleTela('DEST');
      Exit;
    end;

    if (DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DESTINATARIO.AsString = 'C') then
      CarregarDadosCliente
    else
    if (DMMovProduto.fdqryTB_MOV_PRODUTOMVP_DESTINATARIO.AsString = 'F') then
      CarregarDadosForncedor;
    
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.dbedtMVP_DEST_IDKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtMVP_DEST_ID.text = EmptyStr) then
    dbedtMVP_DEST_IDButtonClick(self);
end;

procedure TFrmManMovimentoProduto.dbedtMVP_TIPOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassMovProdutoTipo.RetornarQueryPesquisa(), 600, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Tipo de Movimento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMMovProduto.fdqryTB_MOV_PRODUTOMVP_TIPO.AsInteger := DMMovProdutoTipo.fdqryPESQUISA_MOV_PRODUTO_TIPOMVPT_ID.AsInteger;
        CarregarDadosTipo;
        dbedtMVP_TIPO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassMovProdutoTipo.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.dbedtMVP_TIPOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosTipo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManMovimentoProduto.dbedtMVP_TIPOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtMVP_TIPO.text = EmptyStr) then
    dbedtMVP_TIPOButtonClick(self);
end;

function TFrmManMovimentoProduto.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
