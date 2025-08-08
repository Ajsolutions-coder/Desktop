unit UManTransfEstoque;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxButtonEdit, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask,
  JvExMask, JvToolEdit, JvDBControls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxDBEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxCurrencyEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxMemo;

type
  TFrmManTransfEstoque = class(TFrmManPadrao)
    grpProdutos: TGroupBox;
    pnlTituloItens: TPanel;
    dbedtITEM_PROD_ID: TcxDBTextEdit;
    dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlTotais: TPanel;
    lbl4: TLabel;
    dbedtFC_TOTAL_PEDIDO: TcxDBCurrencyEdit;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    btnImportar: TBitBtn;
    cxgrdbtblvw1TREI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbtblvw1TREI_PRODUTO: TcxGridDBColumn;
    cxgrdbtblvw1TREI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbtblvw1TREI_PRODUTO_DETINADO: TcxGridDBColumn;
    cxgrdbtblvw1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbtblvw1PRD_DESCRICAO_DEST: TcxGridDBColumn;
    pnlCabecalho: TPanel;
    grpCabecalho: TGroupBox;
    Label1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    dbedtTRE_DT_EMISSAO: TJvDBDateEdit;
    dbcbbTRE_STATUS: TJvDBComboBox;
    dbedtTRE_ID: TcxDBTextEdit;
    grpEmpresaDestino: TGroupBox;
    lbl1: TLabel;
    dbcbbTRE_EMPRESA_DESTINADA: TcxDBLookupComboBox;
    grpSetorOrigem: TGroupBox;
    grpSetorDestino: TGroupBox;
    dbedtTRE_SETOR_ORIGEM: TJvDBComboEdit;
    edtNomeSetorEnt: TcxTextEdit;
    dbedtTRE_SETOR_DESTINO: TJvDBComboEdit;
    edtNomeSetorSai: TcxTextEdit;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    dbedtTRE_OBSERVACAO: TcxDBMemo;
    cxgrdbclmnPRD_COD_BARRAS: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImportarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbcbbTRE_EMPRESA_DESTINADAExit(Sender: TObject);
    procedure dbedtTRE_SETOR_ORIGEMButtonClick(Sender: TObject);
    procedure dbedtTRE_SETOR_ORIGEMExit(Sender: TObject);
    procedure dbedtTRE_SETOR_DESTINOExit(Sender: TObject);
    procedure dbedtTRE_SETOR_DESTINOButtonClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioItem();
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;

    procedure CarregarDadosSetorEnt();
    procedure CarregarDadosSetorSai();
  public
    { Public declarations }
  end;

var
  FrmManTransfEstoque: TFrmManTransfEstoque;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMTransfEstoque, UClassTransfEstoque, UClassGlobal, UDMEmpresa,
  UManTransfEstoqueImportarProdutos, UManTransfEstoqueItem, UntPesquisar, UClassSetorMov;

procedure TFrmManTransfEstoque.AbrirFormularioItem;
var
  vAberturaItem: TParametro;
begin
  if (DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger;
    vAberturaItem.pInteger02 := DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsInteger;
    vAberturaItem.pInteger03 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger;
    FrmManTransfEstoqueItem  := TFrmManTransfEstoqueItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManTransfEstoqueItem.ShowModal;
  finally
    FrmManTransfEstoqueItem.Release;
  end;
  DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Refresh;

  if (vAcaoItem = 'I') then
    DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Last;

  if (Acao = 'I') then
    AjustarControlesTela('CABECALHO');
end;

procedure TFrmManTransfEstoque.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  grpCabecalho.Enabled := (Acao = 'I');
  grpEmpresaDestino.Enabled := (Acao = 'I');
  grpSetorOrigem.Enabled := (Acao = 'I');
  grpSetorDestino.Enabled := (Acao = 'I');
  pnlObservacao.Enabled := (Acao = 'I');

  if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    CarregarDadosSetorEnt;
    CarregarDadosSetorSai;

    grpSetorOrigem.Visible := True;
    grpSetorDestino.Visible := True;
    grpEmpresaDestino.Visible := False;

    cxgrdbtblvw1TREI_PRODUTO_DETINADO.Visible := False;
    cxgrdbtblvw1PRD_DESCRICAO_DEST.Visible := False;
    cxgrdbtblvw1PRD_DESCRICAO.Width := 600;

    dbedtTRE_DT_EMISSAO.Enabled := (Acao = 'I');
  end
  else
  begin
    grpSetorOrigem.Visible := False;
    grpSetorDestino.Visible := False;
    grpEmpresaDestino.Visible := true;
  end;

  if (pSituacao = 'SHOW') then
  begin
    btnImportar.Enabled := False;

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      if (Acao = 'I') then
        dbedtTRE_SETOR_ORIGEM.SetFocus;
    end
    else
    begin
      btnIncluirItem.Enabled      := False;
      btnAlterarItem.Enabled      := False;
      btnExcluirItem.Enabled      := False;

      if (Acao = 'I') then
        dbcbbTRE_EMPRESA_DESTINADA.SetFocus;
    end;
  end
  else
  if (pSituacao = 'CABECALHO') then
  begin
    dbedtTRE_SETOR_ORIGEM.Enabled := not(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.RecordCount > 0);
    dbedtTRE_SETOR_DESTINO.Enabled := not(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.RecordCount > 0);
    dbcbbTRE_EMPRESA_DESTINADA.Enabled := not(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.RecordCount > 0);

    if (TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
    begin
      btnIncluirItem.Enabled := ((DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger > 0) and (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger > 0));
      btnAlterarItem.Enabled := ((DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger > 0) and (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger > 0));
      btnExcluirItem.Enabled := ((DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger > 0) and (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger > 0));
      btnImportar.enabled := ((DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger > 0) and (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger > 0));
    end
    else
    begin
      btnIncluirItem.Enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
      btnAlterarItem.Enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
      btnExcluirItem.Enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
      btnImportar.enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
      cxgrdItensPedido.SetFocus;
    end;
  end
end;

procedure TFrmManTransfEstoque.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioItem;
end;

procedure TFrmManTransfEstoque.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Transferência de Estoque?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTransfEstoque.FinalizarCadastro('CAN', Acao);
    ModalResult := mrOk;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'I') and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E') and (MessageDlg('Tem certeza que deseja excluir a Transferência de Estoque?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    if ((Acao = 'I') and (MessageDlg('Tem certeza que deseja efetuar a Transferência de Estoque?', mtConfirmation, mbYesNo, 0) <> mrYes)) then
      Exit;
    if (Acao = 'C') and (MessageDlg('Tem certeza que deseja cancelar a Transferência de Estoque?', mtConfirmation, mbYesNo, 0) <> mrYes) then
      Exit;

    UClassTransfEstoque.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioItem;
end;

procedure TFrmManTransfEstoque.btnImportarClick(Sender: TObject);
begin
  inherited;
  try
//    if (not(ValidarCampos(mensagem, 'ITEM')))   then
//      raise Exception.Create(mensagem);
    Application.CreateForm(TFrmManTransfEstoqueImportarProdutos, FrmManTransfEstoqueImportarProdutos);
    try
      FrmManTransfEstoqueImportarProdutos.ShowModal;
    finally
      FreeAndNil(FrmManTransfEstoqueImportarProdutos);
      DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Refresh;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioItem;
end;

procedure TFrmManTransfEstoque.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioItem;
end;

procedure TFrmManTransfEstoque.CarregarDadosSetorEnt;
var
  vSetorMov: TSetorMov;
begin
  if (dbedtTRE_SETOR_ORIGEM.Text = EmptyStr) then
  begin
    edtNomeSetorEnt.Clear;
    Exit;
  end;
  vSetorMov := UClassSetorMov.RetornarDadosSetorMov(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger);
  try
    edtNomeSetorEnt.Text := vSetorMov.SetorDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSetorMov.SetorId = 0) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.Clear;
        dbedtTRE_SETOR_ORIGEM.SetFocus;
        raise Exception.Create('Setor Movimentação informado não Existe');
      end;
      if (vSetorMov.SetorStatus = 'I') then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.Clear;
        edtNomeSetorEnt.Clear;
        dbedtTRE_SETOR_ORIGEM.SetFocus;
        raise Exception.Create('Setor Movimentação INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vSetorMov);
  end;
end;

procedure TFrmManTransfEstoque.CarregarDadosSetorSai;
var
  vSetorMov: TSetorMov;
begin
  if (dbedtTRE_SETOR_DESTINO.Text = EmptyStr) then
  begin
    edtNomeSetorSai.Clear;
    Exit;
  end;
  vSetorMov := UClassSetorMov.RetornarDadosSetorMov(DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger);
  try
    edtNomeSetorSai.Text := vSetorMov.SetorDescricao;
    if (Acao = 'I') or (Acao = 'A') then
    begin
      if (vSetorMov.SetorId = 0) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.Clear;
        dbedtTRE_SETOR_DESTINO.SetFocus;
        raise Exception.Create('Setor Movimentação informado não Existe');
      end;
      if (vSetorMov.SetorStatus = 'I') then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.Clear;
        edtNomeSetorSai.Clear;
        dbedtTRE_SETOR_DESTINO.SetFocus;
        raise Exception.Create('Setor Movimentação INATIVO não pode ser informado.');
      end;
    end;
  finally
    FreeAndNil(vSetorMov);
  end;
end;

procedure TFrmManTransfEstoque.dbcbbTRE_EMPRESA_DESTINADAExit(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('CABECALHO');
end;

procedure TFrmManTransfEstoque.dbedtTRE_SETOR_DESTINOButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassSetorMov.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Setor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_DESTINO.AsInteger := UClassSetorMov.RetornaQueryPesquisa.FieldByName('TIPM_ID').AsInteger;
        CarregarDadosSetorSai;
        cxgrdItensPedido.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSetorMov.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.dbedtTRE_SETOR_DESTINOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSetorSai;
    AjustarControlesTela('CABECALHO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.dbedtTRE_SETOR_ORIGEMButtonClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassSetorMov.RetornaQueryPesquisa, 800, 600);
  try
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Setor';
    try
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_SETOR_ORIGEM.AsInteger := UClassSetorMov.RetornaQueryPesquisa.FieldByName('TIPM_ID').AsInteger;
        CarregarDadosSetorEnt;
        dbedtTRE_SETOR_DESTINO.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
      UClassSetorMov.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.dbedtTRE_SETOR_ORIGEMExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosSetorEnt;
    AjustarControlesTela('CABECALHO');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManTransfEstoque.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) and (btnImportar.Enabled) then
    btnImportar.Click
  else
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
    btnExcluirItem.Click;
end;

procedure TFrmManTransfEstoque.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassTransfEstoque.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTransfEstoque.fdqryTB_TRANSF_ESTOQUE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManTransfEstoque.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.RecordCount > 0) then
  begin
    mensagem := 'Não foi lançado nenhum item para transferência - VERIFIQUE.';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;

  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    if (DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Locate('trei_produto_detinado', Null)) then
    begin
      mensagem := 'Item ' + DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsString + ' não possui produto destinado - VERIFIQUE.';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdItensPedido.SetFocus;
      Result := False;
      Exit;
    end;

    if (DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.Locate('trei_quantidade', 0)) then
    begin
      mensagem := 'Item ' + DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA.AsString + ' não possui quantidade - VERIFIQUE.';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      cxgrdItensPedido.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  Result := True;
end;

end.
