unit UFrmOrcamentoPesquisaCliente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls,
  Vcl.ExtCtrls, dxSkinsForm, Vcl.ImgList, cxImageComboBox, dxGDIPlusClasses,
  Vcl.Buttons, cxContainer, cxTextEdit, cxMemo, cxDBEdit, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  UClassCliente, System.IniFiles, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxDateRanges,
  dxScrollbarAnnotations, dxCore, dxUIAClasses, dxSkinWXI, cxGroupBox,
  cxRadioGroup;

type
  TFrmOrcamentoPesquisaCliente = class(TForm)
    pnlPesquisa: TPanel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    pnlControles: TPanel;
    btnSair: TBitBtn;
    pnlPesquisaCliente: TPanel;
    pnlDadosCliente: TPanel;
    grpDadosCliente: TGroupBox;
    lbl25: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl26: TLabel;
    lbl2: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxdbmCLI_OBSERVACAO: TcxDBMemo;
    dbedtCLI_FANTASIA_APELIDO: TcxDBTextEdit;
    dbedtCLI_CNPJ_CPF: TcxDBTextEdit;
    dbedtCLI_IE_RG: TcxDBTextEdit;
    dbedtCLI_ENDERECO: TcxDBTextEdit;
    dbedtCLI_NUMERO: TcxDBTextEdit;
    dbedtCLI_BAIRRO: TcxDBTextEdit;
    dbedtCID_NOME: TcxDBTextEdit;
    dbedtEST_SIGLA: TcxDBTextEdit;
    dbedtCLI_CEP: TcxDBTextEdit;
    dbedtCLI_TELEFONE: TcxDBTextEdit;
    dbedtCLI_CELULAR: TcxDBTextEdit;
    dbedtCLI_COMPRADOR_AUTORIZADO_1: TcxDBTextEdit;
    dbedtCLI_COMPRADOR_AUTORIZADO_2: TcxDBTextEdit;
    cxgrdClientes: TcxGrid;
    cxgrdbtblvwGrid1DBTableView1: TcxGridDBTableView;
    cxgrdbclmnGrid1DBTableView1CLI_ID: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1CLI_RSOCIAL_NOME: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1CLI_CNPJ_CPF: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1CLI_IE_RG: TcxGridDBColumn;
    cxgrdbclmnGrid1DBTableView1CLI_CIDADE: TcxGridDBColumn;
    cxgrdlvlGrid1Level1: TcxGridLevel;
    btnIncluirCliente: TBitBtn;
    cxgrdbtblvwGrid1DBTableView1EST_SIGLA: TcxGridDBColumn;
    gridItensDBTableViewGrid1DBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn;
    gridItensDBTableViewGrid1DBTableView1VALOR_VENCIDO: TcxGridDBColumn;
    gridItensDBTableViewGrid1DBTableView1DEBITO_CLIENTE: TcxGridDBColumn;
    mmoAlerta: TcxMemo;
    Label2: TLabel;
    tmrPesquisa: TTimer;
    cxgrdbclmnGrid1DBTableView1VEI_PLACA: TcxGridDBColumn;
    dbedtCLI_CEP1: TcxDBTextEdit;
    lbl311: TLabel;
    Label7: TLabel;
    dbedtVDR_FANTASIA_APELIDO: TcxDBTextEdit;
    pnl1: TPanel;
    edtFiltro: TEdit;
    cxrdgrpTipo: TcxRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure cxgrdbtblvwGrid1DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure tmrPesquisaTimer(Sender: TObject);
    procedure edtFiltroChange(Sender: TObject);
    procedure cxgrdClientesEnter(Sender: TObject);
    procedure edtQtdeChange(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    FFocoInicialAplicado: Boolean;
    function VerificarMsgAlerta(): Boolean;
    procedure GravarIni();
    procedure CarregarConfiguracaoIni();

  public
    { Public declarations }
  end;

var
  FrmOrcamentoPesquisaCliente: TFrmOrcamentoPesquisaCliente;
  vPodeFechar, vPrimeiraConsula: Boolean;
  vTipoConsulta: Integer;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UManCliente, UClassGlobal, UDMBase;

procedure TFrmOrcamentoPesquisaCliente.btnIncluirClienteClick(Sender: TObject);
var
  vAberturaCliente: TParametro;
begin
  inherited;
  vAberturaCliente.pInteger01 := 0;
  try
    FrmManCliente := TFrmManCliente.Create(Self, 'I', vAberturaCliente);
    FrmManCliente.ShowModal;
  finally
    FreeAndNil(FrmManCliente);
  end;
  DMOrcamento.fdqryPESQUISA_CLIENTE.Refresh;
end;

procedure TFrmOrcamentoPesquisaCliente.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoPesquisaCliente.CarregarConfiguracaoIni;
var
  vArquivoINI: TIniFile;
  vCaminhoINI: string;
begin
  vCaminhoINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraORC.Ini';

  if not FileExists(vCaminhoINI) then
    Exit;

  vArquivoINI := TIniFile.Create(vCaminhoINI);
  try
    vTipoConsulta := vArquivoINI.ReadInteger ('ECF','Tipo_Consulta_Cliente', vTipoConsulta);
  finally
    FreeAndNil(vArquivoINI);
    cxrdgrpTipo.ItemIndex := vTipoConsulta;
  end;
end;

procedure TFrmOrcamentoPesquisaCliente.cxgrdbtblvwGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if (AViewInfo.GridRecord.Values[gridItensDBTableViewGrid1DBTableView1VALOR_VENCIDO.Index] > 0) then
    ACanvas.Canvas.Font.Color := $000000B9
  else
  if (AViewInfo.GridRecord.Values[gridItensDBTableViewGrid1DBTableView1CLI_LIMITE_CREDITO.Index] < AViewInfo.GridRecord.Values[gridItensDBTableViewGrid1DBTableView1DEBITO_CLIENTE.Index]) then
    ACanvas.Canvas.Font.Color := $000080FF;
end;

procedure TFrmOrcamentoPesquisaCliente.cxgrdbtblvwGrid1DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  mmoAlerta.Lines := UClassCliente.MensagemAlertaFinanceiro(DMOrcamento.fdqryPESQUISA_CLIENTECLI_ID.AsInteger);
end;

procedure TFrmOrcamentoPesquisaCliente.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if ((Key = VK_RETURN) and (btnSair.Enabled = True)) then
  begin
    if VerificarMsgAlerta then
      Exit;
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
  // Aborto o cancelamento
  if ((Key = VK_ESCAPE) and (btnSair.Enabled = True)) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F8) then
    GravarIni;
end;

procedure TFrmOrcamentoPesquisaCliente.cxgrdClientesEnter(Sender: TObject);
begin
  if not (DMOrcamento.fdqryPESQUISA_CLIENTE.RecordCount > 0) then
  begin
    if edtFiltro.CanFocus then
      edtFiltro.SetFocus;
  end;
end;

procedure TFrmOrcamentoPesquisaCliente.edtFiltroChange(Sender: TObject);
var
  vQtde: Currency;
begin
//  if (DMOrcamento.fdqryTB_ECFECF_TIPO_CONSULTA.AsString <> 'S') then
//  begin
//    if (vPrimeiraConsula = True) and (edtFiltro.Text <> EmptyStr)  then
//    begin
//       UClassOrcamento.AbrirQueryPesquisaCliente(True);
//       vPrimeiraConsula := False;
//    end
//  end;
end;

procedure TFrmOrcamentoPesquisaCliente.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
//    if (DMOrcamento.fdqryTB_ECFECF_TIPO_CONSULTA.AsString <> 'S') then
//    begin
//      if (vPrimeiraConsula = True) and (edtFiltro.Text <> EmptyStr)  then
//      begin
//         UClassOrcamento.AbrirQueryPesquisaCliente(True);
//         vPrimeiraConsula := False;
//      end;
//    end;
    if (DMOrcamento.fdqryPESQUISA_CLIENTE.RecordCount > 0) then
    begin
      if cxgrdClientes.CanFocus then
        cxgrdClientes.SetFocus;
    end;
  end
  else
  if ((Key = VK_ESCAPE) and (btnSair.Enabled = True)) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end
  else
  if (Key = VK_F8) then
    GravarIni;
end;

procedure TFrmOrcamentoPesquisaCliente.edtQtdeChange(Sender: TObject);
begin
  GravarIni;
end;

function TFrmOrcamentoPesquisaCliente.VerificarMsgAlerta: Boolean;
var
  vMsgAlerta: string;
begin
   // Verificar Mensagem de alerta
  if trim(mmoAlerta.Lines.Text) <> EmptyStr then
  begin
    if (MessageDlg('O Cliente possui pendências financeiras. ' + sLineBreak + 'Tem certeza que deseja escolher o cliente?', mtConfirmation, mbYesNo, 0) <> mrYes) then
    begin
      Result := True;
      exit;
    end;
  end;
  Result := False;
end;

procedure TFrmOrcamentoPesquisaCliente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  tmrPesquisa.Enabled := False;
end;

procedure TFrmOrcamentoPesquisaCliente.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmOrcamentoPesquisaCliente.FormShow(Sender: TObject);
begin
  vPodeFechar := False;
  vPrimeiraConsula := True;
  FFocoInicialAplicado := False;

  //Self.WindowState := wsMaximized;

  edtFiltro.Clear;
  CarregarConfiguracaoIni;

  tmrPesquisa.Enabled := True;
  DMOrcamento.fdqryPESQUISA_CLIENTE.Filtered := False;
end;

procedure TFrmOrcamentoPesquisaCliente.FormActivate(Sender: TObject);
begin
  if FFocoInicialAplicado then
    Exit;

  FFocoInicialAplicado := True;

  if edtFiltro.CanFocus then
    edtFiltro.SetFocus;
end;

procedure TFrmOrcamentoPesquisaCliente.GravarIni;
Var
  ArqINI: String ;
  INI : TIniFile ;
begin
  if not DirectoryExists(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj) then
    MkDir(ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj);

  ArqINI := ExtractFilePath(Application.ExeName) + 'ECF\' + TGlobal.GetInstance.EmpCnpj + '\ConfiguraNFCe.Ini';

  if (vTipoConsulta = 0) then
    vTipoConsulta := 1
  else
    vTipoConsulta := 0;

  INI := TIniFile.Create(ArqINI);
  try
     INI.WriteInteger('ECF','Tipo_Consulta_Cliente', vTipoConsulta);
  finally
     INI.Free ;
  end ;
  CarregarConfiguracaoIni;
end;

procedure TFrmOrcamentoPesquisaCliente.tmrPesquisaTimer(Sender: TObject);
begin
  try
    if (vPrimeiraConsula = True) then
    begin
      vPrimeiraConsula := False;
      UClassOrcamento.AbrirQueryPesquisaCliente(True);
    end
    else
    begin
      if not(Trim(edtFiltro.Text) = EmptyStr) then
        UClassOrcamento.PesquisarCliente(Trim(edtFiltro.Text),
                                         vTipoConsulta);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
