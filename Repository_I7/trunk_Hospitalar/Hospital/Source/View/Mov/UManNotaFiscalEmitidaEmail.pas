unit UManNotaFiscalEmitidaEmail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxGroupBox, cxRadioGroup, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue;

type
  TFrmManNotaFiscalEmitidaEmail = class(TFrmManPadrao)
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    grpCliente: TGroupBox;
    edtEmail: TcxTextEdit;
    procedure rdgrpOpcoesPropertiesEditValueChanged(Sender: TObject);
    procedure rdgrpOpcoesExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManNotaFiscalEmitidaEmail: TFrmManNotaFiscalEmitidaEmail;

implementation

{$R *.dfm}

uses UClassNotaFiscalEmitida, UClassGlobal, UDMEmpresa, UClassEmpresa,
  ULoadingNFe;

procedure TFrmManNotaFiscalEmitidaEmail.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManNotaFiscalEmitidaEmail.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (rdgrpOpcoes.ItemIndex <> 0) and (edtEmail.Text = EmptyStr) then
      raise Exception.Create('Informe o e-mail do Destinatário.');

    //Tela de Aguarde
    if not Assigned(FrmLoadingNFe) then
      FrmLoadingNFe := TFrmLoadingNFe.Create(Self, 'Enviando NF-e por E-mail', 'E')
    else
      FrmLoadingNFe.mmoResposta.Lines.Add('Enviando NF-e por E-mail');

    try
      UClassNotaFiscalEmitida.EnviarEmailNfeSelecionadas(edtEmail.Text);
    finally
      FreeAndNil(FrmLoadingNFe);
    end;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaEmail.FormShow(Sender: TObject);
begin
  inherited;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible := True;
  btnFechar.Visible := False;
  btnCancelar.Visible := True;
  btnConfirmar.Visible := True;
  edtEmail.Enabled := False;
  rdgrpOpcoes.SetFocus;
end;

procedure TFrmManNotaFiscalEmitidaEmail.rdgrpOpcoesExit(Sender: TObject);
begin
  inherited;
  if (rdgrpOpcoes.ItemIndex <> 2) then
    edtEmail.Clear;
  if (rdgrpOpcoes.ItemIndex = 1) then
  begin
    // Abrir Query Contador pra pegar email
    DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
    DMEmpresa.fdqryTB_EMP_CONTADOR.ParamByName('econ_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMEmpresa.fdqryTB_EMP_CONTADOR.Open;
    try
      edtEmail.Text :=DMEmpresa.fdqryTB_EMP_CONTADORECON_EMAIL.AsString;
    finally
      DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
    end;
  end;
end;

procedure TFrmManNotaFiscalEmitidaEmail.rdgrpOpcoesPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edtEmail.Enabled := rdgrpOpcoes.ItemIndex = 2;
end;

end.
