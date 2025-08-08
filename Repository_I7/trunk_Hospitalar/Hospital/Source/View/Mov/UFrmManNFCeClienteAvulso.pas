unit UFrmManNFCeClienteAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, Vcl.Mask, JvExMask,
  JvToolEdit, cxTextEdit, UClassCliente, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TFrmManNFCeClienteAvulso = class(TFrmManPadrao)
    lbl3: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    lbl25: TLabel;
    dbedtNF_AVULSO_RAZAO: TcxDBTextEdit;
    lbl23: TLabel;
    dbedtNF_AVULSO_CNPJ_CPF: TcxDBTextEdit;
    lbl24: TLabel;
    dbedtNF_AVULSO_IE_CI: TcxDBTextEdit;
    dbedtNF_AVULSO_ENDERECO: TcxDBTextEdit;
    lbl26: TLabel;
    dbedtNF_AVULSO_NUMERO: TcxDBTextEdit;
    Label1: TLabel;
    dbedtNF_AVULSO_TELEFONE: TcxDBTextEdit;
    lbl1: TLabel;
    dbedtNF_AVULSO_BAIRRO: TcxDBTextEdit;
    lbl28: TLabel;
    lbl29: TLabel;
    dbcbbNF_AVULSO_COD_CIDADE: TcxDBLookupComboBox;
    dbedtNF_AVULSO_ESTADO: TcxDBTextEdit;
    lbl30: TLabel;
    dbedtNF_AVULSO_CEP: TcxDBTextEdit;
    lbl31: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbcbbNF_AVULSO_COD_CIDADEExit(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
    procedure CarregarDadosCidade();
  public
    { Public declarations }
    var
      vCliente: TCliente;
  end;

var
  FrmManNFCeClienteAvulso: TFrmManNFCeClienteAvulso;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMNotaFiscalEmitida, UDMCliente, UClassNotaFiscalEmitida, UClassCidade;

procedure TFrmManNFCeClienteAvulso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString    := 'N';
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString      := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString   := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_IE_CI.AsString      := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString   := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString     := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString     := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsString := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString        := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString     := EmptyStr;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE.AsString   := EmptyStr;
  Self.Close;
end;

procedure TFrmManNFCeClienteAvulso.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  //Tudo ok, então pode fecha e alimentar a variavel no frmFinalizaCupom
  ModalResult := mrOk;
end;

procedure TFrmManNFCeClienteAvulso.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsInteger, EmptyStr);

    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString := vCidade.CidUF;

    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if (DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString = EmptyStr)then
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString := vCidade.CidCep;

    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.Clear;
      dbcbbNF_AVULSO_COD_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TFrmManNFCeClienteAvulso.CarregarDadosCliente;
begin
  try
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_RAZAO.AsString       := vCliente.CliRSocialNome;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CNPJ_CPF.AsString    := vCliente.CliCnpjCpf;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_IE_CI.AsString       := vCliente.CliIeRg;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ENDERECO.AsString    := vCliente.CliEndereco;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_NUMERO.AsString      := vCliente.CliNumero;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_BAIRRO.AsString      := vCliente.CliBairro;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_CEP.AsString         := vCliente.CliCep;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_ESTADO.AsString      := vCliente.CliCidade.CidUF;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_TELEFONE.AsString    := vCliente.CliTelefone;
    DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_AVULSO_COD_CIDADE.AsInteger := vCliente.CliCidade.CidId;

    if (vCliente.CliId = 0) then
      raise Exception.Create('Cliente informado não Existe');

    if (vCliente.CliStatus = 'I') then
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TFrmManNFCeClienteAvulso.dbcbbNF_AVULSO_COD_CIDADEExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNotaFiscalEmitida.fdqryTB_NOTA_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManNFCeClienteAvulso.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNotaFiscalEmitida.FecharQueryListaCidade;
end;

procedure TFrmManNFCeClienteAvulso.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  vAbertura: TParametro;
begin
  inherited;
  if (Key = VK_F4) then
  begin
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisa, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Clientes';
      try
        if (FrmPesquisar.ShowModal = mrOk) then
        begin
          vCliente := UClassCliente.RetornarDadosCliente(DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger);
          CarregarDadosCliente;
          dbedtNF_AVULSO_RAZAO.SetFocus;
        end;
      finally
        FrmPesquisar.Release;
        UClassCliente.FecharQueryPesquisa;
      end;
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLIENTE), mtWarning, [mbOK], 0);
      end;
    end;
  end;
end;

procedure TFrmManNFCeClienteAvulso.FormKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if key = #13 then
    key := #0;
end;

procedure TFrmManNFCeClienteAvulso.FormShow(Sender: TObject);
begin
  inherited;
  dbedtNF_AVULSO_RAZAO.SetFocus;
  DMNotaFiscalEmitida.fdqryTB_NOTA_FISCALNF_CLIENTE_AVULSO.AsString := 'S';
  UClassNotaFiscalEmitida.FecharQueryListaCidade;
  UClassNotaFiscalEmitida.AbrirQueryListaCidade;
end;

end.
