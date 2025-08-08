unit UFrmManClienteAvulso;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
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
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExMask,
  JvToolEdit, cxTextEdit, UClassCliente, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, ACBrBase;

type
  TfrmManClienteAvulso = class(TFrmManPadrao)
    edtNome: TcxTextEdit;
    lbl25: TLabel;
    lbl23: TLabel;
    lbl24: TLabel;
    lbl26: TLabel;
    lbl27: TLabel;
    lbl28: TLabel;
    lbl29: TLabel;
    lbl30: TLabel;
    lbl31: TLabel;
    lbl1: TLabel;
    edtCNPJCPF: TcxTextEdit;
    edtIERG: TcxTextEdit;
    edtEndereco: TcxTextEdit;
    edtNumero: TcxTextEdit;
    edtTelefone: TcxTextEdit;
    edtBairro: TcxTextEdit;
    edtCidade: TcxTextEdit;
    edtUF: TcxTextEdit;
    edtCEP: TcxTextEdit;
    lbl2: TLabel;
    lbl3: TLabel;
    ACBrEnterTab1: TACBrEnterTab;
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
      vMensagemAvulso: string;
      vCliente: TCliente;
  end;

var
  frmManClienteAvulso: TfrmManClienteAvulso;

implementation

{$R *.dfm}

uses UClassGlobal, UClassCupomFiscal, UFrmPesquisaCliente, UDMCupomFiscal;

procedure TfrmManClienteAvulso.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManClienteAvulso.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  //Passo os campos preechidos
  vMensagemAvulso := (TGlobal.GetInstance.PreencherEspacoDireita(Copy(edtNome.Text, 1, 48), ' ', 48) + sLineBreak +
                      TGlobal.GetInstance.PreencherEspacoDireita(TGlobal.GetInstance.PreencherEspacoDireita('CNPJ/CPF: ' + edtCNPJCPF.Text, ' ', 14) + ' ' + TGlobal.GetInstance.PreencherEspacoEsquerda('IE/CI: ' + edtIERG.Text, ' ', 18), ' ', 48) + sLineBreak +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(edtEndereco.Text + ', ' + edtNumero.Text, 1, 48), ' ', 48) + sLineBreak +
                      TGlobal.GetInstance.PreencherEspacoDireita(Copy(edtBairro.Text, 1, 21), ' ', 21)  + ' ' + TGlobal.GetInstance.PreencherEspacoDireita(Copy(edtCidade.Text, 1, 23), ' ', 23) + ' ' + TGlobal.GetInstance.PreencherEspacoDireita(Copy(edtUF.Text, 1, 2), ' ', 2));
  //Tudo ok, então pode fecha e alimentar a variavel no frmFinalizaCupom
  ModalResult := mrOk;
end;

procedure TfrmManClienteAvulso.CarregarDadosCliente;
begin
  try
    edtNome.Text     := vCliente.CliRSocialNome;
    edtCNPJCPF.Text  := vCliente.CliCnpjCpf;
    edtIERG.Text     := vCliente.CliIeRg;
    edtEndereco.Text := vCliente.CliEndereco;
    edtNumero.Text   := vCliente.CliNumero;
    edtBairro.Text   := vCliente.CliBairro;
    edtCidade.Text   := vCliente.CliCidade.CidNome;
    edtCEP.Text      := vCliente.CliCep;
    edtUF.Text       := vCliente.CliCidade.CidUF;
    edtTelefone.Text := vCliente.CliTelefone;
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
//  //Tecla [CTRL+F12] - Menu Fiscal
//  if ((Shift = [ssCtrl]) and (Key = VK_F12)) then
//  begin
//    UClassCupomFiscal.MostrarMenuFiscal(vAbertura, true);
//    Exit;
//  end
//  else
  if (Key = VK_F4) then
  begin
    try
      UClassCupomFiscal.AbrirQueryPesquisaCliente;
      // Abre tela para finalizar Cupom
      if (frmPesquisaCliente.ShowModal = mrOk) then
      begin
        //Pego o codigo do cliente
        vCliente := UClassCliente.RetornarDadosCliente(DMCupomFiscal.fdqryPESQUISA_CLIENTECLI_ID.AsInteger);
        CarregarDadosCliente;
      end;
    finally
      UClassCupomFiscal.FecharQueryPesquisaCliente;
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
  edtNome.SetFocus;
end;

end.
