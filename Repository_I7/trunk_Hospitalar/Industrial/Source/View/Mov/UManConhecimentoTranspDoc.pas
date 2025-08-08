unit UManConhecimentoTranspDoc;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxBarBuiltInMenu, cxPC, JvBaseEdits, JvDBControls,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit,
  cxTextEdit, cxDBEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinscxPCPainter;

type
  TFrmManConhecimentoTranspDoc = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl49: TLabel;
    dbedtCTD_SEQUENCIA: TcxDBTextEdit;
    dbedtCTD_NOTA_FISCAL: TJvDBComboEdit;
    lbl9: TLabel;
    dbcbbCTD_TIPO: TJvDBComboBox;
    Label1: TLabel;
    dbedtCTD_NUMERO: TcxDBTextEdit;
    lbl5: TLabel;
    dbedtCTD_PESO: TJvDBCalcEdit;
    Label2: TLabel;
    dbedtCTD_VALOR_TOTAL: TJvDBCalcEdit;
    cxPageControl1: TcxPageControl;
    tsNFe: TcxTabSheet;
    pnlNFE: TPanel;
    lbl4: TLabel;
    dbedtCTD_CHAVE_ACESSO: TcxDBTextEdit;
    Label3: TLabel;
    dbedtCTD_PIN: TcxDBTextEdit;
    Label14: TLabel;
    lbl16: TLabel;
    dbedtCTD_SERIE: TcxDBTextEdit;
    dbcbbCTD_MODELO: TJvDBComboBox;
    tsNF: TcxTabSheet;
    tsOutrosDocs: TcxTabSheet;
    pnlNF: TPanel;
    pnlOutDocs: TPanel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManConhecimentoTranspDoc: TFrmManConhecimentoTranspDoc;

implementation

{$R *.dfm}

uses UDMConhecimentoTransporte, UClassConhecimentoTransp, UClassGlobal;

procedure TFrmManConhecimentoTranspDoc.AjustarControlesTela(pSituacao: string);
begin

end;

procedure TFrmManConhecimentoTranspDoc.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Documento no Conhecimento Transporte?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassConhecimentoTransp.FinalizarCadastroCTeDoc('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspDoc.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Documento do Conhecimen?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassConhecimentoTransp.FinalizarCadastroCTeDoc('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManConhecimentoTranspDoc.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassConhecimentoTransp.IniciarCadastroCTeDoc(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMConhecimentoTransp.fdqryLISTA_CONHECIMENTO_TRANSP_DOCS), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManConhecimentoTranspDoc.ValidarCampos(
  var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CHAVE DE ACESSO', DMConhecimentoTransp.fdqryTB_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCTD_CHAVE_ACESSO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
