unit UManRecepcaoPedido;

interface

uses
  Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,
  cxEdit, Data.DB,
  cxGridLevel, cxGridDBTableView,
  cxGrid, cxContainer, cxTextEdit,
  cxDBLookupComboBox, cxDBEdit, Vcl.Mask,
  JvDBControls,
  JvDBCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxImageComboBox, Vcl.ImgList, dxGDIPlusClasses, cxCurrencyEdit, cxMemo,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, JvExStdCtrls,
  JvCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, cxGridBandedTableView;

type
  TFrmManRecepcaoPedido = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl4: TLabel;
    dbedtRECP_DT_EMISSAO: TJvDBDateEdit;
    dbedtRECP_ID: TcxDBTextEdit;
    dbcbbRECP_VENDEDOR: TcxDBLookupComboBox;
    grpItens: TGroupBox;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    lbl5: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    edtCNPJCPF: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    cxgrdbclmncxgrdbtblvw1REPI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_VALOR_TOTAL: TcxGridDBColumn;
    lbl10: TLabel;
    dbcbbRECP_STATUS: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    cxGrid1: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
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
    lbl13: TLabel;
    lbl14: TLabel;
    dbedtRECP_FORMA_PAGTO: TJvDBComboEdit;
    edtFormaPagto: TcxTextEdit;
    lbl3: TLabel;
    lbl17: TLabel;
    edtRazaoCliente: TcxTextEdit;
    dbedtRECP_CLIENTE: TJvDBComboEdit;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    tsOutrasInformacoes: TTabSheet;
    pnlOutrasInformacoes: TPanel;
    pnlTop: TPanel;
    pnlRight: TPanel;
    grpAlerta: TGroupBox;
    dbmmoRECP_MENSAGEM_BLOQUEIO: TcxDBMemo;
    btnDesbloquear: TBitBtn;
    grpObservacao: TGroupBox;
    dbmmoRECP_OBSERVACAO: TcxDBMemo;
    pnlLeft: TPanel;
    grp1: TGroupBox;
    lbl15: TLabel;
    lbl16: TLabel;
    lbl25: TLabel;
    dbedtRECP_USUARIO_IMPRESSAO: TcxDBTextEdit;
    edtNomeUsuario: TcxTextEdit;
    dbedtRECP_DT_IMPRESSAO: TcxDBTextEdit;
    grpDadosFinanceiros: TGroupBox;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl22: TLabel;
    dbedtRECP_LIMITE_DISPONIVEL: TcxDBCurrencyEdit;
    dbedtRECP_LIMITE_USADO: TcxDBCurrencyEdit;
    dbedtRECP_LIMITE_TOTAL: TcxDBCurrencyEdit;
    grp3: TGroupBox;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    dbedtRECP_USUARIO_DESBLOQUEIO: TcxDBTextEdit;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtRECP_DT_DESBLOQUEIO: TcxDBTextEdit;
    grpTotalizadores: TGroupBox;
    lbl8: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl9: TLabel;
    dbedtRECP_TOTAL_VENDA: TcxDBCurrencyEdit;
    dbedtRECP_DESCONTO: TcxDBCurrencyEdit;
    dbedtRECP_ACRESCIMO: TcxDBCurrencyEdit;
    dbedtRECP_SUB_TOTAL: TcxDBCurrencyEdit;
    cxgrdbclmncxgrdbtblvw1REPI_STATUS: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1REPI_QTDE_VENDIDA: TcxGridDBColumn;
    ilPedido: TImageList;
    cxstylCor4: TcxStyle;
    cxstylCor5: TcxStyle;
    lbl18: TLabel;
    dbedtFC_TOTAL_ATENDIDO: TcxDBCurrencyEdit;
    edtNatOperacao: TcxTextEdit;
    dbedtRECP_NATUREZA_OPERACAO: TJvDBComboEdit;
    Label5: TLabel;
    Label6: TLabel;
    lbl19: TLabel;
    dbedtRECP_DT_ENTREGA: TJvDBDateEdit;
    cxgrdbtblvw1REPI_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvw1REPI_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdGrade: TcxGrid;
    cxgrdbtblvwGradeItem: TcxGridDBTableView;
    cxGridBandedTableView2: TcxGridBandedTableView;
    cxGridLevel4: TcxGridLevel;
    cxgrdbtblvwGradeItemRPIG_RECEPCAO_PEDIDO_VENDA_ITEM: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_GRADE: TcxGridDBColumn;
    cxgrdbtblvwGradeItemGRA_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_OBSERVACAO: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_PRECO_VENDA: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_SUB_TOTAL: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_VALOR_ACRESCIMO: TcxGridDBColumn;
    cxgrdbtblvwGradeItemRPIG_VALOR_TOTAL: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);

    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnDesbloquearClick(Sender: TObject);
    procedure cxgrdbtblvw1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    procedure AbrirFormularioManutencaoItem();
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure CarregarDadosCliente();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosFormaPagto();
    procedure CarregarDadosNatOperacao();
    procedure MostrarGrades(pItem: Integer);
  public
    { Public declarations }
  end;

var
  FrmManRecepcaoPedido: TFrmManRecepcaoPedido;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMRecepcaoPedido, UClassRecepcaoPedido, UClassGlobal, UClassCliente,
  UClassVendedor, UClassAuditoria, UClassFormaPagto,
  UManRecepcaoPedidoItem, UClassUsuario, UClassNaturezaOperacao;

procedure TFrmManRecepcaoPedido.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
begin
  if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_VENDEDOR.AsInteger;
    vAberturaItem.pInteger02 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDORECP_ID.AsInteger;
    vAberturaItem.pInteger03 := DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_SEQUENCIA.AsInteger;
    FrmManRecepcaoPedidoItem := TFrmManRecepcaoPedidoItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManRecepcaoPedidoItem.ShowModal;
  finally
    FrmManRecepcaoPedidoItem.Release;
  end;

  DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Refresh;

  if (vAcaoItem = 'I') then
    DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.Last;

  UClassRecepcaoPedido.CalcularValorPedidoRecepcao(Acao);
  cxgrdItensPedido.SetFocus;
end;

procedure TFrmManRecepcaoPedido.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString <> 'B');
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString <> 'B');
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A')) and (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString <> 'B');

  btnCancelar.Visible := (Acao <> 'A') and (Acao <> 'V');
  if (pSituacao = 'SHOW') then
  begin
    pnlOutrasInformacoes.Enabled := (Acao = 'I') or (Acao = 'A');
    btnDesbloquear.Enabled := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B';
    grpCabecalho.Enabled := False;
    CarregarDadosCliente;
    CarregarDadosFormaPagto;
    CarregarDadosNatOperacao;
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_IMPRESSAO.AsInteger).UsuNome;
    edtNomeUsuarioBloqueio.Text := UClassUsuario.RetornarDadosUsuario(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_DESBLOQUEIO.AsInteger).UsuNome;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B') then
      pgcManutencao.ActivePage := tsOutrasInformacoes
    else
    if (Acao = 'A') then
    begin
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdItensPedido.SetFocus;
    end;
  end
  else
  if (pSituacao = 'BLOQUEIO') then
  begin
    btnDesbloquear.Enabled := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B';
    edtNomeUsuario.Text := UClassUsuario.RetornarDadosUsuario(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_IMPRESSAO.AsInteger).UsuNome;
    edtNomeUsuarioBloqueio.Text := UClassUsuario.RetornarDadosUsuario(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_USUARIO_DESBLOQUEIO.AsInteger).UsuNome;
  end;
end;

procedure TFrmManRecepcaoPedido.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  try
    // Não imprimir pedido bloqueado
    if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_STATUS.AsString <> 'AB')then
      raise Exception.Create('Somente é possível alterar Item com Status ABERTO.');

    AbrirFormularioManutencaoItem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'A') and (MessageDlg('Deseja cancelar Alteração do Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoPedido.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'A') and (not(ValidarCampos(mensagem, 'GRAVAR')))then
      raise Exception.Create(mensagem);
    if ((Acao = 'C')and (MessageDlg('Deseja Cancelar a Pedido?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassRecepcaoPedido.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  try
    // Não imprimir pedido bloqueado
    if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_STATUS.AsString <> 'AB')then
      raise Exception.Create('Somente é possível excluir Item com Status ABERTO.');

    AbrirFormularioManutencaoItem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtInformation, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.btnDesbloquearClick(Sender: TObject);
begin
  inherited;
  try
    DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO.Edit;
    UClassRecepcaoPedido.BloquearDesbloquearPedido('D');
    AjustarControlesTela('BLOQUEIO');
    MessageDlg('Pedido Desbloqueado com Sucesso!', mtInformation, [mbYes], 0);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManRecepcaoPedido.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  try
    AbrirFormularioManutencaoItem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  if (dbedtRECP_CLIENTE.Text = EmptyStr) then
    Exit;
  vCliente := UClassCliente.RetornarDadosCliente(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE.AsInteger);
  try
    edtRazaoCliente.Text        := vCliente.CliRSocialNome;
    edtCNPJCPF.Text             := TGlobal.GetInstance.FormatarCampo((TGlobal.GetInstance.iif((vCliente.CliTipoPessoa = 'F'), 'CPF', 'CNPJ')), vCliente.CliCnpjCpf);;
    edtCidade.Text              := vCliente.CliCidade.CidNome;
    edtUF.Text                  := vCliente.CliCidade.CidUF;
    if (Acao = 'A') then
    begin
      if (vCliente.CliId = 0) then
      begin
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE.Clear;
        dbedtRECP_CLIENTE.SetFocus;
        raise Exception.Create('Cliente informado não Existe');
      end;
      if (vCliente.CliStatus = 'I') then
      begin
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_CLIENTE.Clear;
        edtCNPJCPF.Clear;
        edtCidade.Clear;
        edtUF.Clear;
        dbedtRECP_CLIENTE.SetFocus;
        raise Exception.Create('Cliente INATIVO não pode ser informado no Pedido.');
      end;
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_TOTAL.AsCurrency      := vCliente.CliLimiteCredito;
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_DISPONIVEL.AsCurrency := vCliente.CliLimiteDisponivel;
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_LIMITE_USADO.AsCurrency      := vCliente.CliLimiteCredito - vCliente.CliLimiteDisponivel;

      // Verificar Mensagem de Bloqueio
      UClassRecepcaoPedido.VerificarBloqueio;
      if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_STATUS.AsString = 'B') then
        MessageDlg('Pedido Bloqueado, verifique a Mensagem de Bloqueio em Outras Informações!', mtConfirmation, [mbYes], 0);
      AjustarControlesTela('BLOQUEIO');
    end;
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManRecepcaoPedido.CarregarDadosFormaPagto;
var
  vFormaPagto: TFormaPagto;
begin
  edtFormaPagto.Clear;
  if (dbedtRECP_FORMA_PAGTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO.AsInteger);
  edtFormaPagto.Text := vFormaPagto.FpgDescricao;
  if (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO.Clear;
      dbedtRECP_FORMA_PAGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_FORMA_PAGTO.Clear;
      edtFormaPagto.Clear;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada no Pedido.');
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.CarregarDadosNatOperacao;
var
  vNatOperacao: TNaturezaOperacao;
begin
  edtNatOperacao.Clear;
  if (dbedtRECP_NATUREZA_OPERACAO.Text = EmptyStr) then
    Exit;
  vNatOperacao := UClassNaturezaOperacao.RetornarDadosNatOp(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO.AsInteger);
  edtNatOperacao.Text := vNatOperacao.NopDescricao;
  if (Acao = 'A') then
  begin
    if (vNatOperacao.NopId = 0) then
    begin
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO.Clear;
      dbedtRECP_NATUREZA_OPERACAO.SetFocus;
      raise Exception.Create('Natureza de Operação informada não Existe');
    end;
    if (vNatOperacao.NopStatus = 'I') then
    begin
      DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_NATUREZA_OPERACAO.Clear;
      edtNatOperacao.Clear;
      raise Exception.Create('Natureza de Operação INATIVA não pode ser informada no Pedido.');
    end;
  end;
end;


procedure TFrmManRecepcaoPedido.CarregarDadosVendedor;
var
  vVendedor: TVendedor;
begin
  if (dbcbbRECP_VENDEDOR.Text = EmptyStr) then
    Exit;
  vVendedor := UClassVendedor.RetornarDadosVendedor(DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsInteger);
  try
    if (Acao = 'A') then
    begin
      if (vVendedor.VdrId = 0) then
      begin
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.Clear;
        dbcbbRECP_VENDEDOR.SetFocus;
        raise Exception.Create('Vendedor informado não Existe');
      end;
      if (vVendedor.VdrStatus = 'I') then
      begin
        DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.Clear;
        dbcbbRECP_VENDEDOR.SetFocus;
        raise Exception.Create('Vendedor INATIVO não pode ser informado na Pedido.');
      end;
    end;
  finally
    FreeAndNil(vVendedor);
  end;
end;

procedure TFrmManRecepcaoPedido.cxgrdbtblvw1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  MostrarGrades(DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEMREPI_PRODUTO.AsInteger);
end;

procedure TFrmManRecepcaoPedido.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled)then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) then
      btnExcluirItem.Click
  end
  else
  if (pgcManutencao.ActivePage = tsOutrasInformacoes) then
  begin
    if (Key = VK_F9) and (btnDesbloquear.Enabled) and (Acao = 'A')then
      btnDesbloquear.Click;
  end
end;

procedure TFrmManRecepcaoPedido.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassRecepcaoPedido.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManRecepcaoPedido.MostrarGrades(pItem: Integer);
var
  vAberturaGrade: TParametro;
begin
  if (cxgrdGrade.Visible) then
  begin
    vAberturaGrade.pInteger01 := DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsInteger;
    vAberturaGrade.pInteger02 := pItem;
    UClassRecepcaoPedido.AbrirQueryListaGradesItem(vAberturaGrade);
  end;
end;

procedure TFrmManRecepcaoPedido.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_RECEPCAO_PEDIDO', DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_VENDEDOR.AsString + DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_ID.AsString, DMRecepcaoPedido.fdtrnsRecepcaoPedido);
  end;
end;

function TFrmManRecepcaoPedido.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if (DMRecepcaoPedido.fdqryLISTA_RECEPCAO_PEDIDO_ITEM.RecordCount = 0) then
  begin
    mensagem := 'Não lançado nenhum Item no Pedido - VERIFIQUE';
    Result := False;
    Exit;
  end;
  if (DMRecepcaoPedido.fdqryTB_RECEPCAO_PEDIDORECP_TOTAL_VENDA.AsCurrency < 0) then
  begin
    mensagem := 'Pedido não pode ter valor menor que zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
