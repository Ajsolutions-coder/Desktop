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
  Vcl.Buttons, cxContainer, cxTextEdit, cxMemo, cxDBEdit;

type
  TFrmOrcamentoPesquisaCliente = class(TForm)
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
    btnIncluirCliente: TBitBtn;
    cxgrdbtblvwGrid1DBTableView1EST_SIGLA: TcxGridDBColumn;
    procedure edtFiltroChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxgrdbtblvwGrid1DBTableView1KeyDown(Sender: TObject;
      var Key: Word; Shift: TShiftState);
    procedure edtFiltroKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure btnSairClick(Sender: TObject);
    procedure btnIncluirClienteClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmOrcamentoPesquisaCliente: TFrmOrcamentoPesquisaCliente;
  vPodeFechar: Boolean;

implementation

{$R *.dfm}

uses UDMOrcamento, UClassOrcamento, UManCliente, UClassGlobal;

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
    FrmManCliente.Release;
  end;
  DMOrcamento.fdqryPESQUISA_CLIENTE.Refresh;

end;

procedure TFrmOrcamentoPesquisaCliente.btnSairClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  vPodeFechar := True;
end;

procedure TFrmOrcamentoPesquisaCliente.cxgrdbtblvwGrid1DBTableView1KeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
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

procedure TFrmOrcamentoPesquisaCliente.edtFiltroChange(Sender: TObject);
begin
  try
    // Pesquiso o cliente
    UClassOrcamento.PesquisarCliente(Trim(edtFiltro.Text));
  except
    on E : Exception do
    begin
      MessageDlg(E.Message, mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmOrcamentoPesquisaCliente.edtFiltroKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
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

procedure TFrmOrcamentoPesquisaCliente.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := vPodeFechar;
end;

procedure TFrmOrcamentoPesquisaCliente.FormShow(Sender: TObject);
begin
  Self.Height := 734;
  Self.Width := 1030;
  vPodeFechar := False;
  edtFiltro.Clear;
  edtFiltro.SetFocus;
end;

end.
