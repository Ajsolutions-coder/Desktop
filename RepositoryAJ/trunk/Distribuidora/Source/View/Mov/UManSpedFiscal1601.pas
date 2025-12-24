unit UManSpedFiscal1601;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Menus, cxButtons,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmManSpedFiscal1601 = class(TFrmManPadrao)
    grpEfetuou: TGroupBox;
    btnAlterarPagador: TSpeedButton;
    btnIncluirPagador: TSpeedButton;
    btnPesquisarPagador: TSpeedButton;
    dbcbbSFD_COD_PART_IP: TcxDBLookupComboBox;
    GroupBox1: TGroupBox;
    btnAlterarIntermediador: TSpeedButton;
    btnIncluirIntermediador: TSpeedButton;
    btnPesquisaIntermediador: TSpeedButton;
    dbcbbSFD_COD_PART_IT: TcxDBLookupComboBox;
    grpVendas: TGroupBox;
    dbedtSFD_TOT_VS: TJvDBCalcEdit;
    grpISS: TGroupBox;
    dbedtSFD_TOT_ISS: TJvDBCalcEdit;
    GroupBox2: TGroupBox;
    dbedtSFD_TOT_OUTROS: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnPesquisarPagadorClick(Sender: TObject);
    procedure btnPesquisaIntermediadorClick(Sender: TObject);
    procedure btnIncluirPagadorClick(Sender: TObject);
    procedure btnAlterarPagadorClick(Sender: TObject);
    procedure btnIncluirIntermediadorClick(Sender: TObject);
    procedure btnAlterarIntermediadorClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManSpedFiscal1601: TfrmManSpedFiscal1601;

implementation

uses
  UDMSpedFiscal, UClassSpedFiscal, UClassGlobal, UntPesquisar, UDMBanco, UManBanco;

{$R *.dfm}

procedure TfrmManSpedFiscal1601.btnAlterarIntermediadorClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  if (DMSpedFiscal.fdqryTB_1601SFD_COD_PART_IT.AsString = EmptyStr)then
    Exit;
  vAberturaBanco.pString01 := DMSpedFiscal.fdqryTB_1601SFD_COD_PART_IT.AsString;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'A', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TfrmManSpedFiscal1601.btnAlterarPagadorClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  if (DMSpedFiscal.fdqryTB_1601SFD_COD_PART_IP.AsString = EmptyStr)then
    Exit;
  vAberturaBanco.pString01 := DMSpedFiscal.fdqryTB_1601SFD_COD_PART_IP.AsString;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'A', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TfrmManSpedFiscal1601.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do registro?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSpedFiscal.FinalizarCadastro1601('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSpedFiscal1601.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir registro?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSpedFiscal.FinalizarCadastro1601('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSpedFiscal1601.btnIncluirIntermediadorClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'I', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TfrmManSpedFiscal1601.btnIncluirPagadorClick(Sender: TObject);
var
  vAberturaBanco: TParametro;
begin
  inherited;
  vAberturaBanco.pString01 := EmptyStr;
  try
    FrmManBanco := TFrmManBanco.Create(Self, 'I', vAberturaBanco);
    FrmManBanco.ShowModal;
  finally
    FrmManBanco.Release;
  end;
  DMBanco.fdqryLISTA_BANCO.Refresh;
end;

procedure TfrmManSpedFiscal1601.btnPesquisarPagadorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryLISTA_BANCO, 620, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMSpedFiscal.fdqryTB_1601SFD_COD_PART_IP.AsString := DMBanco.fdqryLISTA_BANCOBCO_CODIGO_BANCO.AsString;
      dbcbbSFD_COD_PART_IP.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManSpedFiscal1601.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSpedFiscal.IniciarCadastro1601(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMSpedFiscal.fdqryTB_SPED_FISCALSPF_ID.AsInteger;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSpedFiscal.fdqryTB_SPED_FISCAL), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TfrmManSpedFiscal1601.btnPesquisaIntermediadorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMBanco.fdqryLISTA_BANCO, 620, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Banco';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMSpedFiscal.fdqryTB_1601SFD_COD_PART_IT.AsString := DMBanco.fdqryLISTA_BANCOBCO_CODIGO_BANCO.AsString;
      dbcbbSFD_COD_PART_IT.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

function TfrmManSpedFiscal1601.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
