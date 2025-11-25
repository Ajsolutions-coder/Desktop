unit UFrmManClienteAvulso;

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
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TfrmManClienteAvulso = class(TFrmManPadrao)
    lbl25: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl26: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
    dbedtORC_CLIENTE_NOME: TcxDBTextEdit;
    dbedtORC_CLIENTE_CNPJ_CPF: TcxDBTextEdit;
    dbedtORC_CLIENTE_IE_CI: TcxDBTextEdit;
    dbedtORC_CLIENTE_ENDERECO: TcxDBTextEdit;
    dbedtORC_CLIENTE_ESTADO: TcxDBTextEdit;
    dbedtORC_CLIENTE_BAIRRO: TcxDBTextEdit;
    dbedtORC_CLIENTE_TEL: TcxDBTextEdit;
    dbedtORC_CLIENTE_CIDADE: TcxDBTextEdit;
    dbedtORC_CLIENTE_CEP: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    procedure CarregarDadosCliente();
  public
    { Public declarations }
    var
      vCliente: TCliente;
  end;

var
  frmManClienteAvulso: TfrmManClienteAvulso;

implementation

{$R *.dfm}

uses UClassGlobal, UntPesquisar, UDMOrcamento, UDMCliente;

procedure TfrmManClienteAvulso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString   := 'N';
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NOME.AsString     := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI.AsString    := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO.AsString := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO.AsString   := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE.AsString   := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString      := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString   := EmptyStr;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_TEL.AsString      := EmptyStr;
  Self.Close;
end;

procedure TfrmManClienteAvulso.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  //Tudo ok, então pode fecha e alimentar a variavel no frmFinalizaCupom
  ModalResult := mrOk;
end;

procedure TfrmManClienteAvulso.CarregarDadosCliente;
begin
  try
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_NOME.AsString     := vCliente.CliRSocialNome;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CNPJ_CPF.AsString := vCliente.CliCnpjCpf;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_IE_CI.AsString    := vCliente.CliIeRg;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ENDERECO.AsString := vCliente.CliEndereco + ', ' + vCliente.CliNumero;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_BAIRRO.AsString   := vCliente.CliBairro;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CIDADE.AsString   := vCliente.CliCidade.CidNome;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_CEP.AsString      := vCliente.CliCep;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_ESTADO.AsString   := vCliente.CliCidade.CidUF;
    DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_TEL.AsString      := vCliente.CliTelefone;
    if (vCliente.CliId = 0) then
      raise Exception.Create('Cliente informado não Existe');
    if (vCliente.CliStatus = 'I') then
      raise Exception.Create('Cliente INATIVO não pode ser informado no Recebimento.');
  finally
    FreeAndNil(vCliente);
  end;
end;

procedure TfrmManClienteAvulso.FormKeyDown(Sender: TObject; var Key: Word;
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
          DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
          vCliente := UClassCliente.RetornarDadosCliente(DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE.AsInteger);
          CarregarDadosCliente;
          dbedtORC_CLIENTE_NOME.SetFocus;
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

procedure TfrmManClienteAvulso.FormKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if key = #13 then
    key := #0;
end;

procedure TfrmManClienteAvulso.FormShow(Sender: TObject);
begin
  inherited;
  dbedtORC_CLIENTE_NOME.SetFocus;
  DMOrcamento.fdqryTB_ORCAMENTOORC_CLIENTE_AVULSO.AsString := 'S';
end;

end.
