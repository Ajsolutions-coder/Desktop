unit UManCupomFiscalItem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, JvBaseEdits,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue;

type
  TfrmManCupomFiscalItem = class(TFrmManPadrao)
    grpDadosItem: TGroupBox;
    dbedtCFII_SEQUENCIAL: TcxDBTextEdit;
    lbl9: TLabel;
    dbedtCFII_PRODUTO_DIGITADO: TcxDBTextEdit;
    lbl8: TLabel;
    edtDescricaoProduto: TcxTextEdit;
    lbl7: TLabel;
    dbedtCFII_UNIDADE: TcxDBTextEdit;
    lbl1: TLabel;
    dbcbbCFII_SITUACAO: TJvDBComboBox;
    lbl2: TLabel;
    dbedtCFII_QUANTIDADE: TJvDBCalcEdit;
    lbl13: TLabel;
    dbedtCFII_VALOR_UNITARIO: TJvDBCalcEdit;
    lbl10: TLabel;
    dbedtCFII_SUB_TOTAL: TJvDBCalcEdit;
    lbl11: TLabel;
    lbl3: TLabel;
    dbedtCFII_DESCONTO_ITEM: TJvDBCalcEdit;
    dbedtCFII_ACRESCIMO_ITEM: TJvDBCalcEdit;
    lbl4: TLabel;
    dbedtCFII_VALOR_TOTAL: TJvDBCalcEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtCFII_TRIBUTACAO: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(Situacao : string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
  public
    { Public declarations }
  end;

var
  frmManCupomFiscalItem: TfrmManCupomFiscalItem;

implementation

{$R *.dfm}

uses UDMCupomFiscal, UClassCupomFiscal, UClassGlobal, UClassProduto;

procedure TfrmManCupomFiscalItem.AjustarControlesTela(Situacao: string);
begin
  if (Situacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    CarregarDadosProduto;
    //dbcbbCFII_SITUACAO.SetFocus;
  end;
end;

procedure TfrmManCupomFiscalItem.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Item do Cupom Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCupomFiscal.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCupomFiscalItem.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Item do Cupom Fiscal?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCupomFiscal.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManCupomFiscalItem.CarregarDadosProduto;
var
  vProduto: TProduto;
begin
  if (dbedtCFII_PRODUTO_DIGITADO.Text = EmptyStr) then
    Exit;
  vProduto := UClassProduto.RetornarDadosProduto(DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TfrmManCupomFiscalItem.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCupomFiscal.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEMCFII_CUPOM_FISCAL.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCupomFiscal.fdqryTB_CUPOM_FISCAL_ITEM), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManCupomFiscalItem.ValidarCampos(var mensagem: string): Boolean;
begin
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', dbcbbCFID_PRO.Text)) then
//  begin
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbCFID_PRO.SetFocus;
//    Result := False;
//    Exit;
//  end;
//  Result := True;
end;

end.
