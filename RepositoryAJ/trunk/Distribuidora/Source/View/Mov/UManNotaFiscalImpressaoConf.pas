unit UManNotaFiscalImpressaoConf;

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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, Vcl.Printers, JvExStdCtrls, JvCombobox,
  System.IniFiles, cxCheckBox, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmManNotaFiscalImpressaoConf = class(TFrmManPadrao)
    grpImpressora: TGroupBox;
    cbbImpressoras: TJvComboBox;
    chkMostrarInativo: TcxCheckBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure GravarConfiguracao();
    procedure LerConfiguracao();
    procedure CarregarListaImpressoras;
  public
    { Public declarations }
  end;

var
  frmManNotaFiscalImpressaoConf: TfrmManNotaFiscalImpressaoConf;

implementation

{$R *.dfm}

{ TFrmManPadrao1 }

procedure TfrmManNotaFiscalImpressaoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManNotaFiscalImpressaoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  GravarConfiguracao();
  Self.Close;
end;

procedure TfrmManNotaFiscalImpressaoConf.CarregarListaImpressoras;
var
  vImpWindows: Integer;
begin
  //Busco as impressoras do sistema
  For vImpWindows := 0 to Printer.Printers.Count-1 do
  begin
    cbbImpressoras.Items.Add(Printer.Printers[vImpWindows]);
  end;
end;

procedure TfrmManNotaFiscalImpressaoConf.FormShow(Sender: TObject);
begin
  inherited;
  LerConfiguracao;
  CarregarListaImpressoras;
end;

procedure TfrmManNotaFiscalImpressaoConf.GravarConfiguracao();
var
  ArquivoINI : TIniFile;
  CaminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    try
      ArquivoINI.WriteString('NOTA FISCAL', 'Impressora Padrão', cbbImpressoras.Text);
      ArquivoINI.WriteBool('NOTA FISCAL', 'Mostrar produtos inativos', chkMostrarInativo.Checked);
    finally
      ArquivoINI.Free;
    end;
  except
    on E:Exception do
    begin
   	  raise Exception.Create('Erro ao confgurar Exportação: ' + e.Message);
    end;
  end;
end;

procedure TfrmManNotaFiscalImpressaoConf.LerConfiguracao;
var
  ArquivoINI : TIniFile;
  caminhoINI : String;
begin
  caminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    cbbImpressoras.Text := ArquivoINI.ReadString('NOTA FISCAL', 'Impressora Padrão', '');
    chkMostrarInativo.Checked := ArquivoINI.ReadBool('NOTA FISCAL', 'Mostrar produtos inativos', False);
  finally
    ArquivoINI.Free;
  end;
end;

end.
