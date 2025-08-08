unit UManProdutoCores;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit, UDMProduto,
  UClassProduto, UClassGlobal, UDMProdCor, UManProdCor, UntPesquisar;

type
  TFrmManProdutoCores = class(TFrmManPadrao)
    Label1: TLabel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    Label11: TLabel;
    dbcbbPRDC_PROD_COR: TcxDBLookupComboBox;
    Label30: TLabel;
    btnAlterarCor: TSpeedButton;
    btnIncluirCor: TSpeedButton;
    btnPesquisarCor: TSpeedButton;
    edtEstoque: TJvCalcEdit;
    Label2: TLabel;
    dbedtESTOQUE_COR: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirCorClick(Sender: TObject);
    procedure btnAlterarCorClick(Sender: TObject);
    procedure btnPesquisarCorClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControleTela();
  public
    { Public declarations }
  end;

var
  FrmManProdutoCores: TFrmManProdutoCores;

implementation

{$R *.dfm}

procedure TFrmManProdutoCores.AjustarControleTela;
begin
  dbcbbPRDC_PROD_COR.Enabled := (Acao = 'I');
  btnIncluirCor.Enabled      := (Acao = 'I');
  btnAlterarCor.Enabled      := (Acao = 'I');
  btnPesquisarCor.Enabled    := (Acao = 'I');
  if (Acao = 'I') then
    dbcbbPRDC_PROD_COR.SetFocus
  else
    edtEstoque.SetFocus;

end;

procedure TFrmManProdutoCores.btnAlterarCorClick(Sender: TObject);
var
  vAberturaMarca: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTO_CORESPRDC_PROD_COR.AsInteger > 0))then
      Exit;
    vAberturaMarca.pInteger01 := DMProduto.fdqryTB_PRODUTO_CORESPRDC_PROD_COR.AsInteger;
    try
      FrmManProdCor := TFrmManProdCor.Create(Self, 'A', vAberturaMarca);
      FrmManProdCor.ShowModal;
    finally
      FrmManProdCor.Release;
    end;
    DMProdCor.fdqryPESQUISA_COR.Refresh;
  finally
    dbcbbPRDC_PROD_COR.SetFocus;
  end;
end;

procedure TFrmManProdutoCores.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Cor do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProduto.FinalizarCadastroProdCores('CAN', Acao, 0);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_CORES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoCores.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    UClassProduto.FinalizarCadastroProdCores('CON', Acao, edtEstoque.Value);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_CORES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoCores.btnIncluirCorClick(Sender: TObject);
var
  vAberturaCor: TParametro;
begin
  inherited;
  vAberturaCor.pInteger01 := 0;
  try
    FrmManProdCor := TFrmManProdCor.Create(Self, 'I', vAberturaCor);
    FrmManProdCor.ShowModal;
  finally
    FrmManProdCor.Release;
  end;
  // Refresh Cor Incluído ficar Acessivel no Produto
  DMProdCor.fdqryPESQUISA_COR.Refresh;
end;

procedure TFrmManProdutoCores.btnPesquisarCorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMProdCor.fdqryPESQUISA_COR, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cores de Produtos';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMProduto.fdqryTB_PRODUTO_CORESPRDC_PROD_COR.AsInteger := DMProdCor.fdqryPESQUISA_CORPCOR_ID.AsInteger;
      dbcbbPRDC_PROD_COR.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmManProdutoCores.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroProdCores(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_CORESPRDC_PRODUTO.AsInteger;
    ParametroAbertura.pInteger02 := DMProduto.fdqryTB_PRODUTO_CORESPRDC_PROD_COR.AsInteger;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_CORES), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoCores.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'Cor', dbcbbPRDC_PROD_COR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRDC_PROD_COR.SetFocus;
    Result := False;
    Exit;
  end;
  if ((Acao = 'I') and (UClassProduto.VerificarExistenciaCorProduto(DMProduto.fdqryTB_PRODUTO_CORESPRDC_PRODUTO.AsInteger,
                                                                    DMProduto.fdqryTB_PRODUTO_CORESPRDC_PROD_COR.AsInteger,
                                                                    DMProduto.fdtrnsProduto)))
  then
  begin
    mensagem := 'Produto já possui a Cor informada! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRDC_PROD_COR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
