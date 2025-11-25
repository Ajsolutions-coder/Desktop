unit UManPedidoCompraImportarProdutos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxGroupBox,
  cxRadioGroup, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManPedidoCompraImportarProdutos = class(TFrmManPadrao)
    grpGrupo: TGroupBox;
    btnPesquisarGrupo: TSpeedButton;
    cbbGrupo: TcxLookupComboBox;
    grpMarca: TGroupBox;
    btnPesquisarMarca: TSpeedButton;
    cbbMarca: TcxLookupComboBox;
    grpAcimaMinimo: TGroupBox;
    lbl1: TLabel;
    edtAcimaMinimo: TJvCalcEdit;
    grpOpcoesProdutos: TGroupBox;
    rdgrpOpcoesProduto: TcxRadioGroup;
    grpOpcoesQtde: TGroupBox;
    rdgrpOpcoesQtde: TcxRadioGroup;
    grpTipoEstoque: TGroupBox;
    rdgrpTipoEstoque: TcxRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManPedidoCompraImportarProdutos: TFrmManPedidoCompraImportarProdutos;
  vGrupo, vMarca, vTipoEstoque, vOpcaoProduto, vOpcaoQtde: Integer;
  vAcimaMinimo: Currency;

implementation

{$R *.dfm}

uses UDMProdGrupo, UDMProdMarca, UClassPedidoCompra, UClassGlobal;

procedure TFrmManPedidoCompraImportarProdutos.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TFrmManPedidoCompraImportarProdutos.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;
    if (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    UClassPedidoCompra.ImportarProdutos(vGrupo, vMarca, vTipoEstoque, vOpcaoProduto, vOpcaoQtde , vAcimaMinimo);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManPedidoCompraImportarProdutos.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassPedidoCompra.FecharQueryLookupImportarProdutos;
end;

procedure TFrmManPedidoCompraImportarProdutos.FormShow(Sender: TObject);
begin
  inherited;
  // Abrir Lokups
  UClassPedidoCompra.AbrirQueryLookupImportarProdutos();
end;

procedure TFrmManPedidoCompraImportarProdutos.PreencherFiltros;
begin
  if (cbbGrupo.Text <> EmptyStr) then
    vGrupo   := cbbGrupo.Properties.ListSource.DataSet.FieldByName('pgru_id').AsInteger
  else
    vGrupo := 0;

  if (cbbMarca.Text <> EmptyStr) then
    vMarca   := cbbMarca.Properties.ListSource.DataSet.FieldByName('pmar_id').AsInteger
  else
    vMarca := 0;

  vTipoEstoque  := rdgrpTipoEstoque.ItemIndex;
  vOpcaoProduto := rdgrpOpcoesProduto.ItemIndex;
  vOpcaoQtde    := rdgrpOpcoesQtde.ItemIndex;
  vAcimaMinimo  := edtAcimaMinimo.Value;
end;

function TFrmManPedidoCompraImportarProdutos.ValidarCampos(
  var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
