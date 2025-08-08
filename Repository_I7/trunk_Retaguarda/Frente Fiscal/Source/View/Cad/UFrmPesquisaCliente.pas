unit UFrmPesquisaCliente;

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
  cxLookAndFeelPainters, cxStyles, dxSkinscxPCPainter,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls, dxSkinsForm,
  cxImageComboBox, dxGDIPlusClasses, Vcl.Buttons, cxContainer, cxTextEdit, cxMemo,
  cxDBEdit, UClassGlobal, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxCustomData, cxFilter,
  cxData;

type
  TfrmPesquisaCliente = class(TForm)
    pnlPesquisa: TPanel;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    dxskncntrlr1: TdxSkinController;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    edtFiltro: TEdit;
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
    Label2: TLabel;
    Label6: TLabel;
    cxgrdbtblvwGrid1DBTableView1VALOR_VENCIDO: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1CLI_LIMITE_CREDITO: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1DEBITO_CLIENTE: TcxGridDBColumn;
    cxgrdbtblvwGrid1DBTableView1EST_SIGLA: TcxGridDBColumn;
    tmrPesquisa: TTimer;
    dbedtCLI_ESP_PERCENTUAL_DESCONTO: TcxDBTextEdit;
    lbl1: TLabel;
    procedure edtFiltroChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure edtFiltroKeyPress(Sender: TObject; var Key: Char);
    procedure cxgrdbtblvwGrid1DBTableView1CustomDrawCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
    procedure tmrPesquisaTimer(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPesquisaCliente: TfrmPesquisaCliente;
  vPodeFechar: Boolean;
  vAbertura: TParametro;
  vTempo: integer;

implementation

{$R *.dfm}

uses UClassCupomFiscal, UDMCupomFiscal, UClassConfiguracao;

procedure TfrmPesquisaCliente.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TfrmPesquisaCliente.cxgrdbtblvwGrid1DBTableView1CustomDrawCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableDataCellViewInfo; var ADone: Boolean);
begin
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwGrid1DBTableView1VALOR_VENCIDO.Index] > 0) then
    ACanvas.Canvas.Font.Color := $000000B9
  else
  if (AViewInfo.GridRecord.Values[cxgrdbtblvwGrid1DBTableView1CLI_LIMITE_CREDITO.Index] < AViewInfo.GridRecord.Values[cxgrdbtblvwGrid1DBTableView1DEBITO_CLIENTE.Index]) then
    ACanvas.Canvas.Font.Color := $000080FF;
end;

procedure TfrmPesquisaCliente.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura,  true);
    Exit;
  end;
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    ModalResult := mrOk;
    vPodeFechar := True;
  end
  else
  // Aborto o cancelamento
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TfrmPesquisaCliente.edtFiltroChange(Sender: TObject);
begin
  if (Length(edtFiltro.Text) >= 3) then
    tmrPesquisa.Enabled := True
  else
  if (Pos(edtFiltro.Text, '0|1|2|3|4|5|6|7|8|9') = 1) then
    tmrPesquisa.Enabled := True;
  vTempo := 0;
end;

procedure TfrmPesquisaCliente.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  //Tecla [CTRL+F12] - Menu Fiscal
  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
  begin
    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
    Exit;
  end;
  // Confirmo o cancelamento
  if (Key = VK_RETURN) then
  begin
    cxgrdClientes.SetFocus;
  end
  else
  if (Key = VK_ESCAPE) then
  begin
    ModalResult := mrCancel;
    vPodeFechar := True;
  end;
end;

procedure TfrmPesquisaCliente.edtFiltroKeyPress(Sender: TObject; var Key: Char);
begin
  if (TGlobal.GetInstance.VerificarCaracterEspecial(key)) then
    key := #0;
end;

procedure TfrmPesquisaCliente.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TfrmPesquisaCliente.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    key := #0;
end;

procedure TfrmPesquisaCliente.FormShow(Sender: TObject);
begin
  cxgrdbtblvwGrid1DBTableView1.DataController.DataModeController.GridMode := True;
  edtFiltro.Clear;
  edtFiltro.SetFocus;
  tmrPesquisa.Enabled := False;
  vPodeFechar := False;

  if (TConfiguracaoECF.GetInstance.ECFAbrirConsultaComDados = 'S') then
    UClassCupomFiscal.AbrirQueryPesquisaCliente;
end;

procedure TfrmPesquisaCliente.tmrPesquisaTimer(Sender: TObject);
begin
  vTempo := vTempo + 1;
  if (vTempo = 1) then
  begin
    try
      // Pesquiso o produto
      UClassCupomFiscal.PesquisarCliente(Trim(edtFiltro.Text));
      tmrPesquisa.Enabled := False;
      if (DMCupomFiscal.fdqryPESQUISA_CLIENTE.RecordCount = 0) then
        edtFiltro.SetFocus;
    except
      on E : Exception do
      begin
        MessageDlg(E.Message, mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

end.
