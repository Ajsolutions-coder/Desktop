unit UManCargaFaturar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, System.StrUtils,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxImageComboBox, cxCurrencyEdit, cxDBEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridCustomView, cxGrid, cxMaskEdit, cxSpinEdit, cxTimeEdit, cxTextEdit,
  JvDBControls, Vcl.Mask, JvExMask, JvToolEdit, cxMemo, JvExStdCtrls,
  JvCombobox, JvDBCombobox, dxGDIPlusClasses, cxCheckBox, JvBaseEdits;

type
  TFrmManCargaFaturar = class(TFrmManPadrao)
    grpCabecalho: TGroupBox;
    lbl10: TLabel;
    lbl6: TLabel;
    lbl3: TLabel;
    lbl17: TLabel;
    lbl4: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    dbedtPDC_ID: TcxDBTextEdit;
    dbedtCARG_DT_SAIDA: TJvDBDateEdit;
    edtNomeTransportador: TcxTextEdit;
    dbtmrCARG_HORA_SAIDA: TcxDBTimeEdit;
    dbedtCARG_PLACA: TcxDBTextEdit;
    dbedtCARG_UF: TcxDBTextEdit;
    dbedtCARG_TRANSPORTADOR: TcxDBTextEdit;
    pgcCarga: TPageControl;
    tsPedidosVenda: TTabSheet;
    pnlPedidosVenda: TPanel;
    cxgrdItens: TcxGrid;
    cxgrdbtblvwItens: TcxGridDBTableView;
    cxgrdbclmnItensCARGI_SEQUENCIA: TcxGridDBColumn;
    cxgrdbclmnItensPEV_STATUS: TcxGridDBColumn;
    cxgrdbclmnItensCARGI_PEDIDO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnItensPEV_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmnItensPEV_CLIENTE: TcxGridDBColumn;
    cxgrdbclmnItensCLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdlvl1: TcxGridLevel;
    tsNotasFiscais: TTabSheet;
    pnlTotais: TPanel;
    btnVisualizarPedido: TBitBtn;
    pnlNotasFiscais: TPanel;
    cxgrdNotasFiscais: TcxGrid;
    cxgrdbtblvw1: TcxGridDBTableView;
    cxgrdlvl2: TcxGridLevel;
    pnl2: TPanel;
    btnFaturar: TBitBtn;
    btnTransmitir: TBitBtn;
    btnVisualizarNF: TBitBtn;
    cxgrdbclmncxgrdbtblvw1NF_ID: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_MODELO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_NUMERO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_CLIENTE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_VOLUME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NF_SERIE: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_COD_RETORNO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbclmncxgrdbtblvw1NFE_FORMA_EMISSAO: TcxGridDBColumn;
    pnlDadosPedido: TPanel;
    cxgrdbclmnItensPEV_AJUSTE: TcxGridDBColumn;
    lbl18: TLabel;
    dbedtCARGI_PEDIDO: TcxDBTextEdit;
    lbl19: TLabel;
    dbedtPEV_VALOR_TOTAL: TcxDBCurrencyEdit;
    lbl20: TLabel;
    dbedtPEV_VOLUME: TcxDBTextEdit;
    dbedtPEV_FORMA_PAGAMENTO: TcxDBTextEdit;
    lbl21: TLabel;
    dbedtFPG_DESCRICAO: TcxDBTextEdit;
    dbedtPEV_VENDEDOR: TcxDBTextEdit;
    lbl22: TLabel;
    dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit;
    lbl23: TLabel;
    dbedtPEV_AJUSTE: TcxDBTextEdit;
    pnlObservacoes: TPanel;
    grpAlerta: TGroupBox;
    dbmmoPEV_MENSAGEM_ALERTA: TcxDBMemo;
    grpObservacao: TGroupBox;
    dbmmoPEV_OBSERVACAO: TcxDBMemo;
    btnCancelarFat: TBitBtn;
    cxgrdbclmncxgrdbtblvw1NF_STATUS: TcxGridDBColumn;
    btnAlterarNF: TBitBtn;
    pnlDadosNFe: TPanel;
    lbl24: TLabel;
    lbl32: TLabel;
    lblMotivoContigencia: TLabel;
    grpStatus: TGroupBox;
    lblStatus: TLabel;
    imgVerde: TImage;
    imgVermelho: TImage;
    btnStatus: TBitBtn;
    btnConfNFe: TBitBtn;
    edtMotivoContigencia: TcxTextEdit;
    cbbTipoAmbiente: TJvComboBox;
    cbbTipoEmissao: TJvComboBox;
    cxgrdbtblvw1NF_SELECIONADO: TcxGridDBColumn;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    btnImprimir: TBitBtn;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    Label1: TLabel;
    lblAberto: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    img4: TImage;
    img5: TImage;
    img6: TImage;
    img7: TImage;
    Image1: TImage;
    Label5: TLabel;
    Image2: TImage;
    lbl9: TLabel;
    lbl11: TLabel;
    lbl13: TLabel;
    dbedtFC_NOTAS_PENDENTES2: TcxDBCurrencyEdit;
    dbedtFC_NOTAS_TRANSMITIDAS: TcxDBCurrencyEdit;
    dbedtFC_NOTAS_PENDENTES: TcxDBCurrencyEdit;
    btnNFe: TBitBtn;
    btnAlterarPedido: TBitBtn;
    btnBoleto: TBitBtn;
    btnDANFE: TBitBtn;
    lbl15: TLabel;
    lbl12: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    dbedtFC_VALOR_VENDA: TcxDBCurrencyEdit;
    dbedtFC_VOLUMES: TcxDBCurrencyEdit;
    dbedtFC_PESO_BRUTO: TcxDBCurrencyEdit;
    dbedtFC_PESO_LIQUIDO: TcxDBCurrencyEdit;
    Label9: TLabel;
    dbedtFC_METRAGEM: TcxDBCurrencyEdit;
    tsObservacao: TTabSheet;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Image3: TImage;
    img1: TImage;
    img2: TImage;
    img3: TImage;
    Label10: TLabel;
    lbl14: TLabel;
    lbl16: TLabel;
    Label11: TLabel;
    cxGrid1: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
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
    pnl1: TPanel;
    GroupBox2: TGroupBox;
    cxdbmCARG_OBSERVACAO: TcxDBMemo;
    Label12: TLabel;
    Label13: TLabel;
    edtDescricaoVeiculo: TcxTextEdit;
    dbedtCARG_VEICULO: TcxDBTextEdit;
    tsOutrasInformacoes: TTabSheet;
    pnlOutrasInformações: TPanel;
    GroupBox5: TGroupBox;
    cxGrid2: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView2PEV_FORMA_PAGAMENTO: TcxGridDBColumn;
    cxGridDBTableView2FPG_DESCRICAO: TcxGridDBColumn;
    cxGridDBTableView2VALOR_TOTAL: TcxGridDBColumn;
    cxGridDBTableView2QTDE_PEDIDO: TcxGridDBColumn;
    pnlAcertoMotorista: TPanel;
    grpVolume: TGroupBox;
    lbl46: TLabel;
    Label14: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label18: TLabel;
    Label25: TLabel;
    dbedtCARG_KM_SAIDA: TJvDBCalcEdit;
    dbedtCARG_KM_CHEGADA: TJvDBCalcEdit;
    dbedtCARG_KM_GASTO: TJvDBCalcEdit;
    dbedtCARG_LITROS_GASTO: TJvDBCalcEdit;
    dbedtCARG_DT_CHEGADA: TJvDBDateEdit;
    dbedtCARG_KM_LITRO: TJvDBCalcEdit;
    GroupBox4: TGroupBox;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label24: TLabel;
    dbedtCARG_REC_DINHEIRO: TJvDBCalcEdit;
    dbedtCARG_REC_CHEQUE: TJvDBCalcEdit;
    dbedtCARG_REC_CARTAO: TJvDBCalcEdit;
    dbedtCARG_TOTAL_RECEBIDO: TJvDBCalcEdit;
    grpInformacoesAcerto: TGroupBox;
    GroupBox3: TGroupBox;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    dbedtCARG_VALOR_PREV: TJvDBCalcEdit;
    dbedtCARG_VALOR_GASTO: TJvDBCalcEdit;
    dbedtCARG_VALOR_RESTANTE: TJvDBCalcEdit;
    Label26: TLabel;
    dbedtCARG_VALOR_TOTAL2: TJvDBCalcEdit;
    Label27: TLabel;
    dbedtCARG_VALOR_LIQUIDO: TJvDBCalcEdit;
    dbmmoCARG_INFORMACOES_ACERTO: TcxDBMemo;
    cxgrdbtblvwItensPEV_DT_ENTREGA: TcxGridDBColumn;
    cxgrdbtblvwItensFPG_DESCRICAO: TcxGridDBColumn;
    btnBoletoIndividual: TBitBtn;
    Label6: TLabel;
    cbbEnvioEmail: TJvComboBox;
    btnEnviarEmail: TBitBtn;
    cxgrdbtblvw1CLI_EMAIL: TcxGridDBColumn;
    Label28: TLabel;
    dbedtCARG_RNTRC: TcxDBTextEdit;
    tsProdutos: TTabSheet;
    pnlProdutosCarga: TPanel;
    Panel2: TPanel;
    btnIncluirProduto: TBitBtn;
    btnExcluirProduto: TBitBtn;
    btnVisualizarProduto: TBitBtn;
    btnAlterarProduto: TBitBtn;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxgrdProdutos: TcxGrid;
    cxgrdProdutosDBTableView1: TcxGridDBTableView;
    cxgrdProdutosDBTableView1CARGP_SEQUENCIA: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PRODUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_UNIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_QUANTIDADE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1QTDE_PEDIDO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1FC_QTDE_RESTANTE: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_UNITARIO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_VOLUMES: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_METRAGEM: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_BRUTO: TcxGridDBColumn;
    cxgrdProdutosDBTableView1CARGP_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdProdutosLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFaturarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure cxgrdbtblvwItensFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure btnVisualizarPedidoClick(Sender: TObject);
    procedure btnTransmitirClick(Sender: TObject);
    procedure btnVisualizarNFClick(Sender: TObject);
    procedure btnAlterarNFClick(Sender: TObject);
    procedure pgcCargaChange(Sender: TObject);
    procedure btnStatusClick(Sender: TObject);
    procedure btnConfNFeClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnNFeClick(Sender: TObject);
    procedure btnBoletoClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnDANFEClick(Sender: TObject);
    procedure btnAlterarPedidoClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure cxgrdbtblvw1FocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure dbedtCARG_KM_SAIDAExit(Sender: TObject);
    procedure dbedtCARG_KM_CHEGADAExit(Sender: TObject);
    procedure dbedtCARG_REC_DINHEIROExit(Sender: TObject);
    procedure dbedtCARG_VALOR_PREVExit(Sender: TObject);
    procedure btnCancelarFatClick(Sender: TObject);
    procedure pgcManutencaoChange(Sender: TObject);
    procedure btnBoletoIndividualClick(Sender: TObject);
    procedure btnEnviarEmailClick(Sender: TObject);
    procedure btnVisualizarProdutoClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure btnExcluirProdutoClick(Sender: TObject);
    procedure cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosTransportador();
    procedure CarregarDadosVeiculo();
    procedure AbrirFormularioNF;
    procedure AbrirFormularioPedido();
    procedure AbrirFormularioProduto();
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  FrmManCargaFaturar: TFrmManCargaFaturar;
  vAcaoNF, vAcaoPedido, vAcaoProduto: string;

implementation

{$R *.dfm}

uses UDMCarga, UClassCarga, UClassGlobal, UClassTransportador,
  UClassPedidoVenda, UDMBase, UManPedidoVenda, UManNotaFiscalEmitida,
  UClassNotaFiscalEmitida, UDMNotaFiscalEmitida, ULoadingNFe, UManEmpresa,
  UClassCliente, UClassVeiculo, UClassAuditoria, UManCargaProduto;

procedure TFrmManCargaFaturar.AbrirFormularioNF;
var
  ParametroNotaFiscal: TParametro;
begin
  // Gravar e comitar nota para evitar conflito
  if (DMCarga.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_NOTA_FISCAL.Post;
  // Comitar e fechar Transação
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;

  try
    ParametroNotaFiscal.pInteger01 := DMCarga.fdqryLISTA_NOTA_FISCALNF_ID.AsInteger;
    FrmManNotaFiscalEmitida := TFrmManNotaFiscalEmitida.Create(Self, vAcaoNF, ParametroNotaFiscal);
    FrmManNotaFiscalEmitida.ShowModal;
  finally
    FrmManNotaFiscalEmitida.Release;
  end;
  DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  cxgrdNotasFiscais.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioPedido;
var
  ParametroPedido: TParametro;
begin
  // Gravar e comitar nota para evitar conflito
  if (DMCarga.fdqryLISTA_CARGA_ITEM.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_CARGA_ITEM.Post;
  // Comitar e fechar Transação
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;
  try
    ParametroPedido.pInteger01 := DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger;
    FrmManPedidoVenda := TFrmManPedidoVenda.Create(Self, vAcaoPedido, ParametroPedido);
    FrmManPedidoVenda.ShowModal;
  finally
    FrmManPedidoVenda.Release;
  end;
  //Atualizar itens do pedido
  UClassCarga.AtualizarQueryListaItens(ParametroAbertura);
  UClassCarga.CalcularValorCarga(vAcaoPedido);
  cxgrdItens.SetFocus;
end;

procedure TFrmManCargaFaturar.AbrirFormularioProduto;
var
  vAberturaItem: TParametro;
  registro: TBookmark;
begin
  if (DMCarga.fdqryLISTA_CARGA_PRODUTO.RecordCount = 0) and (vAcaoProduto <> 'I') then
    Exit;
  try
    vAberturaItem.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    vAberturaItem.pInteger02 := DMCarga.fdqryLISTA_CARGA_PRODUTOCARGP_SEQUENCIA.AsInteger;
    FrmManCargaProduto := TFrmManCargaProduto.Create(Self, vAcaoProduto, vAberturaItem);
    FrmManCargaProduto.ShowModal;
  finally
    FrmManCargaProduto.Release;
  end;
  DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh;
  if (vAcaoItem = 'I') then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Last;

  UClassCarga.CalcularValorCarga(Acao);
  cxgrdProdutos.SetFocus;
end;

procedure TFrmManCargaFaturar.AjustarControlesTela(pSituacao: String);
begin
  pnlDados.Enabled := True;
  pnlDadosPrincipais.Enabled := True;
  if (pSituacao = 'SHOW') then
  begin
    cbbEnvioEmail.ItemIndex := TGlobal.GetInstance.iif(DMCarga.fdqryCARGA_CONFIGCARGC_ENVIAR_EMAIL.AsString = 'M', 1, 0);
    grpCabecalho.Enabled   := (Acao <> 'V');
    btnCancelar.Visible := (Acao <> 'V') and (Acao <> 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    pgcCarga.ActivePage := tsPedidosVenda;

    if (Acao = 'F') then
      dbedtCARG_DT_SAIDA.SetFocus; //cxgrdItens.SetFocus

    btnCancelar.Visible  := (Acao = 'R');
    btnConfirmar.Visible := (Acao = 'R');
    btnFechar.Visible    := (Acao <> 'R');

    CarregarDadosTransportador;
    CarregarDadosVeiculo;

    btnFaturar.Enabled       := (Acao = 'F') and (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'G');
    btnCancelarFat.Enabled   := (Acao = 'F') and (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'F');
    btnAlterarPedido.Enabled := (Acao = 'F');
    btnTransmitir.Enabled    := (Acao = 'F');
    btnImprimir.Enabled      := (Acao = 'F');
    btnAlterarNF.Enabled     := (Acao = 'F');
    btnNFe.Visible           := (Acao = 'F');
    btnNFe.Enabled           := (Acao = 'F');
    pnlDadosNFe.Visible      := (Acao = 'F');
    pnlOutrasInformações.Enabled := (Acao <> 'V');
    cxgrdbtblvw1.OptionsData.Editing := (Acao = 'F');

    if (Acao = 'R') then
    begin
      btnConfirmar.Caption := 'Gravar [F12]';
      AjustarControlesTela('ACERTO');
    end;
  end;
  if (pSituacao = 'NFE') then
  begin
    cbbTipoAmbiente.ItemIndex := (TGlobal.GetInstance.EmpnWsAmbiente - 1);
    cbbTipoEmissao.ItemIndex  := (TGlobal.GetInstance.EmpnGeralFormaEmissao - 1);
    edtMotivoContigencia.Text := IfThen(TGlobal.GetInstance.EmpnGeralFormaEmissao > 1, TGlobal.GetInstance.EmpnMotivoCont, '');
    cxgrdNotasFiscais.SetFocus;
    btnTransmitir.Enabled := (imgVerde.Visible);
  end;
  if (pSituacao = 'ACERTO') then
  begin
    pgcCarga.ActivePage := tsOutrasInformacoes;
    UClassCarga.AbrirQueryValoresReceber(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
    if (Acao = 'F') then
    begin
      dbedtCARG_KM_SAIDA.Enabled := (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'F') or (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'E');;
      dbedtCARG_VALOR_PREV.Enabled := (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'F') or (DMCarga.fdqryTB_CARGACARG_STATUS.AsString = 'E');;

      dbedtCARG_DT_CHEGADA.Enabled := False;
      dbedtCARG_KM_CHEGADA.Enabled := False;
      dbedtCARG_REC_DINHEIRO.Enabled := False;
      dbedtCARG_REC_CHEQUE.Enabled := False;
      dbedtCARG_REC_CARTAO.Enabled := False;
      dbedtCARG_VALOR_GASTO.Enabled := False;
      dbmmoCARG_INFORMACOES_ACERTO.Enabled := False;
    end;
    if (Acao <> 'V') and (dbedtCARG_KM_SAIDA.Enabled) then
      dbedtCARG_KM_SAIDA.SetFocus;
  end;
end;

procedure TFrmManCargaFaturar.btnVisualizarNFClick(Sender: TObject);
begin
  inherited;
  vAcaoNF := 'V';
  AbrirFormularioNF;
end;

procedure TFrmManCargaFaturar.btnAlterarNFClick(Sender: TObject);
begin
  inherited;
  vAcaoNF := 'A';
  AbrirFormularioNF;
end;

procedure TFrmManCargaFaturar.btnAlterarPedidoClick(Sender: TObject);
begin
  inherited;
  vAcaoPedido := 'A';
  AbrirFormularioPedido;
end;

procedure TFrmManCargaFaturar.btnAlterarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'A';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.btnBoletoClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.EmitirBoleto(False);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnBoletoIndividualClick(Sender: TObject);
begin
  inherited;
  if (btnBoleto.Enabled) then
  begin
    try
      UClassCarga.EmitirBoleto();
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'R') and (MessageDlg('Deseja cancelar Acerto da Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCarga.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnCancelarFatClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.CancelarFaturamento(DMCarga.fdqryLISTA_CARGA_ITEMCARGI_PEDIDO.AsInteger);
    DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
    DMCarga.fdqryLISTA_CARGA_ITEM.Next;
    cxgrdItens.SetFocus;
    UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'R')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
//    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
//    if ((Acao = 'I')and (MessageDlg('Tem certeza que deseja gravar a Carga?', mtConfirmation, mbYesNo, 0) = mrNo)) then
//        Exit;
    UClassCarga.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnConfNFeClick(Sender: TObject);
var
  vAberturaEmpresa: TParametro;
begin
  inherited;
  vAberturaEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
  try
    FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vAberturaEmpresa);
    FrmManEmpresa.ShowModal;
  finally
    FrmManEmpresa.Release;
  end;
  vComponenteConfigurado := False;
  AjustarControlesTela('NFE');
end;

procedure TFrmManCargaFaturar.btnDANFEClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.VisualizarDANFE;
    cxgrdNotasFiscais.SetFocus;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'N');
    DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryLISTA_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnEnviarEmailClick(Sender: TObject);
begin
  inherited;
  UClassCarga.EnviarEmailNfeSelecionadas;
  UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  UClassCarga.CalcularValorCarga(Acao);
  cxgrdNotasFiscais.SetFocus;
end;

procedure TFrmManCargaFaturar.btnExcluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'E';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.btnFaturarClick(Sender: TObject);
begin
  inherited;
  try
    try
      if (DMCarga.fdqryTB_CARGACARG_DT_SAIDA.AsDateTime < Date) then
      begin
        dbedtCARG_DT_SAIDA.SetFocus;
        raise Exception.Create('Data de saída não pode ser menor que a data atual');
      end;
      UClassCarga.FaturamentoCarga;
    finally
      DMCarga.fdqryLISTA_CARGA_ITEM.Refresh;
    end;
    DMCarga.fdqryLISTA_CARGA_ITEM.Next;
    cxgrdItens.SetFocus;
    UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnImprimirClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.ImprimirNfe;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnIncluirProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'I';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'S');
    DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryLISTA_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManCargaFaturar.btnNFeClick(Sender: TObject);
begin
  inherited;
  vAcaoNF := 'NFE';
  AbrirFormularioNF;
end;

procedure TFrmManCargaFaturar.btnStatusClick(Sender: TObject);
begin
  inherited;
  try
    FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'VERIFICANDO DISPONIBILIDADE SEFAZ', '');
    try
      // Verificar se Conponente esta Configurado
      if not(vComponenteConfigurado) then
        vComponenteConfigurado := UClassNotaFiscalEmitida.ConfigurarComponenteNFE;
      imgVerde.Visible := UClassNotaFiscalEmitida.VerificarStatus;
      imgVermelho.Visible := not(imgVerde.Visible);
      lblStatus.Caption := UpperCase(DMNotaFiscalEmitida.ACBrNFeNota.WebServices.StatusServico.xMotivo);
    finally
      vStatusVerificado := True;
      FrmLoadingNFe.Close;
      FreeAndNil(FrmLoadingNFe);
    end;
    SetForegroundWindow(Handle);
  except
    on E: Exception do
    begin
      imgVermelho.Visible := True;
      imgVerde.Visible := False;
      lblStatus.Caption := 'INATIVO OU INOPERANTE';
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
  AjustarControlesTela('NFE');
end;

procedure TFrmManCargaFaturar.btnTransmitirClick(Sender: TObject);
begin
  inherited;
  UClassCarga.TransmitirNotasFiscais(TGlobal.GetInstance.iif(cbbEnvioEmail.ItemIndex = 1, False, True));
  UClassCarga.AbrirQueryNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger);
  UClassCarga.CalcularValorCarga(Acao);
  cxgrdNotasFiscais.SetFocus;
end;

procedure TFrmManCargaFaturar.btnVisualizarPedidoClick(Sender: TObject);
begin
  inherited;
  vAcaoPedido := 'V';
  AbrirFormularioPedido;
end;

procedure TFrmManCargaFaturar.btnVisualizarProdutoClick(Sender: TObject);
begin
  inherited;
  vAcaoProduto := 'V';
  AbrirFormularioProduto;
end;

procedure TFrmManCargaFaturar.CarregarDadosTransportador;
var
  vTransportador : TTransportador;
begin
  if not(DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger > 0) then
    Exit;
  vTransportador := UClassTransportador.RetornarDadosTransportador(DMCarga.fdqryTB_CARGACARG_TRANSPORTADOR.AsInteger);
  edtNomeTransportador.Text := vTransportador.TranspRSocialNome;
end;

procedure TFrmManCargaFaturar.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  if not(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger > 0) then
    Exit;
  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMCarga.fdqryTB_CARGACARG_VEICULO.AsInteger);
  edtDescricaoVeiculo.Text := vVeiculo.VeiDescricao;
end;

procedure TFrmManCargaFaturar.cxgrdbtblvw1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (Acao = 'F') then
    btnAlterarNF.Enabled   := (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'T') and (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'E') and (DMCarga.fdqryLISTA_NOTA_FISCALNF_STATUS.AsString <> 'C');
  btnDANFE.Enabled := (DMCarga.fdqryLISTA_NOTA_FISCALNFE_CAMINHO_XML.asstring <> EmptyStr);
end;

procedure TFrmManCargaFaturar.cxgrdbtblvwItensFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  inherited;
  if (Acao = 'F') then
  begin
    btnFaturar.Enabled     := (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'G');
    btnCancelarFat.Enabled := (DMCarga.fdqryLISTA_CARGA_ITEMPEV_STATUS.AsString = 'F');
  end;
end;

procedure TFrmManCargaFaturar.cxgrdProdutosDBTableView1FC_QTDE_RESTANTECustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  inherited;
  if ((AViewInfo.GridRecord.Values[cxgrdProdutosDBTableView1FC_QTDE_RESTANTE.Index]) > 0) then
  begin
    ACanvas.Canvas.Font.Color := clBlack;
    ACanvas.Canvas.Font.Style := [fsBold];
    ACanvas.Canvas.Brush.Color := $009F9FFF;
  end
end;

procedure TFrmManCargaFaturar.dbedtCARG_KM_CHEGADAExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
  DMCarga.fdqryTB_CARGA.Edit;
  UClassCarga.CalcularValorCarga(Acao);
end;

procedure TFrmManCargaFaturar.dbedtCARG_KM_SAIDAExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
  DMCarga.fdqryTB_CARGA.Edit;
  UClassCarga.CalcularValorCarga(Acao);
end;

procedure TFrmManCargaFaturar.dbedtCARG_REC_DINHEIROExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
end;

procedure TFrmManCargaFaturar.dbedtCARG_VALOR_PREVExit(Sender: TObject);
begin
  inherited;
  DMCarga.fdqryTB_CARGA.Refresh;
end;

procedure TFrmManCargaFaturar.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsDadosPrincipais) then
  begin
    if (pgcCarga.ActivePage = tsPedidosVenda) then
    begin
      if (Key = VK_F9) and (btnFaturar.Enabled) then
        btnFaturar.Click
      else
      if (Key = VK_F11) and (btnCancelarFat.Enabled) then
        btnCancelarFat.Click
      else
      if (Key = VK_F4) and (btnVisualizarPedido.Enabled) then
        btnVisualizarPedido.Click
      else
      if (Key = VK_F3) and (btnAlterarPedido.Enabled) then
        btnAlterarPedido.Click
      else
      if (Key = VK_F5) and (btnBoleto.Enabled) then
        btnBoletoIndividual.Click
      else
      if (Key = VK_F8) and (btnBoleto.Enabled) then
        btnBoleto.Click;
    end
    else
    if (pgcCarga.ActivePage = tsNotasFiscais) then
    begin
      if (Key = VK_F9) and (btnTransmitir.Enabled) then
        btnTransmitir.Click
      else
      if (Key = VK_F8) and (btnImprimir.Enabled) then
        btnImprimir.Click
      else
      if (Key = VK_F5) and (btnDANFE.Enabled) then
        btnDANFE.Click
      else
      if (Key = VK_F4) and (btnVisualizarNF.Enabled) then
        btnVisualizarNF.Click
      else
      if (Key = VK_F3) and (btnAlterarNF.Enabled) then
        btnAlterarNF.Click
      else
      if (Key = VK_F7) and (btnNFe.Enabled) then
        btnNFe.Click;
    end;
  end;
end;

procedure TFrmManCargaFaturar.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCarga.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMCarga.fdqryTB_CARGACARG_ID.AsInteger;
    AjustarControlesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCarga.fdqryTB_CARGA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManCargaFaturar.pgcCargaChange(Sender: TObject);
begin
  inherited;
  // Gravar e comitar nota para evitar conflito
  if (DMCarga.fdqryLISTA_NOTA_FISCAL.State in [dsEdit, dsInsert]) then
    DMCarga.fdqryLISTA_NOTA_FISCAL.Post;
  // Comitar
  if (DMCarga.fdtrnsCarga.Active) then
    DMCarga.fdtrnsCarga.CommitRetaining;
  // Comitar e fechar Transação
  if (DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Active) then
    DMNotaFiscalEmitida.fdtrnsNotaFiscalEmitida.Commit;

  if (pgcCarga.ActivePage = tsNotasFiscais) then
  begin
    if (Acao <> 'F') then
      Exit;
    btnStatusClick(nil);
    UClassCarga.AlterarSelecaoNotasFiscais(DMCarga.fdqryTB_CARGACARG_ID.AsInteger, 'N');
    DMCarga.fdqryLISTA_NOTA_FISCAL.Refresh;
    UClassCarga.CalcularValorCarga(Acao);
    AjustarControlesTela('NFE')
  end
  else
  if (pgcCarga.ActivePage = tsOutrasInformacoes) then
    AjustarControlesTela('ACERTO')
  else
  if (pgcCarga.ActivePage = tsProdutos) then
    DMCarga.fdqryLISTA_CARGA_PRODUTO.Refresh
end;

procedure TFrmManCargaFaturar.pgcManutencaoChange(Sender: TObject);
begin
  inherited;
  if (pgcManutencao.ActivePage = tsAuditoria) then
  begin
    // Abrir Query Auditoria
    UClassAuditoria.AbrirQueryAuditoriaRegistro('TB_CARGA', DMCarga.fdqryLISTA_CARGACARG_ID.AsString, DMCarga.fdtrnsCarga);
  end
end;

function TFrmManCargaFaturar.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(dbedtCARG_DT_CHEGADA.Date > 0) then
  begin
    mensagem := ' O campo obrigatório DATA DE CHEGADA está em branco! - VERIFIQUE';
    pgcManutencao.ActivePage := tsOutrasInformacoes;
    dbedtCARG_DT_CHEGADA.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
