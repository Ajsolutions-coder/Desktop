unit UManSkins;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Themes, Vcl.Styles, System.IniFiles, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxLookAndFeels, dxSkinsForm, cxGraphics, cxControls,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCheckBox, System.StrUtils, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons;

type
  TfrmManSkins = class(TFrmManPadrao)
    cbbSkin: TComboBox;
    Label1: TLabel;
    chkVariosEXE: TcxCheckBox;
    Label2: TLabel;
    edtFonteGrid: TJvCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure cbbSkinChange(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure LoadSkin();
    procedure LoadSkinTcx();


  public
    { Public declarations }
  end;

var
  frmManSkins: TfrmManSkins;

implementation

{$R *.dfm}

procedure TfrmManSkins.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManSkins.btnConfirmarClick(Sender: TObject);
Var ArqINI : String ;
    INI : TIniFile ;
begin
  inherited;
  ArqINI := (ExtractFilePath(Application.ExeName) + '\Conf.ini');

  INI := TIniFile.Create(ArqINI);
  try
    INI.WriteString('SKIN','Style', cbbSkin.Items[cbbSkin.ItemIndex]);
    INI.WriteString('CONFIGURACAO','VariosEXE', IfThen(chkVariosEXE.Checked = True, 'S', 'N'));

    if (edtFonteGrid.Value > 0) then
      INI.WriteString('CONSULTA', 'GRID_FONTE', edtFonteGrid.Text);

  finally
    INI.Free ;
  end;
  Self.Close;
end;

procedure TfrmManSkins.cbbSkinChange(Sender: TObject);
begin
  inherited;
  TStyleManager.TrySetStyle(cbbSkin.Items[cbbSkin.ItemIndex]);
end;

procedure TfrmManSkins.FormShow(Sender: TObject);
var
  ArquivoINI : TIniFile;
  vPodeAbrir, vFonteGrid: string;
begin
  inherited;
  //tsDadosPrincipais.TabVisible := False;
  LoadSkin;

  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
  try
    vPodeAbrir := ArquivoINI.ReadString('CONFIGURACAO', 'VariosEXE', 'N');
    vFonteGrid := ArquivoINI.ReadString('CONSULTA', 'GRID_FONTE', vFonteGrid);
  finally
    ArquivoINI.Free;
  end;

  chkVariosEXE.Checked := (vPodeAbrir = 'S');

  if (StrToIntDef(vFonteGrid, 0) > 0) then
    edtFonteGrid.Text := vFonteGrid;
end;

procedure TfrmManSkins.LoadSkin;
var
  sstyles : string;
begin
  cbbSkin.Items.BeginUpdate;
  try
    cbbSkin.Items.Clear;
    for sstyles in TStyleManager.StyleNames do
      cbbSkin.Items.Add(sstyles);

    cbbSkin.Sorted := True;
    cbbSkin.ItemIndex := cbbSkin.Items.IndexOf(TStyleManager.ActiveStyle.Name);
  finally
    cbbSkin.Items.EndUpdate;
  end;
end;

procedure TfrmManSkins.LoadSkinTcx;
var
  j:integer;
begin
//  for j := 0 to Pred(GetExtendedStylePainters.Count) do
//    Properties.Items.Add(GetExtendedStylePainters.Names[j]);

end;

end.
