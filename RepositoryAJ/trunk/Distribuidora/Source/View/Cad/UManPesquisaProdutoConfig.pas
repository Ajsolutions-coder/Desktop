unit UManPesquisaProdutoConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinValentine, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinWXI, dxSkinXmas2008Blue, cxGraphics, dxUIAClasses,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  cxButtons, Vcl.ExtCtrls, system.IniFiles, cxControls, cxContainer, cxEdit,
  cxGroupBox, cxCheckGroup, System.StrUtils, cxCheckBox;

type
  TfrmManPesquisaProdutoConfig = class(TFrmManPadrao)
    chk1: TcxCheckGroup;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure Configurar;
    procedure LerConfiguracao;
  public
    { Public declarations }
  end;

var
  frmManPesquisaProdutoConfig: TfrmManPesquisaProdutoConfig;

implementation

{$R *.dfm}

{ TfrmManPesquisaProdutoConfig }

procedure TfrmManPesquisaProdutoConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManPesquisaProdutoConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  Configurar;
  Self.Close;
end;

procedure TfrmManPesquisaProdutoConfig.Configurar;
var
  ArquivoINI: TIniFile;
  CaminhoINI: string;

  procedure SaveCheck(Index: Integer; const Chave: string);
  begin
    ArquivoINI.WriteBool('PESQUISA_PRODUTO', Chave, chk1.States[Index] = cbsChecked);
  end;

begin
  CaminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(CaminhoINI);
  try
    SaveCheck(0,  'NORMAL');
    SaveCheck(1,  'VEICULO');
    SaveCheck(2,  'SERVICO');
    SaveCheck(3,  'GRADE');
    SaveCheck(4,  'MATERIA_PRIMA');
    SaveCheck(5,  'BALANCA');
    SaveCheck(6,  'PROD_ACABADO');
    SaveCheck(7,  'USO_CONSUMO');
    SaveCheck(8,  'RESTAURANTE');
    SaveCheck(9,  'GAS/COMBUSTIVEL');
    SaveCheck(10, 'MEDICAMENTOS');
  finally
    ArquivoINI.Free;
  end;
end;

procedure TfrmManPesquisaProdutoConfig.FormShow(Sender: TObject);
begin
  Acao := 'A';
  inherited;
  pnlDados.Enabled := True;
  chk1.SetFocus;
  LerConfiguracao;
end;

procedure TfrmManPesquisaProdutoConfig.LerConfiguracao;
var
  ArquivoINI: TIniFile;
  CaminhoINI: string;

  procedure SetCheck(Index: Integer; const Chave: string);
  begin
    if ArquivoINI.ReadBool('PESQUISA_PRODUTO', Chave, False) then
      chk1.States[Index] := cbsChecked
    else
      chk1.States[Index] := cbsUnchecked;
  end;

begin
  CaminhoINI := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(CaminhoINI);
  try
    SetCheck(0,  'NORMAL');
    SetCheck(1,  'VEICULO');
    SetCheck(2,  'SERVICO');
    SetCheck(3,  'GRADE');
    SetCheck(4,  'MATERIA_PRIMA');
    SetCheck(5,  'BALANCA');
    SetCheck(6,  'PROD_ACABADO');
    SetCheck(7,  'USO_CONSUMO');
    SetCheck(8,  'RESTAURANTE');
    SetCheck(9,  'GAS/COMBUSTIVEL');
    SetCheck(10, 'MEDICAMENTOS');
  finally
    ArquivoINI.Free;
  end;
end;

end.
