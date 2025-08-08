unit UManProdutoPromocao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits,
  JvDBControls, cxTextEdit, cxDBEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, cxButtons;

type
  TFrmManProdutoPromocao = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDG_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpPromocao: TGroupBox;
    Label9: TLabel;
    dbedtPRDM_VALOR_PROM: TJvDBCalcEdit;
    lbl23: TLabel;
    dbedtPRDM_QTDE_INI: TJvDBCalcEdit;
    Label1: TLabel;
    dbedtPRDM_QTDE_FIM: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManProdutoPromocao: TFrmManProdutoPromocao;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal;

procedure TFrmManProdutoPromocao.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Grade?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroPromocao('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoPromocao.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Grade do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroPromocao('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoPromocao.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroPromocao(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_GRADEPRDG_PRODUTO.AsInteger;
    if (Acao = 'I') then
      dbedtPRDM_QTDE_INI.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoPromocao.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_FIM.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório QTDE FINAL não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDM_QTDE_FIM.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_FIM.AsCurrency > DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_INI.AsCurrency) then
  begin
    mensagem := ' O campo obrigatório QTDE FINAL não pode ser maior que a QTDE INICIAL! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDM_QTDE_FIM.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMProduto.fdqryTB_PRODUTO_PROMOCAOPRDM_VALOR_PROM.AsCurrency > 0) then
  begin
    mensagem := ' O campo obrigatório PREÇO PROMOÇÃO não foi informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtPRDM_VALOR_PROM.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
