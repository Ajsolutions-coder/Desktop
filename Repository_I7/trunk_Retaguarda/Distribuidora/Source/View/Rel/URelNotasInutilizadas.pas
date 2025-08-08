unit URelNotasInutilizadas;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvExStdCtrls,
  JvCombobox, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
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
  cxTextEdit, System.DateUtils, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmRelNotasInutilizadas = class(TFrmRelPadrao)
    grpTipoNfe: TGroupBox;
    cbbTipoNota: TJvComboBox;
    grpDataEmissao: TGroupBox;
    lbl4: TLabel;
    lbl5: TLabel;
    edtEmissaoInicial: TJvDateEdit;
    edtEmissaoFinal: TJvDateEdit;
    grpSerie: TGroupBox;
    edtNumeroSerie: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
  public
    { Public declarations }
  end;

var
  frmRelNotasInutilizadas: TfrmRelNotasInutilizadas;
  vTipoNota, vModelo, vFiltro, vNumeroSerie: string;
  vEmissaoInicial, vEmissaoFinal: TDate;

implementation

uses
  UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UClassGlobal;

{$R *.dfm}

{ TfrmRelNotasInutilizadas }

procedure TfrmRelNotasInutilizadas.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;

      if (vEmissaoInicial <= 0) then
      begin
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vEmissaoInicial > vEmissaoFinal) then
      begin
        edtEmissaoFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassNotaFiscalEmitida.AbrirQueryRelatorioNotaFiscalInutilizadas(vModelo,
                                                                        vNumeroSerie,
                                                                        vEmissaoInicial,
                                                                        vEmissaoFinal);

      if (DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.RecordCount > 0)  then
      begin
        GerarRelatorio;
      end
      else
        MessageDlg('Nenhum registro encontrado.  ', mtInformation, [mbOk], 0);

    finally
      DMNotaFiscalEmitida.fdqryREL_NF_INUTILIZADA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelNotasInutilizadas.FormShow(Sender: TObject);
begin
  inherited;
  edtEmissaoInicial.Date := StartOfTheMonth(getNow);
  edtEmissaoFinal.Date := EndOfTheMonth(getNow);
  cbbTipoNota.SetFocus;
end;

procedure TfrmRelNotasInutilizadas.GerarRelatorio;
begin
  try
    DMNotaFiscalEmitida.frxREL_NF_INUTILIZADA.variables['vTituloRelatorio'] := QuotedStr('Listagem de ' + vTipoNota + 'Inutilizadas');
    DMNotaFiscalEmitida.frxREL_NF_INUTILIZADA.variables['vDescFiltros']     := QuotedStr(vFiltro);
    DMNotaFiscalEmitida.frxREL_NF_INUTILIZADA.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
    DMNotaFiscalEmitida.frxREL_NF_INUTILIZADA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;

end;

procedure TfrmRelNotasInutilizadas.PreencherFiltros;
begin
  vTipoNota := EmptyStr;
  vNumeroSerie := EmptyStr;
  vModelo := EmptyStr;
  vEmissaoInicial := 0;
  vEmissaoFinal := 0;

  case (cbbTipoNota.ItemIndex) of
    0 : vTipoNota := 'NF-e/NFC-e ';
    1 : vTipoNota := 'NF-e ';
    2 : vTipoNota := 'NFC-e ';
  end;

  case (cbbTipoNota.ItemIndex) of
    0 : vModelo := EmptyStr;
    1 : vModelo := '55';
    2 : vModelo := '65';
  end;

  vNumeroSerie     := edtNumeroSerie.Text;
  vEmissaoInicial  := edtEmissaoInicial.Date;
  vEmissaoFinal    := edtEmissaoFinal.Date;

  vFiltro := 'Período: ' + edtEmissaoInicial.Text + ' até ' + edtEmissaoFinal.Text;

  if (vNumeroSerie <> EmptyStr) then
    vFiltro := vFiltro + '\ Série: ' + edtNumeroSerie.Text;
end;

end.
