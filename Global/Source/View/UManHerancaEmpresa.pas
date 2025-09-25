unit UManHerancaEmpresa;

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
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit, cxCheckBox, Vcl.Samples.Gauges, cxProgressBar;

type
  TfrmManHerancaEmpresa = class(TFrmManPadrao)
    grp1: TGroupBox;
    cbbEmpresa: TcxLookupComboBox;
    grp2: TGroupBox;
    chkClientes: TcxCheckBox;
    chkVendedor: TcxCheckBox;
    chkTransportador: TcxCheckBox;
    chkProdutos: TcxCheckBox;
    chkFornecedor: TcxCheckBox;
    chkTabelaPreco: TcxCheckBox;
    chkFormaPgto: TcxCheckBox;
    lblStatus: TLabel;
    gCliente: TcxProgressBar;
    gVendedor: TcxProgressBar;
    gTransportador: TcxProgressBar;
    gFornecedor: TcxProgressBar;
    gTabelaPreco: TcxProgressBar;
    gFormaPgto: TcxProgressBar;
    gProduto: TcxProgressBar;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManHerancaEmpresa: TfrmManHerancaEmpresa;

implementation

uses
  UDMEmpresa, UClassEmpresa, UntPesquisar, UClassGlobal, UClassHerancaEmpresa;

{$R *.dfm}


procedure TfrmManHerancaEmpresa.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManHerancaEmpresa.btnConfirmarClick(Sender: TObject);
var
  vEmpSelecionada: Integer;
begin
  inherited;
  //Seleciono a empresa que quero enviar os dados
  vEmpSelecionada := UClassHerancaEmpresa.RetornaDadosEmpresaHeranca(cbbEmpresa.Text);

  UClassHerancaEmpresa.IniciarProgresso;

  if (chkProdutos.Checked = True) then
    UClassHerancaEmpresa.ExportandoProdutos(vEmpSelecionada);

  if (chkClientes.Checked = True) then
    UClassHerancaEmpresa.ExportandoClienteGrupo(vEmpSelecionada);

  if (chkVendedor.Checked = True) then
    UClassHerancaEmpresa.ExportandoVendedor(vEmpSelecionada);

  if (chkTransportador.Checked = True) then
    UClassHerancaEmpresa.ExportandoTransportador(vEmpSelecionada);

  if (chkFornecedor.Checked = True) then
    UClassHerancaEmpresa.ExportandoFornecedor(vEmpSelecionada);

  if (chkTabelaPreco.Checked = True) then
    UClassHerancaEmpresa.ExportandoTabelaPreco(vEmpSelecionada);

  if (chkFormaPgto.Checked = True) then
    UClassHerancaEmpresa.ExportandoFormaPgto(vEmpSelecionada);
end;

procedure TfrmManHerancaEmpresa.FormShow(Sender: TObject);
begin
  inherited;
  UClassEmpresa.AbrirQueryLista;
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := False;
  DMEmpresa.fdqryLISTA_EMPRESA.Filter := 'emp_id <> ' + QuotedStr(IntToStr(TGlobal.GetInstance.EmpId));
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := True;
end;

end.
