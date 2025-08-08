unit UManRCPEMov;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UDMRCPE, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvToolEdit, JvDBControls, Vcl.Mask, JvExMask, JvBaseEdits, cxTextEdit,
  cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, UClassRCPE, UClassGlobal;

type
  TFrmManRCPEMov = class(TFrmManPadrao)
    GroupBox2: TGroupBox;
    GroupBox1: TGroupBox;
    lbl12: TLabel;
    dbcbbRCPEM_ESP: TJvDBComboBox;
    Label14: TLabel;
    dbedtRCPEM_SERIE: TcxDBTextEdit;
    dbedtRCPEM_NUMERO: TcxDBTextEdit;
    Label1: TLabel;
    dbedtRCPEM_CFOP: TcxDBTextEdit;
    Label2: TLabel;
    Label13: TLabel;
    dbcbbRCPEM_SAIDA_ENT: TJvDBComboBox;
    dbedtRCPEM_COD: TcxDBTextEdit;
    Label3: TLabel;
    lbl22: TLabel;
    dbedtRCPEM_QTDE: TJvDBCalcEdit;
    Label4: TLabel;
    dbedtRCPEM_VALOR: TJvDBCalcEdit;
    Label5: TLabel;
    dbedtRCPEM_VALOR_IPI: TJvDBCalcEdit;
    Label18: TLabel;
    dbedtRCPEM_DATA: TJvDBDateEdit;
    dbedtRCPEP_PRODUTO: TcxDBTextEdit;
    Label6: TLabel;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    Label7: TLabel;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbedtRCPEM_QTDEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  FrmManRCPEMov: TFrmManRCPEMov;

implementation

{$R *.dfm}

procedure TFrmManRCPEMov.btnCancelarClick(Sender: TObject);
begin
  inherited;
  podeFechar := True;
  ModalResult := mrCancel;
end;

procedure TFrmManRCPEMov.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);
    podeFechar := True;
    ModalResult := mrOk;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManRCPEMov.dbedtRCPEM_QTDEExit(Sender: TObject);
begin
  inherited;
  try
    if (DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT.AsString <> 'I') then
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR.AsCurrency := TGlobal.GetInstance.Arredondar(DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_UN.AsCurrency
                                                                                                * DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsCurrency, 2)
    else
      DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR.AsCurrency := 0;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

function TFrmManRCPEMov.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENTRADA/SAÍDA', DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbRCPEM_SAIDA_ENT.SetFocus;
    Result := False;
    Exit;
  end;
  if not(DMRCPE.fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE.AsCurrency > 0) then
  begin
    mensagem := 'O campo obrigatório Quantidade deve ser maior que Zero - VERIFIQUE!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbRCPEM_SAIDA_ENT.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
