unit UManManifestoEletronicoDescarga;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmManManifestoEletronicoDescarga = class(TFrmManPadrao)
    Label4: TLabel;
    Label5: TLabel;
    dbcbbMED_CIDADE: TcxDBLookupComboBox;
    dbedtMED_UF: TcxDBTextEdit;
    lbl1: TLabel;
    dbedtMED_SEQUENCIA: TcxDBTextEdit;
    Label1: TLabel;
    dbedtMED_COD_MUNICIPIO: TcxDBTextEdit;
    grpDocumentos: TGroupBox;
    Panel1: TPanel;
    Label2: TLabel;
    btnIncluir: TBitBtn;
    btnExcluir: TBitBtn;
    cbbTipoDoc: TJvComboBox;
    cxgrdDocumentos: TcxGrid;
    cxgrdbtblvw2: TcxGridDBTableView;
    cxgrdlvl2: TcxGridLevel;
    Label3: TLabel;
    edtPeso: TJvCalcEdit;
    Label6: TLabel;
    Label7: TLabel;
    edtValor: TJvCalcEdit;
    Label8: TLabel;
    cxgrdbtblvw2MED_NUMERO: TcxGridDBColumn;
    cxgrdbtblvw2MED_TIPO_DOC: TcxGridDBColumn;
    cxgrdbtblvw2MED_CHAVE_ACESSO: TcxGridDBColumn;
    cxgrdbtblvw2MED_VALOR_NOTA: TcxGridDBColumn;
    cxgrdbtblvw2MED_PESO_BRUTO: TcxGridDBColumn;
    edtNumero: TcxTextEdit;
    mskChaveAcesso: TcxMaskEdit;
    procedure btnIncluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbMED_CIDADEExit(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosCidade();
  public
    { Public declarations }
  end;

var
  FrmManManifestoEletronicoDescarga: TFrmManManifestoEletronicoDescarga;

implementation

{$R *.dfm}

uses UDMManifestoEletronico, UClassManifestoEletronico, UClassGlobal,
  UClassCidade, UDMCidade;


procedure TFrmManManifestoEletronicoDescarga.AjustarControlesTela(
  pSituacao: string);
begin

end;

procedure TFrmManManifestoEletronicoDescarga.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Manifesto de Transporte?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassManifestoEletronico.FinalizarDescarga('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoDescarga.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Cidade de Descarregamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassManifestoEletronico.FinalizarDescarga('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoDescarga.btnExcluirClick(Sender: TObject);
begin
  inherited;
  try
    UClassManifestoEletronico.ExcluirDocumentos(DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_MANIFESTO.AsInteger,
                                                DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_DESCARGA.AsInteger,
                                                DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOCMED_SEQUENCIA.AsInteger);

    DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoDescarga.btnIncluirClick(Sender: TObject);
var
  vTipo: String;
begin
  inherited;
  try
    case cbbTipoDoc.ItemIndex of
      0: vTipo := 'NFE';
      1: vTipo := 'CTE';
      2: vTipo := 'MDFE';
    end;
    if (UClassManifestoEletronico.VerificaSeExisteDocumento(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger, Tglobal.GetInstance.RemoveMascara(mskChaveAcesso.Text))) then
      raise Exception.Create('Documento já informado no Manifesto - VERIFIQUE ');

    UClassManifestoEletronico.IncluirDocumentos(DMManifestoEletronico.fdqryTB_MANIFESTOMAN_ID.AsInteger,
                                                DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_SEQUENCIA.AsInteger,
                                                StrToInt(edtNumero.Text), vTipo, Tglobal.GetInstance.RemoveMascara(mskChaveAcesso.Text), edtValor.Value, edtPeso.Value);

    edtNumero.Clear;
    edtPeso.Clear;
    edtValor.Clear;
    mskChaveAcesso.Clear;

    DMManifestoEletronico.fdqryLISTA_MANIFESTO_DESC_DOC.Refresh;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoDescarga.CarregarDadosCidade;
var
  vCidade: TCidade;
begin
  if (not (DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE.AsInteger > 0)) then
    exit;
  vCidade := UClassCidade.RetornarDadosCidade(DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE.AsInteger, EmptyStr);
  try
    if ((Acao = 'I') or (Acao = 'A')) then
    begin
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_UF.AsString := vCidade.CidUF;
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_COD_MUNICIPIO.AsString := vCidade.CidCodMunicipio;
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE_NOME.AsString := vCidade.CidNome;
    end;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE.Clear;
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_UF.Clear;
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE_NOME.Clear;
      DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_COD_MUNICIPIO.Clear;
      dbcbbMED_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManManifestoEletronicoDescarga.dbcbbMED_CIDADEExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManManifestoEletronicoDescarga.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMCidade.fdqryPESQUISA_CIDADE.Close;
end;

procedure TFrmManManifestoEletronicoDescarga.FormShow(Sender: TObject);
begin
  inherited;
  DMCidade.fdqryPESQUISA_CIDADE.Open();
  try
    UClassManifestoEletronico.IniciarDescarga(Acao, ParametroAbertura);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGA), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManManifestoEletronicoDescarga.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CIDADE', DMManifestoEletronico.fdqryTB_MANIFESTO_ELET_DESCARGAMED_CIDADE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbMED_CIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
