unit UFtrSuporteTecnico;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask, cxTextEdit, JvExStdCtrls,
  JvCombobox, dxSkinsCore, dxSkinBasic, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkroom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringtime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinTheBezier, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint, dxSkinWXI,
  dxSkinXmas2008Blue, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TFrmFtrSuporteTecnico = class(TFrmManPadrao)
    pnl1: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    cbbData: TJvComboBox;
    pnl2: TPanel;
    grpCliente: TGroupBox;
    edtCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpContato: TGroupBox;
    edtContato: TJvComboEdit;
    edtNomeVendedor: TcxTextEdit;
    GroupBox3: TGroupBox;
    cbbLocal: TJvComboBox;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    cbbSoftware: TJvComboBox;
    grpTransportador: TGroupBox;
    edtFormulario: TJvComboEdit;
    edtNomeTransportador: TcxTextEdit;
    grpCodigoPedido: TGroupBox;
    edtVersao: TcxTextEdit;
    GroupBox2: TGroupBox;
    cbbCategoria: TJvComboBox;
    grpProduto: TGroupBox;
    edtUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros();
  public
    { Public declarations }
  end;

var
  FrmFtrSuporteTecnico: TFrmFtrSuporteTecnico;
  vStatus, vUsuario, vCliente, vContato, vCodigoPedido, vCategoria, vSoftware, vVersao, vFormulario, vLocal, vTipoData: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassSuporteTecnico, UClassGlobal;

procedure TFrmFtrSuporteTecnico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmFtrSuporteTecnico.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros();
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;
    UClassSuporteTecnico.FiltrarQuery(vStatus, vUsuario, vCliente, vContato, vCategoria, vSoftware, vVersao, vFormulario, vLocal, vTipoData, vDataInicial, vDataFinal);
    Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmFtrSuporteTecnico.PreencherFiltros;
begin
  vStatus          := EmptyStr;
  vTipoData        := EmptyStr;
  vUsuario         := EmptyStr;
  vCliente         := EmptyStr;
  vContato         := EmptyStr;
  vCategoria       := EmptyStr;
  vSoftware        := EmptyStr;
  vVersao          := EmptyStr;
  vFormulario       := EmptyStr;
  vDataInicial     := 0;
  vDataFinal       := 0;

//  TODOS
//  ABERTO
//  ESPERA
//  FINALIZADO
//  CANCELADO

  case cbbStatus.ItemIndex of
    0 : vStatus := EmptyStr;
    1 : vStatus := 'A';
    2 : vStatus := 'E';
    3 : vStatus := 'F';
    4 : vStatus := 'C';
  end;

  case cbbLocal.ItemIndex of
    0 : vLocal := EmptyStr;
    1 : vLocal := 'S';
    2 : vLocal := 'V';
  end;

  if (edtUsuario.Text <> EmptyStr) then
    vUsuario := edtUsuario.Text;

  case cbbData.ItemIndex of
    0 : vTipoData := 'EMISSAO';
    1 : vTipoData := 'TERMINO';
  end;

  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  case cbbCategoria.ItemIndex of
    0 : vCategoria := EmptyStr;
    1 : vCategoria := 'DUVIDA';
    2 : vCategoria := 'ERRO';
    3 : vCategoria := 'ATUALIZACAO';
    4 : vCategoria := 'OUTROS';
   end;

  case cbbSoftware.ItemIndex of
    0 : vSoftware := EmptyStr;
    1 : vSoftware := 'RETAGUARDA';
    2 : vSoftware := 'FRENTE FISCAL';
    3 : vSoftware := 'MINAS RIO';
    4 : vSoftware := 'TABLET';
    5 : vSoftware := 'CONFIGURA';
    6 : vSoftware := 'BACKUP';
    7 : vSoftware := 'ATUALIZA';
  end;

  if (edtVersao.Text <> EmptyStr) then
    vVersao := edtVersao.Text;
//
  if (edtFormulario.Text <> EmptyStr) then
    vFormulario := edtFormulario.Text;

  if (edtCliente.Text <> EmptyStr) then
    vCliente := edtCliente.Text;

  if (edtContato.Text <> EmptyStr) then
    vContato := edtContato.Text;

end;

end.
