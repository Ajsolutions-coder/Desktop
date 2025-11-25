unit UFtrMovContaRealizado;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvExStdCtrls, JvCombobox, cxTextEdit, JvToolEdit, Vcl.Mask, JvExMask,
  UClassMovContaRealizado, UClassGlobal, UClassPlanoContas, UntPesquisar,
  UDMPlanoContas;

type
  TFrmFtrMovContaRealizado = class(TFrmManPadrao)
    Panel2: TPanel;
    grpDataEmissao: TGroupBox;
    lbl9: TLabel;
    lbl10: TLabel;
    edtDataInicialEmissao: TJvDateEdit;
    edtDataFinalEmissao: TJvDateEdit;
    grpCodigo: TGroupBox;
    pnl2: TPanel;
    GroupBox1: TGroupBox;
    lbl11: TLabel;
    Label1: TLabel;
    edtPlanoContas: TJvComboEdit;
    edtDescricaoPlanoContas: TcxTextEdit;
    cbbTIPO: TJvComboBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtPlanoContasButtonClick(Sender: TObject);
    procedure edtPlanoContasExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure CarregarDadosPlanoContas;
  public
    { Public declarations }
  end;

var
  FrmFtrMovContaRealizado: TFrmFtrMovContaRealizado;
  vTipo: string;
  vPlanoContas: Integer;
  vDtInicialEmissao, vDtFinalEmissao: TDate;

implementation

{$R *.dfm}

{ TFrmFtrMovContaRealizado }

procedure TFrmFtrMovContaRealizado.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmFtrMovContaRealizado.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    UClassMovContaRealizado.FiltrarQuery(vTipo, vPlanoContas, vDtInicialEmissao, vDtFinalEmissao);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovContaRealizado.CarregarDadosPlanoContas;
var
  vPlanoContas: TPlanoConta;
begin
  edtDescricaoPlanoContas.Clear;
  if (edtPlanoContas.Text = EmptyStr) then
    Exit;
  vPlanoContas := UClassPlanoContas.RetornaDadosPlanoConta(StrToInt(edtPlanoContas.Text), EmptyStr);

  if (vPlanoContas.pId = 0) then
  begin
    MessageDlg('Plano de contas não existe.', mtWarning, [mbOk], 0);
    edtPlanoContas.SetFocus;
    Exit;
  end;
  if (vPlanoContas.pTem_Filho = 'S') then
  begin
    MessageDlg('O Plano de Contas informado possui Filhos, verifique!', mtWarning, [mbOk], 0);
    edtPlanoContas.SetFocus;
    Exit;
  end;
  // Testar se não for ultimo nivel não pode ser informado
  edtDescricaoPlanoContas.Text := vPlanoContas.pDescricao;
end;

procedure TFrmFtrMovContaRealizado.edtPlanoContasButtonClick(Sender: TObject);
begin
  inherited;
  try
    UClassPlanoContas.AbrirQueryPesquisa(EmptyStr, 'S');
    FrmPesquisar := TFrmPesquisar.Create(Self, DmPlanoContas.fdqryPESQUISAR_PLANO_CONTAS, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Plano de Contas';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtPlanoContas.Text := DmPlanoContas.fdqryPESQUISAR_PLANO_CONTASPLC_ID.AsString;
      CarregarDadosPlanoContas;
      edtPlanoContas.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
    UClassPlanoContas.FecharQueryPesquisa;
  end;
end;

procedure TFrmFtrMovContaRealizado.edtPlanoContasExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosPlanoContas;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrMovContaRealizado.PreencherFiltros;
begin
  case cbbTIPO.ItemIndex of
    0 : vTipo := EmptyStr;
    1 : vTipo := 'D';
    2 : vTipo := 'R';
  end;

  vPlanoContas        := StrToIntDef(edtPlanoContas.Text, 0);

  vDtInicialEmissao        := edtDataInicialEmissao.Date;
  vDtFinalEmissao          := edtDataFinalEmissao.Date;
end;

end.
