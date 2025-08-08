unit UManMenuFiscal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, Vcl.ComCtrls, Vcl.Buttons,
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
  cxLookAndFeelPainters, cxContainer, cxEdit, cxRadioGroup,
  Vcl.Samples.Spin, ACBrBase, ACBrEnterTab, Vcl.Mask, JvExMask, JvToolEdit;

type
  TfrmManMenuFiscal = class(TFrmManPadrao)
    pnlOpcao: TPanel;
    grpOpcao: TGroupBox;
    pnlOpcoesMenu: TPanel;
    lblLX: TLabel;
    lblLMF: TLabel;
    lblRegistro: TLabel;
    seOpcaoRel: TSpinEdit;
    grpTipoGeracao: TGroupBox;
    lbl4: TLabel;
    Label4: TLabel;
    seOpcaoTipo: TSpinEdit;
    grpDestino: TGroupBox;
    lbl5: TLabel;
    lbl6: TLabel;
    seOpcaoDestino: TSpinEdit;
    grpOpcaoIntervalo: TGroupBox;
    lbl10: TLabel;
    lbl11: TLabel;
    seOpcaoIntervalo: TSpinEdit;
    pnlCoo: TPanel;
    lbl7: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    pnlData: TPanel;
    lbl1: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lblStatus: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDtInicial: TJvDateEdit;
    edtDtFinal: TJvDateEdit;
    seCooInicial: TSpinEdit;
    seCooFinal: TSpinEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure seOpcaoRelExit(Sender: TObject);
    procedure seOpcaoRelChange(Sender: TObject);
    procedure seOpcaoIntervaloChange(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormActivate(Sender: TObject);
  private
    procedure AjustarControlesTela(OpcaoRel: integer);
    procedure LiberaIntervalo(OpcaoIntervalo: Integer);
    procedure LiberaComponentes();
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManMenuFiscal: TfrmManMenuFiscal;

implementation

{$R *.dfm}

uses UClassECF, UPrincipal;

procedure TfrmManMenuFiscal.AjustarControlesTela(OpcaoRel: integer);
begin
  if (OpcaoRel = 1) then // Leitura x
  begin
    grpTipoGeracao.Enabled    := False;
    grpDestino.Enabled        := False;
    grpOpcaoIntervalo.Enabled := False;
    pnlCoo.Enabled            := False;
    pnlData.Enabled           := False;
  end
  else
  if (OpcaoRel = 2) then // Leitura Memoria Fiscal
  begin
    grpTipoGeracao.Enabled    := True;
    grpDestino.Enabled        := True;
    grpOpcaoIntervalo.Enabled := True;
    pnlCoo.Enabled            := True;
    pnlData.Enabled           := False;
  end
  else
  if (OpcaoRel = 3) then // Identificação do Paf-Ecf
  begin
    grpTipoGeracao.Enabled    := False;
    grpDestino.Enabled        := False;
    grpOpcaoIntervalo.Enabled := False;
    pnlCoo.Enabled            := False;
    pnlData.Enabled           := False;
    edtDtInicial.Date := Now;
    edtDtFinal.Date := Now;
  end;
  if (OpcaoRel = 4) then // Transferencia de Mesas
  begin
    grpTipoGeracao.Enabled    := False;
    grpDestino.Enabled        := False;
    grpOpcaoIntervalo.Enabled := False;
    pnlCoo.Enabled            := False;
    pnlData.Enabled           := False;
  end;
end;

procedure TfrmManMenuFiscal.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmManMenuFiscal.btnConfirmarClick(Sender: TObject);
var
  vTipo, vDestino, vIntervalo: string;
  vCooInicial, vCooFinal: Integer;
  vDtInicial, vDtFinal: TDate;
begin
  inherited;
  btnConfirmar.Enabled := False;
  if (seOpcaoRel.Value = 1) then //Leitura X
  begin
    lblStatus.Caption := 'Aguarde. Emitindo Leitura X.';
    lblStatus.Refresh;
    UClassECF.EmitirLeituraX;
    lblStatus.Caption := 'Pronto. Relatório emitido com sucesso.';
    Close;
  end
  else
  if (seOpcaoRel.Value = 2) then //Leitura Memoria Fiscal
  begin
    lblStatus.Caption := 'Aguarde. Emitindo relatório.';
    lblStatus.Refresh;
    Sleep(1000);

    case seOpcaoTipo.Value of
      1: vTipo := 'S';
      2: vTipo := 'C';
    end;

    case seOpcaoDestino.Value of
      1: vDestino := 'I';
      2: vDestino := 'A';
    end;

    case seOpcaoIntervalo.Value of
      1: vIntervalo := 'C';
      2: vIntervalo := 'D';
    end;

    vCooInicial := seCooInicial.Value;
    vCooFinal   := seCooFinal.Value;
    vDtInicial  := edtDtInicial.Date;
    vDtFinal    := edtDtFinal.Date;

    UClassECF.EmitirMemoriaFiscal(vTipo, vDestino, vIntervalo, vCooInicial, vCooFinal, vDtInicial, vDtFinal);

    lblStatus.Caption := 'Pronto. Relatório emitido com sucesso.';
    lblStatus.Refresh;
    Sleep(1000);

    Close;
  end
  else
  if (seOpcaoRel.Value = 3) then //Registro do PAF-ECF
  begin
    vDtInicial  := edtDtInicial.Date;
    vDtFinal    := edtDtFinal.Date;
    lblStatus.Caption := 'Aguarde. Emitindo Registro do PAF-ECF.';
    lblStatus.Refresh;
    Sleep(1000);
    UClassECF.RegistroPAFECF(vDtInicial, vDtFinal);
    lblStatus.Caption := 'Pronto. Relatório emitido com sucesso.';
    lblStatus.Refresh;
    Sleep(1000);
    Close;
  end;
end;

procedure TfrmManMenuFiscal.FormActivate(Sender: TObject);
begin
  inherited;
  LiberaIntervalo(seOpcaoIntervalo.Value);
end;

procedure TfrmManMenuFiscal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F12) then
    if (btnConfirmar.Enabled) then
      btnConfirmarClick(Sender);
end;

procedure TfrmManMenuFiscal.FormShow(Sender: TObject);
begin
  inherited;
  LiberaComponentes();
  seOpcaoRel.SetFocus;
end;

procedure TfrmManMenuFiscal.LiberaComponentes;
begin
  if (FrmPrincipal.vECFStatus = 'LIBERADO') then
  begin
    grpTipoGeracao.Enabled    := False;
    grpDestino.Enabled        := False;
    grpOpcaoIntervalo.Enabled := False;
    pnlCoo.Enabled            := False;
    pnlData.Enabled           := False;
    seOpcaoRel.Value := 1;
  end
  else
  begin
    grpTipoGeracao.Enabled    := False;
    grpDestino.Enabled        := False;
    grpOpcaoIntervalo.Enabled := False;
    pnlCoo.Enabled            := False;
    pnlData.Enabled           := False;
    lblLX.Enabled             := False;
    lblLMF.Enabled            := False;
    seOpcaoRel.Value := 3;
  end;
end;

procedure TfrmManMenuFiscal.LiberaIntervalo(OpcaoIntervalo: Integer);
begin
  if (OpcaoIntervalo = 1) then
  begin
    pnlCoo.Enabled  := True;
    pnlData.Enabled := False;
  end
  else
  begin
    pnlCoo.Enabled  := False;
    pnlData.Enabled := True;
  end;
end;

procedure TfrmManMenuFiscal.seOpcaoIntervaloChange(Sender: TObject);
begin
  inherited;
  LiberaIntervalo(seOpcaoIntervalo.Value);
end;

procedure TfrmManMenuFiscal.seOpcaoRelChange(Sender: TObject);
begin
  inherited;
  AjustarControlesTela(seOpcaoRel.Value);
end;

procedure TfrmManMenuFiscal.seOpcaoRelExit(Sender: TObject);
begin
  inherited;
  AjustarControlesTela(seOpcaoRel.Value);
  seOpcaoRel.SetFocus;
  lblStatus.Caption := '';
end;

end.
