unit URelRCPE;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvBaseEdits, Vcl.Mask, JvExMask, JvToolEdit,
  UClassRCPE, UClassGlobal, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxTextEdit, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TFrmRelRCPE = class(TFrmRelPadrao)
    pnl1: TPanel;
    grpFolha: TGroupBox;
    grpPeriodo: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    edtDatainicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    edtPagina: TJvCalcEdit;
    pnl2: TPanel;
    grpProduto: TGroupBox;
    edtCodigoProduto: TJvComboEdit;
    edtNomeProduto: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoProdutoButtonClick(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure CarregarDadosProduto;
  public
    { Public declarations }
  end;

var
  FrmRelRCPE: TFrmRelRCPE;
  vDataInicial, vDataFinal: TDate;
  vPagina, vProduto, vRCPE: Integer;
  vPeriodo: string;

implementation

uses
  UntPesquisar, UDMProduto, UClassProduto;

{$R *.dfm}

procedure TFrmRelRCPE.btnConfirmarClick(Sender: TObject);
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
    UClassRCPE.ImprimirRCPEPeriodo(vDataInicial, vDataFinal, vPagina, vProduto, vPeriodo);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelRCPE.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  edtNomeProduto.Clear;
  if (edtCodigoProduto.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(StrToInt(edtCodigoProduto.Text));
  try
    edtNomeProduto.Text := vProduto.PrdDescricao;
    if (vProduto.PrdID = 0) then
    begin
      edtNomeProduto.Clear;
      edtCodigoProduto.Clear;
      edtCodigoProduto.SetFocus;
      raise Exception.Create('Produto informado não existe.');
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmRelRCPE.edtCodigoProdutoButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoProduto.Text := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsString;
        CarregarDadosProduto;
      end
      else
        edtCodigoProduto.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelRCPE.edtCodigoProdutoExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelRCPE.FormShow(Sender: TObject);
begin
  inherited;
  tsConfRDPrint.TabVisible := False;
  edtDatainicial.SetFocus;
end;

procedure TFrmRelRCPE.PreencherFiltros;
var
  vMesIni, vMesFim: string;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;
  vPagina      := StrToIntDef(edtPagina.Text, 0);
  vProduto     := StrToIntDef(edtCodigoProduto.Text, 0);
  vRCPE        := 0;

  vMesIni := UpperCase(FormatDateTime('MMM/YYYY', edtDataInicial.Date));
  vMesFim := UpperCase(FormatDateTime('MMM/YYYY', edtDataFinal.Date));

  if (vMesIni <> vMesFim) then
    vPeriodo := vMesIni + ' A ' + vMesFim
  else
    vPeriodo := vMesIni;
end;

end.
