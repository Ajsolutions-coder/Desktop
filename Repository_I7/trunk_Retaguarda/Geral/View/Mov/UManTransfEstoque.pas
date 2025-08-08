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
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxCurrencyEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  TFrmManTransfEstoque = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl1: TLabel;
    grpProdutos: TGroupBox;
    pnlTituloItens: TPanel;
    dbedtITEM_PROD_ID: TcxDBTextEdit;
    dbedtITEM_PROD_DESCRICAO: TcxDBTextEdit;
    cxgrdItensPedido: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    Label1: TLabel;
    lbl2: TLabel;
    lbl10: TLabel;
    dbedtTRE_DT_EMISSAO: TJvDBDateEdit;
    dbcbbTRE_STATUS: TJvDBComboBox;
    dbedtTRE_ID: TcxDBTextEdit;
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
    dbcbbTRE_EMPRESA_DESTINADA: TcxDBLookupComboBox;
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
  private
    { Private declarations }
    procedure AbrirFormularioItem();
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManTransfEstoque: TFrmManTransfEstoque;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMTransfEstoque, UClassTransfEstoque, UClassGlobal, UDMEmpresa,
  UManTransfEstoqueImportarProdutos, UManTransfEstoqueItem;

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
  if (pSituacao = 'SHOW') then
  begin
    btnIncluirItem.Enabled      := False;
    btnAlterarItem.Enabled      := False;
    btnExcluirItem.Enabled      := False;
    btnImportar.Enabled := False;
    if (Acao = 'I') then
      dbcbbTRE_EMPRESA_DESTINADA.SetFocus;
  end
  else
  if (pSituacao = 'CABECALHO') then
  begin
    dbcbbTRE_EMPRESA_DESTINADA.Enabled := not(DMTransfEstoque.fdqryLISTA_TRANSF_ESTOQUE_ITEM.RecordCount > 0);
    btnIncluirItem.Enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
    btnAlterarItem.Enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
    btnExcluirItem.Enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
    btnImportar.enabled := (DMTransfEstoque.fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA.AsInteger > 0);
    cxgrdItensPedido.SetFocus;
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

procedure TFrmManTransfEstoque.dbcbbTRE_EMPRESA_DESTINADAExit(Sender: TObject);
begin
  inherited;
  AjustarControlesTela('CABECALHO');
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


  Result := True;
end;

end.
