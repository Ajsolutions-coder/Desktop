unit UManSintegra;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls, JvCombobox,
  cxTextEdit, Vcl.Imaging.jpeg, Vcl.ExtCtrls, cxMemo, cxStyles, cxClasses,
  Vcl.AppEvnts, Vcl.ComCtrls, Vcl.Buttons,
  dxGDIPlusClasses, System.DateUtils, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, ACBrBase, ACBrEnterTab;

type
  TfrmManSintegra = class(TFrmManPadrao)
    pnl1: TPanel;
    grpAquivo: TGroupBox;
    cxmArquivo: TcxMemo;
    lbl2: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    imgSintegra: TImage;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl1: TLabel;
    cbbMes: TJvComboBox;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbGerar: TJvComboBox;
    edtInventario: TJvDateEdit;
    cbbMotivo: TJvComboBox;
    edtAno: TcxTextEdit;
    lbl8: TLabel;
    edtCaminhoSintegra: TcxTextEdit;
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbGerarChange(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManSintegra: TfrmManSintegra;

implementation

{$R *.dfm}

uses UClassGlobal, UClassSintegra, UDMCupomFiscal;

procedure TfrmManSintegra.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmManSintegra.btnConfirmarClick(Sender: TObject);
var
  PathArquivo, PathDiretorio: string;
begin
  inherited;
  try
    //Diretorio de geração do arquivo
    PathDiretorio := TGlobal.GetInstance.EmpCaminhoDocFiscais;
    PathArquivo   := TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\Sintegra' + '-' + TGlobal.GetInstance.EmpCnpj + '-' + FormatFloat('00', (cbbMes.ItemIndex + 1)) + '-' + FormatFloat('0000', StrToFloat(edtAno.Text)) + '.txt';
    //Diretorio não foi informado
    if (PathDiretorio = EmptyStr) then
      raise Exception.Create('Não foi informado o Caminho dos Documento Fiscais na Empresa - VERIFIQUE');
    //Diretorio não existe
    if (not (DirectoryExists(PathDiretorio))) then
      raise Exception.Create('Caminho dos Documento Fiscais informado na Empresa não existe - VERIFIQUE');
    if (edtDataInicial.Date > edtDataFinal.Date) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data inicial não pode ser maior que a Final - VERIFIQUE');
    end;
    if (not(edtInventario.Date > 0)) and (cbbGerar.ItemIndex = 1) then
    begin
      edtInventario.SetFocus;
      raise Exception.Create('Data de inventário não foi informada - VERIFIQUE');
    end;
    try
      UClassSintegra.GerarSintegra(edtDataInicial.Date, edtDataFinal.Date, edtInventario.Date, (cbbMes.ItemIndex + 1), StrToInt(edtANO.Text), '1');
      DMCupomFiscal.ECFEAD.AssinarArquivoComEAD(PathArquivo, True);
    finally
      //
    end;
    MessageDlg('Arquivo gerado com sucesso.', mtInformation,[mbOk],0);
  except on E: exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtWarning,[mbOk],0);
    end;
  end;
  Close;
end;

procedure TfrmManSintegra.cbbGerarChange(Sender: TObject);
begin
  inherited;
  if (cbbGerar.ItemIndex = 1) then
  begin
    edtInventario.Enabled := True;
    cbbMotivo.Enabled := True;
    cbbMotivo.ItemIndex := 0;
  end
  else
  begin
    edtInventario.Clear;
    edtInventario.Enabled := False;
    cbbMotivo.ItemIndex := -1;
    cbbMotivo.Enabled := False;
  end;
end;

procedure TfrmManSintegra.FormShow(Sender: TObject);
begin
  inherited;
  cbbMes.ItemIndex    := (Monthof(getNow) - 1);;
  edtAno.text         := IntToStr(YearOf(getNow));
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date   := EndOfTheMonth(getNow);
  edtInventario.Date  := 0;
  cbbGerar.ItemIndex  := 0;
  cbbMotivo.ItemIndex := -1;
  cbbGerarChange(Sender);
  edtCaminhoSintegra.Text := TGlobal.GetInstance.EmpCaminhoDocFiscais + 'Sintegra\Sintegra' + TGlobal.GetInstance.EmpCnpj + FormatFloat('00', (cbbMes.ItemIndex + 1)) + '-' + FormatFloat('0000', StrToInt(edtANO.Text)) + '.txt';
  cbbMes.SetFocus;
end;

end.
