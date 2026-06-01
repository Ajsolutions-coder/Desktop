unit UManFichaProducao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxTextEdit,
  JvDBControls, Vcl.Mask, JvExMask, JvToolEdit, cxDBEdit, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxImageComboBox, dxGDIPlusClasses, cxMemo,
  cxCurrencyEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses, dxBarBuiltInMenu, cxPC;

type
  TFrmManFichaProducao = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl12: TLabel;
    lbl20: TLabel;
    lbl5: TLabel;
    lbl41: TLabel;
    lbl48: TLabel;
    dbcbbFPRD_STATUS: TJvDBComboBox;
    dbedtFPRD_ID: TcxDBTextEdit;
    dbedtFPRD_DT_EMISSAO: TJvDBDateEdit;
    dbedtFPRD_COLABORADOR: TJvDBComboEdit;
    edtNomeColaborador: TcxTextEdit;
    pnlItens: TPanel;
    pnlTituloItens: TPanel;
    dbedtFPRDI_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    cxgrdItensProducao: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    cxgrdbclmnItensFPRDI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensFPRDI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensFPRDI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn;
    tsAuditoria: TTabSheet;
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoFPRD_OBSERVACAO: TcxDBMemo;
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
    lbl6: TLabel;
    dbedtFPRD_DT_PRODUCAO: TJvDBDateEdit;
    lbl7: TLabel;
    dbedtFPRD_QTDE_PRODUTOS: TcxDBCurrencyEdit;
    lbl8: TLabel;
    dbedtFPRD_PESO_BRUTO: TcxDBCurrencyEdit;
    lbl9: TLabel;
    dbedtFPRD_PESO_LIQUIDO: TcxDBCurrencyEdit;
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
    cxgrdbtblvwItensProducaoDBTableView1: TcxGridDBTableView;
    cxgrdlvlItensProducaoLevel1: TcxGridLevel;
    cxgrdbtblvwItensProducaoDBTableView2: TcxGridDBTableView;
    cxgrdbclmnItensProducaoDBTableView2PRDC_MATERIA_PRIMA: TcxGridDBColumn;
    cxgrdbclmnItensProducaoDBTableView2PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensProducaoDBTableView2PRDC_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensProducaoDBTableView2QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbclmnItensFPRDI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensFPRDI_QTDE_ESTOQUE: TcxGridDBColumn;
    cxgrdbclmnItensFPRDI_PESO_LIQUIDO_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensFPRDI_PESO_BRUTO_TOTAL: TcxGridDBColumn;
    dbcbbFPRD_TIPO_BAIXA: TJvDBComboBox;
    Label1: TLabel;
    BitBtn1: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure dbedtFPRD_COLABORADORExit(Sender: TObject);
    procedure dbedtFPRD_COLABORADORButtonClick(Sender: TObject);
    procedure dbedtFPRD_COLABORADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtFPRD_DT_PRODUCAOExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosColaborador();
    procedure AbrirFormularioManutencaoItem;
  public
    { Public declarations }
  end;

var
  FrmManFichaProducao: TFrmManFichaProducao;
  vAcaoItem: string;

implementation

{$R *.dfm}

uses UDMFichaProducao, UClassFichaProducao, UClassGlobal,
  UManFichaProducaoItem, UClassAuditoria, UClassColaborador, UntPesquisar,
  UDMColaborador, UClassSetorMov, UDMSetorMov;

{ TFrmManFichaProducao }

procedure TFrmManFichaProducao.AbrirFormularioManutencaoItem;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger;
    vAberturaItem.pInteger02 := DMFichaProducao.fdqryLISTA_FICHA_PRODUCAO_ITEMFPRDI_SEQUENCIA.AsInteger;
    FrmManFichaProducaoItem := TFrmManFichaProducaoItem.Create(Self, vAcaoItem, vAberturaItem);
    FrmManFichaProducaoItem.ShowModal;
  finally
    FrmManFichaProducaoItem.Release;
  end;
  //Atualizar itens do pedido
  UClassFichaProducao.AbrirQueryListaItens(ParametroAbertura);
  UClassFichaProducao.CalcularFichaProducao(Acao);
end;

procedure TFrmManFichaProducao.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := True;
  // Itens
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosColaborador;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') or (Acao = 'A')  then
      dbedtFPRD_DT_PRODUCAO.SetFocus;
  end;
end;

procedure TFrmManFichaProducao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManFichaProducao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassFichaProducao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja cancelar a Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassFichaProducao.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducao.btnExcluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'E';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManFichaProducao.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManFichaProducao.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioManutencaoItem;
end;

procedure TFrmManFichaProducao.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if not(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbedtFPRD_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbedtFPRD_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TFrmManFichaProducao.dbedtFPRD_COLABORADORButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_COLABORADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      dbedtFPRD_COLABORADOR.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducao.dbedtFPRD_COLABORADORExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManFichaProducao.dbedtFPRD_COLABORADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtFPRD_COLABORADOR.text = EmptyStr) then
    dbedtFPRD_COLABORADORButtonClick(self);
end;

procedure TFrmManFichaProducao.dbedtFPRD_DT_PRODUCAOExit(Sender: TObject);
begin
  inherited;
  UClassFichaProducao.AbrirQueryListaItens(ParametroAbertura);
end;

procedure TFrmManFichaProducao.FormKeyDown(Sender: TObject; var Key: Word;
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
      btnExcluirItem.Click;
  end;
end;

procedure TFrmManFichaProducao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassFichaProducao.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMFichaProducao.fdqryTB_FICHA_PRODUCAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManFichaProducao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage.Name = 'tsAuditoria') then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_FICHA_PRODUCAO', DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_ID.AsString, DMFichaProducao.fdtrnsFichaProducao);
  end;
end;

function TFrmManFichaProducao.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DATA PRODUÇÃO', DMFichaProducao.fdqryTB_FICHA_PRODUCAOFPRD_DT_PRODUCAO.AsString)) then
  begin
    pgcManutencao.ActivePageIndex := tsDadosPrincipais.PageIndex;
    dbedtFPRD_DT_PRODUCAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
