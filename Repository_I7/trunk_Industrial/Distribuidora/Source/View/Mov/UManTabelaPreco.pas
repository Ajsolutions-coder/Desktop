unit UManTabelaPreco;

interface

uses
  Winapi.Messages, Winapi.Windows, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, cxGridExportLink, Winapi.ShellAPI,
  cxContainer, cxTextEdit, cxDBEdit, JvCombobox,
  JvDBCombobox, JvBaseEdits, JvDBControls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxEdit, JvExStdCtrls, Vcl.Mask,
  JvExMask, JvToolEdit, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, UManTabelaPrecoItem, UClassFormaPagto, UntPesquisar,
  UManFormaPagto, cxImageComboBox, dxGDIPlusClasses, UClassAuditoria,
  dxSkinscxPCPainter, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxSkinsdxBarPainter, dxSkinsdxRibbonPainter, dxPSCore, dxPScxCommon;

type
  TfrmManTabelaPreco = class(TFrmManPadrao)
    grpProdutos: TGroupBox;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MARKUP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1TBP_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    pnlCabecalho: TPanel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl44: TLabel;
    lbl37: TLabel;
    Label1: TLabel;
    dbedtTBP_ID: TcxDBTextEdit;
    dbedtTBP_DESCRICAO: TcxDBTextEdit;
    dbedtTBP_DESCONTO_ACRESCIMO: TJvDBCalcEdit;
    dbcbbTBP_TIPO: TJvDBComboBox;
    dbcbbTBP_STATUS: TJvDBComboBox;
    btnVisualizarItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    cxgrdCadastroDBTableView1TBP_PRODUTO: TcxGridDBColumn;
    lbl8: TLabel;
    lbl9: TLabel;
    btnIncluirFormaPagto: TSpeedButton;
    btnAlterarFormaPagto: TSpeedButton;
    dbedtTBP_FORMA_PAGTO: TJvDBComboEdit;
    edtDescricaoFormaPagto: TcxTextEdit;
    Label5: TLabel;
    dbcbbTBP_ALTERA_FORMA_PAGTO: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img7: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label2: TLabel;
    Label3: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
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
    dbedtTBP_COMISSAO: TJvDBCalcEdit;
    Label4: TLabel;
    dbedtTBP_VALOR_EXCEDENTE: TJvDBCalcEdit;
    Label6: TLabel;
    dbedtTBP_COMISSAO_SUPERVISOR: TJvDBCalcEdit;
    Label7: TLabel;
    btnExportarExcel: TBitBtn;
    dxComponentPrinter: TdxComponentPrinter;
    dxComponentPrinterLink1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure dbedtTBP_FORMA_PAGTOExit(Sender: TObject);
    procedure dbedtTBP_FORMA_PAGTOButtonClick(Sender: TObject);
    procedure dbedtTBP_FORMA_PAGTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirFormaPagtoClick(Sender: TObject);
    procedure btnAlterarFormaPagtoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnExportarExcelClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AbrirManutencaoTabelaItem(pAcao: string);
    procedure CarregarFormaPagto();
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  frmManTabelaPreco: TfrmManTabelaPreco;

implementation

{$R *.dfm}

uses UDMTabelaPreco, UClassTabelaPreco, UClassGlobal;

procedure TfrmManTabelaPreco.AbrirManutencaoTabelaItem(pAcao: string);
var
  vAberturaItem: TParametro;
begin
  if (DMTabelaPreco.fdqryTB_TABELA_PRECO.RecordCount = 0) and (pAcao <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsInteger;
    vAberturaItem.pInteger02 := DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEMTBP_SEQUENCIA.AsInteger;
    FrmManTabelaPrecoItem := TFrmManTabelaPrecoItem.Create(Self, pAcao, vAberturaItem);
    FrmManTabelaPrecoItem.ShowModal;
  finally
    FrmManTabelaPrecoItem.Release;
  end;
  DMTabelaPreco.fdqryLISTA_TABELA_PRECO_ITEM.Refresh;
end;

procedure TfrmManTabelaPreco.AjustarControleTela;
begin
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := True;
  pnlCabecalho.Enabled := (Acao = 'I') or (Acao = 'A');
  btnIncluirItem.Visible := (Acao = 'I') or (Acao = 'A');
  btnAlterarItem.Visible := (Acao = 'I') or (Acao = 'A');
  btnExcluirItem.Visible := (Acao = 'I') or (Acao = 'A');

  if ((Acao = 'I') or (Acao = 'A')) then
    dbedtTBP_DESCRICAO.SetFocus;
end;

procedure TfrmManTabelaPreco.btnAlterarFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.AsInteger > 0))then
    Exit;
  vAberturaFormaPgto.pInteger01 := DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.AsInteger;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'A', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtTBP_FORMA_PAGTO.SetFocus;
  end;
end;

procedure TfrmManTabelaPreco.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoTabelaItem('A');
end;

procedure TfrmManTabelaPreco.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassTabelaPreco.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaFormaPagto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os forma pagamento de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Tabela de Preço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassTabelaPreco.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoTabelaItem('E');
end;

procedure TfrmManTabelaPreco.btnExportarExcelClick(Sender: TObject);
begin
  inherited;
  ExportGridToExcel('ListagemTabelaPreco.xls', cxgrdCadastro, False);
  ShellExecute(Handle, 'open', pchar('ListagemTabelaPreco.xls'), nil, nil, SW_SHOW);
end;

procedure TfrmManTabelaPreco.btnIncluirFormaPagtoClick(Sender: TObject);
var
  vAberturaFormaPgto: TParametro;
begin
  inherited;
  vAberturaFormaPgto.pInteger01 := 0;
  try
    FrmManFormaPagto := TFrmManFormaPagto.Create(Self, 'I', vAberturaFormaPgto);
    FrmManFormaPagto.ShowModal;
  finally
    FrmManFormaPagto.Release;
    dbedtTBP_FORMA_PAGTO.SetFocus;
  end;
end;

procedure TfrmManTabelaPreco.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoTabelaItem('I');
end;

procedure TfrmManTabelaPreco.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  AbrirManutencaoTabelaItem('V');
end;

procedure TfrmManTabelaPreco.CarregarFormaPagto;
var
  vFormaPagto : TFormaPagto;
begin
  edtDescricaoFormaPagto.Clear;
  if (dbedtTBP_FORMA_PAGTO.Text = EmptyStr) then
    Exit;
  vFormaPagto := UClassFormaPagto.RetornarDadosFormaPagto(DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.AsInteger);
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vFormaPagto.FpgId = 0) then
    begin
      DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.Clear;
      dbedtTBP_FORMA_PAGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento informada não Existe');
    end;
    if (vFormaPagto.FpgStatus = 'I') then
    begin
      DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.Clear;
      dbedtTBP_FORMA_PAGTO.SetFocus;
      raise Exception.Create('Forma de Pagamento INATIVA não pode ser informada.');
    end;
  end;
  edtDescricaoFormaPagto.Text := vFormaPagto.FpgDescricao;
end;

procedure TfrmManTabelaPreco.dbedtTBP_FORMA_PAGTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassFormaPagto.RetornarQueryPesquisa, 640, 400);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Forma Pagamento';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_FORMA_PAGTO.AsInteger := UClassFormaPagto.RetornarQueryPesquisa.FieldByName('fpg_id').AsInteger;
        CarregarFormaPagto;
      end
      else
         dbedtTBP_FORMA_PAGTO.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassFormaPagto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.dbedtTBP_FORMA_PAGTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarFormaPagto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.dbedtTBP_FORMA_PAGTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtTBP_FORMA_PAGTO.text = EmptyStr) then
    dbedtTBP_FORMA_PAGTOButtonClick(self);
end;

procedure TfrmManTabelaPreco.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassAuditoria.FecharQueryAuditoriaRegistro;
end;

procedure TfrmManTabelaPreco.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (Key = VK_F2) and (btnIncluirItem.Enabled) and (btnIncluirItem.Visible)  then
      btnIncluirItem.Click
    else
    if (Key = VK_F3) and (btnAlterarItem.Enabled) and (btnAlterarItem.Visible) then
      btnAlterarItem.Click
    else
    if (Key = VK_F4) and (btnVisualizarItem.Enabled) and (btnVisualizarItem.Visible) then
      btnVisualizarItem.Click
    else
    if (Key = VK_F10) and (btnExcluirItem.Enabled) and (btnExcluirItem.Visible)  then
      btnExcluirItem.Click
  end;
end;

procedure TfrmManTabelaPreco.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Tabela_Preco';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_TABELA_PRECO', 'tbp_empresa');

    UClassTabelaPreco.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControleTela;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMTabelaPreco.fdqryTB_TABELA_PRECO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

procedure TfrmManTabelaPreco.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_TABELA_PRECO', DMTabelaPreco.fdqryTB_TABELA_PRECOTBP_ID.AsString, DMTabelaPreco.fdtrnsctnTABELA_PRECO);
end;

function TfrmManTabelaPreco.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtTBP_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTBP_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TIPO', dbcbbTBP_TIPO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbTBP_TIPO.SetFocus;
    Result := False;
    Exit;
  end;
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PORCENTAGEM', dbedtTBP_DESCONTO_ACRESCIMO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbedtTBP_DESCONTO_ACRESCIMO.SetFocus;
//    Result := False;
//    Exit;
//  end;
  Result := True;
end;

end.
