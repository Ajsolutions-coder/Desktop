unit URelFechamentoCxPeriodo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxTextEdit, JvToolEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelFechamentoCxPeriodo = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpPeriodo: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl2: TPanel;
    grpProduto: TGroupBox;
    edtCodigoCaixa: TJvComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    procedure edtCodigoCaixaButtonClick(Sender: TObject);
    procedure edtCodigoCaixaExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
    procedure GerarRelatorio;
    procedure CarregarDadosCaixa;

  public
    { Public declarations }
  end;

var
  frmRelFechamentoCxPeriodo: TfrmRelFechamentoCxPeriodo;
  vDataInicial, vDataFinal: TDate;
  vCaixa: Integer;
  vFiltro: string;

implementation

uses
  UntPesquisar, UDMCaixa, UClassCaixa, UClassGlobal, UDMFechamentoCxFin, UClassFechamentoCxFin;

{$R *.dfm}

procedure TfrmRelFechamentoCxPeriodo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    if (vDataFinal <= 0) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
    end;
    if (vDataInicial > vDataFinal) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    if (edtCodigoCaixa.Text = EmptyStr) then
    begin
      edtCodigoCaixa.SetFocus;
      raise Exception.Create('Caixa não pode ser vazio - VERIFIQUE!!!');
    end;

    UClassFechamentoCxFin.ImprimirFechamentoCxFinPeriodo(vDataInicial, vDataFinal, vCaixa);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFechamentoCxPeriodo.CarregarDadosCaixa;
var
  vCaixa: TCaixa;
begin
  edtDescricaoCaixa.Clear;
  if (edtCodigoCaixa.Text = EmptyStr) then
  begin
    edtDescricaoCaixa.Clear;
    Exit;
  end;
  vCaixa := UClassCaixa.RetornaDadosCaixa(StrToInt(edtCodigoCaixa.Text));
  try
    if (vCaixa.PCaxId = 0) then
    begin
      edtCodigoCaixa.Clear;
      edtCodigoCaixa.SetFocus;
      raise Exception.Create('Caixa informado não existe.');
    end;
    edtDescricaoCaixa.Text := vCaixa.PCaxNome;
  finally
    FreeAndNil(vCaixa);
  end;
end;

procedure TfrmRelFechamentoCxPeriodo.edtCodigoCaixaButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCaixa.fdqryPESQUISA_CAIXA, 740, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Caixa';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtCodigoCaixa.Text := DMCaixa.fdqryPESQUISA_CAIXACAX_ID.AsString;
      CarregarDadosCaixa;
      edtCodigoCaixa.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmRelFechamentoCxPeriodo.edtCodigoCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFechamentoCxPeriodo.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  edtDatainicial.SetFocus;
end;

procedure TfrmRelFechamentoCxPeriodo.GerarRelatorio;
begin
//  try
//    DMFechamentoCxFin.frxREL_CX_PERIODO.variables['vDescFiltros']     := QuotedStr(vFiltro);
//    DMFechamentoCxFin.frxREL_CX_PERIODO.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
//    DMFechamentoCxFin.frxREL_CX_PERIODO.ShowReport();
//  except
//    on E: Exception do
//    begin
//      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
//    end;
//  end;
end;

procedure TfrmRelFechamentoCxPeriodo.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
  vCaixa       := StrToIntDef(edtCodigoCaixa.Text, 0);
  vFiltro      := 'Período: ' + edtDatainicial.Text + ' até ' + edtDataFinal.Text;
end;

end.
