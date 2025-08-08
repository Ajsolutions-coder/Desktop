unit UnitfrmNovoRelatorio;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, ExtCtrls, StdCtrls, ACBrBase, ACBrEnterTab, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons,
  cxControls, cxContainer, cxEdit, cxCheckBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmNovoRelatorio = class(TForm)
    pnlDadosPrincipais: TPanel;
    lbl_nome: TLabel;
    lbl_descricao: TLabel;
    edt_nome: TEdit;
    edt_descricao: TEdit;
    pnlControles: TPanel;
    btnCancelar: TcxButton;
    btnSalvar: TcxButton;
    ACBrEnterTab1: TACBrEnterTab;
    chkExportar: TcxCheckBox;
    grgFiltrosApp: TGroupBox;
    pnlesq: TPanel;
    chkCliente: TcxCheckBox;
    chkPeriodo: TcxCheckBox;
    Panel1: TPanel;
    chkEmpresa: TcxCheckBox;
    chkVendedor: TcxCheckBox;
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    CodigoForm, TagNovoRel: integer;
    //codigoform = 1, 2 e 3
  end;
  var
    frmNovoRelatorio: TfrmNovoRelatorio;

implementation

uses UnitfrmGeradorRelatorio, SqlExpr, UDMGeradorRelatorios;

{$R *.dfm}

procedure TfrmNovoRelatorio.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TfrmNovoRelatorio.btnSalvarClick(Sender: TObject);
begin
  if (edt_nome.Text = '') then
  begin
    MessageDlg('Informe o Nome do Relatório!', mtWarning, [mbOK], 0);
    edt_nome.SetFocus;
    abort;
  end;
  ModalResult := mrOk;
end;

procedure TfrmNovoRelatorio.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = vk_ESCAPE) then
    btnCancelar.Click
  else
  if (key = vk_F12) then
    btnSalvar.Click;
end;

end.
