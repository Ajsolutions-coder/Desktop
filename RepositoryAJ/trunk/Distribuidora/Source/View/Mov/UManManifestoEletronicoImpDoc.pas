unit UManManifestoEletronicoImpDoc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxCheckBox, cxImageComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus,
  dxBarBuiltInMenu, dxDateRanges, dxScrollbarAnnotations, cxPC, cxButtons;

type
  TFrmManManifestoEletronicoImpDoc = class(TFrmManPadrao)
    pnlTitulo: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtDataInicialNFe: TJvDateEdit;
    edtDataFinalNFe: TJvDateEdit;
    btnFiltrarNFe: TBitBtn;
    edtCargaNFe: TcxTextEdit;
    edtNrNotaFiscal: TcxTextEdit;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEST_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    tsCTe: TTabSheet;
    Panel1: TPanel;
    cxgrdCte: TcxGrid;
    cxgrdbtblvwCte: TcxGridDBTableView;
    cxgrdCadastroDBTableView1CTE_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TIPO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MODALIDADE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_REMETENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REM_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESTINATARIO: TcxGridDBColumn;
    cxGridDBColumn1: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_IND_TOMADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TOMARDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_IND_LOTACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_TIPO_SERV: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_EMIT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CARGA_ORDEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_ORIG: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CIDADE_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_MUN_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_CIDADE_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_UF_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RETIRA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_DESC_NAT_OP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_EXPEDIDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RECEBEDOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VALOR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_EMITIR_RECEBER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_VEICULO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_RNTRC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_OBSERVACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_BC: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_ORIGEM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_RED_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CRED_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_CRED_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_BC_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_ALIQ_INTER: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_PARTILHA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_ICMS_VALOR_DIFAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FCP_ALIQ: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FCP_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_PROD_PRED: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_OUT_CAT: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_COD_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CTE_FORMA_EMISSAO: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1DEST_CID_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1DEST_EST_SIGLA: TcxGridDBColumn;
    Panel2: TPanel;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    GroupBox1: TGroupBox;
    edtDtInicialCTe: TJvDateEdit;
    edtDtFinalCte: TJvDateEdit;
    btnFiltrarCte: TBitBtn;
    edtCargaCTe: TcxTextEdit;
    edtNumeroCTe: TcxTextEdit;
    btnDesmarcarCTe: TBitBtn;
    btnMarcarCTe: TBitBtn;
    procedure btnFiltrarNFeClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarCteClick(Sender: TObject);
    procedure btnMarcarCTeClick(Sender: TObject);
    procedure btnDesmarcarCTeClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    procedure PreencherFiltros(pTipo: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManManifestoEletronicoImpDoc: TFrmManManifestoEletronicoImpDoc;
  vDataInicial, vDataFinal: TDate;
  vEmpresa, vCarga, vPedido, vNotaFiscal: String;
implementation

{$R *.dfm}

uses UDMManifestoEletronico, UClassGlobal, UClassManifestoEletronico,
  UClassNotaFiscalEmitida, UClassConhecimentoTransp;

{ TFrmManManifestoEletronicoImpDoc }

procedure TFrmManManifestoEletronicoImpDoc.AjustarControleTela(
  pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    tsCTe.TabVisible := (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger = 1);
    tsCTe.Visible    := (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger = 1);

    tsDadosPrincipais.TabVisible := (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger <> 1);
    tsDadosPrincipais.Visible := (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger <> 1);

    if (DMManifestoEletronico.fdqryTB_MANIFESTOMAN_TIPO_EMITENTE.AsInteger = 1) then
      edtCargaCTe.SetFocus
    else
      edtCargaNFe.SetFocus;
  end;
end;

procedure TFrmManManifestoEletronicoImpDoc.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManManifestoEletronicoImpDoc.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    if (pgcManutencao.ActivePage.Name = 'tsDadosPrincipais') then
      UClassManifestoEletronico.ImportarNotasFiscais
    else
    if (pgcManutencao.ActivePage.Name = 'tsCTe') then
      UClassManifestoEletronico.ImportarCTes;

    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoImpDoc.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassManifestoEletronico.AlterarSelecaoNotasFiscais('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmManManifestoEletronicoImpDoc.btnDesmarcarCTeClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassManifestoEletronico.AlterarSelecaoCTes('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmManManifestoEletronicoImpDoc.btnFiltrarCteClick(Sender: TObject);
begin
  inherited;
  try
    if (DMManifestoEletronico.fdqrySEL_CONHECIMENTO_TRANSP.Active) then
      UClassConhecimentoTransp.DesmarcarTodosCTes(DMManifestoEletronico.fdtrnsManifesto);

    PreencherFiltros('CTE');

    if not(vDataFinal > 0) then
    begin
      edtDtInicialCTe.SetFocus;
      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
    end;

    if (vDataFinal < vDataInicial) then
    begin
      edtDtFinalCte.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Emissão Inicial - VERIFIQUE!!!');
    end;

    UClassManifestoEletronico.AbrirQuerySelCte(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsString, vCarga, vNotaFiscal, vDataInicial, vDataFinal);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoImpDoc.btnFiltrarNFeClick(Sender: TObject);
begin
  inherited;
  try
    if (DMManifestoEletronico.fdqrySEL_NOTA_FISCAL.Active) then
      UClassNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMManifestoEletronico.fdtrnsManifesto);

    PreencherFiltros('NFE');

    if not(vDataFinal > 0) then
    begin
      edtDataInicialNFe.SetFocus;
      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
    end;

    if (vDataFinal < vDataInicial) then
    begin
      edtDataInicialNFe.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Emissão Inicial - VERIFIQUE!!!');
    end;

    UClassManifestoEletronico.AbrirQuerySelNotas(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsString, vCarga, vNotaFiscal, vDataInicial, vDataFinal);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoImpDoc.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassManifestoEletronico.AlterarSelecaoNotasFiscais('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmManManifestoEletronicoImpDoc.btnMarcarCTeClick(Sender: TObject);
begin
  inherited;
  try
    UClassManifestoEletronico.AlterarSelecaoCTes('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end
end;

procedure TFrmManManifestoEletronicoImpDoc.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNotaFiscalEmitida.DesmarcarTodosNotasFiscais(DMManifestoEletronico.fdtrnsManifesto);
  UClassConhecimentoTransp.DesmarcarTodosCTes(DMManifestoEletronico.fdtrnsManifesto);
  UClassManifestoEletronico.FecharQuerySelNotas;
  UClassManifestoEletronico.FecharQuerySelCte;
end;

procedure TFrmManManifestoEletronicoImpDoc.FormKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = vk_F1) then
  begin
    if (pgcManutencao.ActivePage.Name = 'tsDadosPrincipais') then
      btnFiltrarNFe.Click
    else
    if (pgcManutencao.ActivePage.Name = 'tsCTe') then
      btnFiltrarCte.Click;
  end;
end;

procedure TFrmManManifestoEletronicoImpDoc.FormShow(Sender: TObject);
begin
  inherited;
  edtDataInicialNFe.Date := getDate;
  edtDataFinalNFe.Date   := getDate;
  edtDtInicialCTe.Date   := getDate;
  edtDtFinalCte.Date     := getDate;
  AjustarControleTela('SHOW');
end;

procedure TFrmManManifestoEletronicoImpDoc.PreencherFiltros(pTipo: string);
begin
  if (pTipo = 'NFE') then
  begin
    vCarga       := edtCargaNFe.Text;
    vNotaFiscal  := edtNrNotaFiscal.Text;
    vDataInicial := edtDataInicialNFe.Date;
    vDataFinal   := edtDataFinalNFe.Date;
  end
  else
  if (pTipo = 'CTE') then
  begin
    vCarga       := edtCargacte.Text;
    vNotaFiscal  := edtNumeroCTe.Text;
    vDataInicial := edtDtInicialCTe.Date;
    vDataFinal   := edtDtFinalCte.Date;
  end;
end;

function TFrmManManifestoEletronicoImpDoc.ValidarCampos(
  var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
