unit UManOrdemProducao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, JvToolEdit, JvDBControls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxCurrencyEdit, cxDBEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, JvBaseEdits, cxTextEdit, Vcl.Mask, JvExMask, cxImageComboBox,
  dxGDIPlusClasses, cxMemo, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  TFrmManOrdemProducao = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtOP_PRODUTO: TJvDBComboEdit;
    dbedtOP_QUANTIDADE: TJvDBCalcEdit;
    lbl4: TLabel;
    dbedtOP_UNIDADE: TcxDBTextEdit;
    pnlItens: TPanel;
    pnlTituloItens: TPanel;
    cxDBTextEdit1: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpCabecalho: TGroupBox;
    lbl12: TLabel;
    lbl20: TLabel;
    lbl10: TLabel;
    lbl41: TLabel;
    lbl48: TLabel;
    lbl6: TLabel;
    dbcbbOP_STATUS: TJvDBComboBox;
    dbedtOP_ID: TcxDBTextEdit;
    dbedtOP_DT_EMISSAO: TJvDBDateEdit;
    dbedtOP_COLABORADOR: TJvDBComboEdit;
    edtNomeColaborador: TcxTextEdit;
    dbedtOP_DT_PRODUCAO: TJvDBDateEdit;
    lbl1: TLabel;
    dbcbbOP_TIPO_PRODUTO: TJvDBComboBox;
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
    tsObservacao: TTabSheet;
    pnlObservacao: TPanel;
    grp3: TGroupBox;
    dbmmoOP_OBSERVACAO: TcxDBMemo;
    dbedtOP_DESCRICAO: TcxDBTextEdit;
    tsMovPlanoContas: TTabSheet;
    pnlMovPlanoContas: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1MOV_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_HISTORICO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_DEBITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_DB: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_CONTA_CREDITO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_CODIGO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PLC_DESCRICAO_CR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_COMPENSADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_AGENDADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1MOV_ID_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pgc1: TPageControl;
    tsComposicao: TTabSheet;
    tsEnvasamento: TTabSheet;
    cxgrdItensProducao: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensOPI_PRODUTO: TcxGridDBColumn;
    cxgrdbclmnItensPRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnItensOPI_UNIDADE: TcxGridDBColumn;
    cxgrdbclmnItensOPI_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnItensOPI_FORNECEDOR: TcxGridDBColumn;
    cxgrdbclmnItensOPI_LOTE: TcxGridDBColumn;
    cxgrdbtblvwItensProducaoDBTableView1: TcxGridDBTableView;
    cxgrdlvl1: TcxGridLevel;
    cxgrdItensEnvasamento: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    lbl7: TLabel;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    btnExcluirItem: TBitBtn;
    btnVisualizarItem: TBitBtn;
    dbedtOP_VALOR_TOTAL: TJvDBCalcEdit;
    pnlControlesEnvasamento: TPanel;
    btnAlterarEnvasamento: TBitBtn;
    btnVisualizarEnvasamento: TBitBtn;
    btnIncluirEnvasamento: TBitBtn;
    cxgrdbclmnGridDBTableView1OPE_QUANTIDADE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1OPE_LOTE: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdbclmnGridDBTableView1OPE_PRODUTO_ENVASAMENTO: TcxGridDBColumn;
    pnl1: TPanel;
    lbl8: TLabel;
    cxDBTextEditLote: TcxDBTextEdit;
    pnl2: TPanel;
    lbl9: TLabel;
    edtOP_QTD_TOTAL_ENVASADO: TJvDBCalcEdit;
    lbl11: TLabel;
    edtOP_QTD_TOTAL_ENVASADO1: TJvDBCalcEdit;
    cxDBMemo1: TcxDBMemo;
    lbl13: TLabel;
    btnExtra: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtOP_COLABORADORButtonClick(Sender: TObject);
    procedure dbedtOP_COLABORADORExit(Sender: TObject);
    procedure dbedtOP_COLABORADORKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbedtOP_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtOP_PRODUTOExit(Sender: TObject);
    procedure dbedtOP_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirItemClick(Sender: TObject);
    procedure btnVisualizarItemClick(Sender: TObject);
    procedure btnAlterarItemClick(Sender: TObject);
    procedure btnExcluirItemClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure dbedtOP_QUANTIDADEExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAlterarEnvasamentoClick(Sender: TObject);
    procedure btnVisualizarEnvasamentoClick(Sender: TObject);
    procedure btnIncluirEnvasamentoClick(Sender: TObject);
    procedure btnExtraClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosProduto();
    procedure CarregarSequencialLote();
    procedure CarregarDadosColaborador();
    procedure CarregarProdutosComposicao();
    procedure CarregarComposicaoOPAutomatica();
    procedure CarregarProdutosEnvasamento();
    procedure AjustarControleTela(pSituacao: string);
    procedure AbrirFormularioItem();
    procedure AbrirFormularioEnvasamento();
    procedure AbrirEnvasamentoAvulso;
    procedure GerarOPAutomatica(vOrdem: Integer; vProduto: Integer; vQtde: Integer);
    function ValidarCampos(var mensagem: string; pSituacao: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManOrdemProducao: TFrmManOrdemProducao;
  vAcaoItem          : string;
  vExisteEnsavamento : Boolean;
  vNumeroOrdem       : Integer;

implementation

{$R *.dfm}

uses UClassOrdemProducao, UDMOrdemProducao, UClassGlobal, UClassProduto,
  UClassColaborador, UntPesquisar, UDMColaborador, UFrmPesquisarProduto,
  UDMProduto, UManOrdemProducaoItem, UClassAuditoria, UManProduto,
  UFrmManOrdemProducaoEnvasamento, UFrmManOrdemProducaoEnvasamentoAvulso;

procedure TFrmManOrdemProducao.AbrirFormularioEnvasamento;
var
  vAberturaOP: TParametro;
  registro: TBookmark;
begin
  if (DMOrdemProducao.fdqryLISTA_ENVASAMENTO.RecordCount = 0) and (vAcaoItem <> 'I') then
  begin
    MessageDlg('Produto não possui envasamento',  mtWarning, [mbOK], 0);
    Exit;
  end;

  try
    vAberturaOP.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    vAberturaOP.pInteger02 := DMOrdemProducao.fdqryLISTA_ENVASAMENTOOPE_SEQUENCIA.AsInteger;

    FrmManOrdemProducaoEnvasamento := TFrmManOrdemProducaoEnvasamento.Create(Self, vAcaoItem, vAberturaOP);
    FrmManOrdemProducaoEnvasamento.ShowModal;
  finally
    FrmManOrdemProducaoEnvasamento.Release;
  end;

  if (DMOrdemProducao.fdqryLISTA_ENVASAMENTO.RecordCount > 0) then
      vExisteEnsavamento := True;

  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Refresh;
  UClassOrdemProducao.CalcularQtdEnvasamento(Acao);
  cxgrdItensEnvasamento.SetFocus;
end;

procedure TFrmManOrdemProducao.AbrirFormularioItem;
var
  vAberturaOP: TParametro;
  registro: TBookmark;
begin
  if (DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaOP.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    vAberturaOP.pInteger02 := DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA.AsInteger;
    FrmManOrdemProducaoItem := TFrmManOrdemProducaoItem.Create(Self, vAcaoItem, vAberturaOP);
    FrmManOrdemProducaoItem.ShowModal;
  finally
    FrmManOrdemProducaoItem.Release;
  end;
  //Atualizar itens do pedido
  DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Refresh;
  UClassOrdemProducao.CalcularValorOrdemProducao(Acao);
  cxgrdItensProducao.SetFocus;
end;

procedure TFrmManOrdemProducao.AbrirEnvasamentoAvulso;
var
  vAberturaOP: TParametro;
  registro: TBookmark;
begin
  if (DMOrdemProducao.fdqryLISTA_ENVASAMENTO.RecordCount = 0) and (vAcaoItem <> 'I') then
    Exit;
  try
    vAberturaOP.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    vAberturaOP.pInteger02 := DMOrdemProducao.fdqryLISTA_ENVASAMENTOOPE_SEQUENCIA.AsInteger;
    FrmManOrdemProducaoEnvasamentoAvulso := TFrmManOrdemProducaoEnvasamentoAvulso.Create(Self, vAcaoItem, vAberturaOP);
    FrmManOrdemProducaoEnvasamentoAvulso.ShowModal;
  finally
    FrmManOrdemProducaoEnvasamentoAvulso.Release;
  end;
  //Atualizar itens
  DMOrdemProducao.fdqryLISTA_ENVASAMENTO.Refresh;
  UClassOrdemProducao.CalcularQtdEnvasamento(Acao);
  //cxgrdItensProducao.SetFocus;
end;

procedure TFrmManOrdemProducao.AjustarControleTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  // Dados Principais
  pnlDadosPrincipais.Enabled := True;
  // Itens
  grpCabecalho.Enabled := ((Acao = 'I') or (Acao = 'A') or (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'E'));
  btnIncluirItem.Enabled := ((Acao = 'I') or (Acao = 'A') or (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'E'));
  btnAlterarItem.Enabled := ((Acao = 'I') or (Acao = 'A') or (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'E'));
  btnExcluirItem.Enabled := ((Acao = 'I') or (Acao = 'A') or (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'E'));

  if (Acao = 'A') and (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'E') then
  begin
    grpCabecalho.Enabled   := False;
    btnIncluirItem.Enabled := False;
    btnAlterarItem.Enabled := False;
    btnExcluirItem.Enabled := False;
    btnConfirmar.setfocus;
  end;

  dbedtOP_PRODUTO.Enabled := not(DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.RecordCount > 0);
  dbedtOP_QUANTIDADE.Enabled := dbedtOP_PRODUTO.Enabled;

  // Vamos setar se existe envasamento para False.
  vExisteEnsavamento := False;

  if (pSituacao = 'SHOW') then
  begin
    CarregarDadosColaborador;
    CarregarDadosProduto;
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgc1.ActivePage          := tsComposicao;        // vamos deixar a aba de composição aparecendo sempre primeiro.

    if (Acao = 'P') then
    begin
      dbedtOP_DT_PRODUCAO.Enabled := True;
      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'A') then
      begin
         btnConfirmar.Caption := 'Iniciar Produção [F12]';
      end;

      if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString = 'E') then
      begin
         btnConfirmar.Caption := 'Finalizar Produção [F12]';
      end;
    end
    else
    begin
      dbedtOP_DT_PRODUCAO.Enabled := False;
    end;

    if (Acao = 'I') then
      dbedtOP_COLABORADOR.SetFocus;

  end;
end;

procedure TFrmManOrdemProducao.btnIncluirEnvasamentoClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirFormularioEnvasamento;
end;

procedure TFrmManOrdemProducao.btnAlterarEnvasamentoClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'A';
  AbrirFormularioEnvasamento;
end;

procedure TFrmManOrdemProducao.btnAlterarItemClick(Sender: TObject);
begin
  inherited;

  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'A') then
  begin
    MessageDlg('Status da Ordem "EM PRODUÇÃO". Não cabe alteração - VERIFIQUE', mtWarning,[mbOk], 0);
    btnAlterarItem.SetFocus;
  end
  else
  begin
    vAcaoItem := 'A';
    AbrirFormularioItem;
  end;

end;

procedure TFrmManOrdemProducao.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtOP_QUANTIDADE.Enabled) then
      dbedtOP_QUANTIDADE.SetFocus
  end;
end;

procedure TFrmManOrdemProducao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Ficha de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;
    UClassOrdemProducao.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem, 'GRAVAR')))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'C')and (MessageDlg('Deseja Cancelar a Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Ordem de Produção?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassOrdemProducao.FinalizarCadastro('CON', Acao);

    // Vamos fazer gravar automaticamente as Ordens de Produção refetentes aos Envasamentos desta Ordem aqui.
    if (vExisteEnsavamento = True) then
    begin
       CarregarComposicaoOPAutomatica;
    end;

    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducao.btnExcluirItemClick(Sender: TObject);
begin
  inherited;

  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'A') then
  begin
    MessageDlg('Status da Ordem "EM PRODUÇÃO". Não cabe alteração - VERIFIQUE', mtWarning,[mbOk], 0);
    btnAlterarItem.SetFocus;
  end
  else
  begin
    vAcaoItem := 'E';
    AbrirFormularioItem;
    AjustarControleTela('');
  end;

end;

procedure TFrmManOrdemProducao.btnExtraClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'I';
  AbrirEnvasamentoAvulso;
end;

procedure TFrmManOrdemProducao.btnIncluirItemClick(Sender: TObject);
begin
  inherited;

  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_STATUS.AsString <> 'A') then
  begin
    MessageDlg('Status da Ordem "EM PRODUÇÃO". Não cabe alteração - VERIFIQUE', mtWarning,[mbOk], 0);
    btnAlterarItem.SetFocus;
  end
  else
  begin
    vAcaoItem := 'I';
    AbrirFormularioItem;
  end;

end;

procedure TFrmManOrdemProducao.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtOP_QUANTIDADE.Enabled) then
      dbedtOP_QUANTIDADE.SetFocus
  end;
end;

procedure TFrmManOrdemProducao.btnVisualizarEnvasamentoClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioEnvasamento;
end;

procedure TFrmManOrdemProducao.btnVisualizarItemClick(Sender: TObject);
begin
  inherited;
  vAcaoItem := 'V';
  AbrirFormularioItem;
end;

procedure TFrmManOrdemProducao.CarregarComposicaoOPAutomatica;
begin
  UClassOrdemProducao.AbrirQueryEnvasamentoOPAutomatica(vNumeroOrdem);

  DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.First;

  while not(DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.Eof) do
    begin
      try
        if (DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_QUANTIDADE.AsInteger > 0) then
        begin
          GerarOPAutomatica(DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_ORDEM_PRODUCAO.AsInteger,
                            DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_PRODUTO_ENVASAMENTO.AsInteger,
                            DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICAOPE_QUANTIDADE.AsInteger);

        end;

      finally

      end;
       DMOrdemProducao.fdqryLISTA_ENVASAMENTO_OP_AUTOMATICA.Next;
    end;
    UClassOrdemProducao.FecharQueryEnvasamentoOPAutomatica;
end;

procedure TFrmManOrdemProducao.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR.AsInteger);
  edtNomeColaborador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbedtOP_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR.Clear;
      edtNomeColaborador.Clear;
      dbedtOP_COLABORADOR.SetFocus;
      raise Exception.Create('Colaborador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TFrmManOrdemProducao.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtOP_PRODUTO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger);
  try
    if ((Acao = 'I') or (Acao = 'A') or (Acao = 'P')) and (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.AsString = EmptyStr) then
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.AsString    := vProduto.PrdDescricao;
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.Clear;
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.Clear;
        dbedtOP_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.Clear;
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.Clear;
        dbedtOP_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
      DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.AsString    := vProduto.PrdDescricao;
//      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_BRUTO.AsCurrency := vProduto.PrdPesoBruto;
//      DMFichaProducao.fdqryTB_FICHA_PRODUCAO_ITEMFPRDI_PESO_LIQUIDO.AsCurrency := vProduto.PrdPesoLiquido;

      if (vProduto.PrdUNVenda <> EmptyStr) then
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_UNIDADE.AsString   := vProduto.PrdUNVenda;

      CarregarProdutosComposicao;
      CarregarProdutosEnvasamento;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManOrdemProducao.CarregarProdutosComposicao;
begin
  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger > 0) and (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency > 0) then
  begin
    // Incluir Produtos / Serviços que compoem produto da OP
    UClassOrdemProducao.IncluirProdutosComposicao;

    // Atualizar Itens
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Refresh;
    UClassOrdemProducao.CalcularValorOrdemProducao(Acao);
    AjustarControleTela('');
  end;
end;

procedure TFrmManOrdemProducao.CarregarProdutosEnvasamento;
begin
  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger > 0) and (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency > 0) then
  begin
    // Incluir Produtos / Serviços que compoem produto da OP
    UClassOrdemProducao.IncluirProdutosComposicao;

    // Atualizar Itens
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Refresh;
    UClassOrdemProducao.CalcularValorOrdemProducao(Acao);
    AjustarControleTela('');
  end;
end;

procedure TFrmManOrdemProducao.CarregarSequencialLote;
var
  vTeste : Integer;
begin
  DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_SEQ_LOTE.AsInteger := UClassOrdemProducao.SequencialOPLote(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger);
end;

procedure TFrmManOrdemProducao.dbedtOP_COLABORADORButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      dbedtOP_COLABORADOR.SetFocus;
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

procedure TFrmManOrdemProducao.dbedtOP_COLABORADORExit(Sender: TObject);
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

procedure TFrmManOrdemProducao.dbedtOP_COLABORADORKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOP_COLABORADOR.text = EmptyStr) then
    dbedtOP_COLABORADORButtonClick(self);
end;

procedure TFrmManOrdemProducao.dbedtOP_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr, True);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID.AsInteger;
        CarregarDadosProduto;
        if (dbedtOP_QUANTIDADE.Enabled) then
          dbedtOP_QUANTIDADE.SetFocus;

        //UClassOrdemProducao.AbrirQueryListaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger);

      end
      else
        dbedtOP_PRODUTO.SetFocus;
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

procedure TFrmManOrdemProducao.dbedtOP_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    if not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Active) then
      Exit;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO.Clear;
    CarregarDadosProduto;
    CarregarSequencialLote;

    UClassOrdemProducao.AbrirQueryListaEnvasamento(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger);

    if (Acao <> 'I') then
      //CalcularQtdeEnvasamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemProducao.dbedtOP_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (dbedtOP_PRODUTO.text = EmptyStr) then
    dbedtOP_PRODUTOButtonClick(self);
end;

procedure TFrmManOrdemProducao.dbedtOP_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  if not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO.Active) then
    Exit;

  if (ValidarCampos(mensagem, 'GRAVAR' )) then
  begin
    CarregarProdutosComposicao;
  end
  else
    raise Exception.Create(mensagem);

end;

procedure TFrmManOrdemProducao.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassOrdemProducao.FecharQueryMovPlanoContas;
end;

procedure TFrmManOrdemProducao.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  begin
  inherited;

  if (pgc1.ActivePage = tsComposicao) then        // era  tsDadosPrincipais          //   era   pgcManutencao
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

  if (pgc1.ActivePage = tsEnvasamento) then
  begin
    if (Key = VK_F2) and (btnIncluirEnvasamento.Enabled) then
      btnIncluirEnvasamento.Click
    else
    if (Key = VK_F3) and (btnAlterarEnvasamento.Enabled)then
      btnAlterarEnvasamento.Click
    else
    if (Key = VK_F4) and (btnVisualizarEnvasamento.Enabled) then
      btnVisualizarEnvasamento.Click;
  end;
end;

procedure TFrmManOrdemProducao.FormShow(Sender: TObject);
begin
  inherited;
  try
    vNumeroOrdem := 0;
    UClassOrdemProducao.IniciarCadastro(Acao, ParametroAbertura);
    vNumeroOrdem := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    ParametroAbertura.pInteger01 := DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemProducao.fdqryTB_ORDEM_PRODUCAO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManOrdemProducao.GerarOPAutomatica(vOrdem: Integer; vProduto: Integer; vQtde: Integer);
var
  vAbertura : TParametro;
begin
  vAbertura.pInteger01 := 0;
  UClassOrdemProducao.IniciarCadastro('I', vAbertura);
  try
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsInteger    := vProduto;
    DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsInteger := vQtde;

    UClassOrdemProducao.IncluirProdutosComposicao;
    DMOrdemProducao.fdqryLISTA_ORDEM_PRODUCAO_ITEM.Refresh;
  finally
    UClassOrdemProducao.FinalizarCadastro('CON', 'I');
  end;

end;

procedure TFrmManOrdemProducao.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_ORDEM_PRODUCAO', DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_ID.AsString, DMOrdemProducao.fdtrnsOrdemProducao);
  end
  else
  if (pgcManutencao.ActivePage = tsMovPlanoContas) then
  begin
    UClassOrdemProducao.AbrirQueryMovPlanoContas();
  end;
end;

function TFrmManOrdemProducao.ValidarCampos(var mensagem: string;
  pSituacao: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOP_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency > 0) then
  begin
    mensagem := 'O campo QUANTIDADE deve ser maior que zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOP_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;

  if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QTD_TOTAL_ENVASADO.AsCurrency > 0) then
  begin
    if (DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QTD_TOTAL_ENVASADO.AsCurrency <> DMOrdemProducao.fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE.AsCurrency) then
    begin
      mensagem := 'Ordem de Produção não pode ser gravada. Total produzido difere do total Envasado - VERIFIQUE!';
      pgcManutencao.ActivePage := tsDadosPrincipais;
      btnAlterarEnvasamento.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  Result := True;

end;

end.
