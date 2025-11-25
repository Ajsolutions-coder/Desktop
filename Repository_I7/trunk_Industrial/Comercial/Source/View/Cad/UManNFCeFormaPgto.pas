unit UManNFCeFormaPgto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxTextEdit, cxDBEdit, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  cxMaskEdit, cxDropDownEdit, cxCalc, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray;

type
  TfrmManNFCeFormaPgto = class(TFrmManPadrao)
    lblCodigo: TLabel;
    lblDescricao: TLabel;
    lblStatus: TLabel;
    Label2: TLabel;
    dbedtNFCEF_ID: TcxDBTextEdit;
    dbedtNFCEF_DESCRICAO: TcxDBTextEdit;
    dbcbbNFCEF_STATUS: TJvDBComboBox;
    dbcbbNFCEF_PADRAO: TJvDBComboBox;
    Label4: TLabel;
    dbcbbNFCEF_TEF: TJvDBComboBox;
    Label5: TLabel;
    dbcbbNFCEF_PARCELAR: TJvDBComboBox;
    Label3: TLabel;
    dbcbbNFCEF_VINCULADO: TJvDBComboBox;
    dbcbbNFCEF_ESPECIE_MOEDA: TJvDBComboBox;
    lbl6: TLabel;
    Label6: TLabel;
    dbedtNFCEF_MAX_PARCELAR: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbNFCEF_PARCELARChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManNFCeFormaPgto: TfrmManNFCeFormaPgto;

implementation

{$R *.dfm}

uses UClassGlobal, UDMNFCeConfig, UClassNFCeConfig;

{ TfrmECFFormaPgto }

procedure TfrmManNFCeFormaPgto.AjustarControlesTela;
begin
  pnlDados.Enabled                := True;
  pgcManutencao.ActivePage        := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled      := (Acao = 'I') or (Acao = 'A');
  dbedtNFCEF_DESCRICAO.Enabled    := (Acao = 'I');
  dbcbbNFCEF_VINCULADO.Enabled    := (Acao = 'I');
  dbedtNFCEF_MAX_PARCELAR.Enabled := (DMNFCeConfig.fdqryTB_NFCE_PGTONFCEF_PARCELAR.AsString = 'S');
end;

procedure TfrmManNFCeFormaPgto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNFCeConfig.FinalizarCadastroPgtoNFCe('CAN', Acao, False);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNFCeConfig.fdqryTB_NFCE_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCeFormaPgto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNFCeConfig.FinalizarCadastroPgtoNFCe('CON', Acao, (Acao = 'I'));
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNFCeConfig.fdqryTB_NFCE_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCeFormaPgto.dbcbbNFCEF_PARCELARChange(Sender: TObject);
begin
  inherited;
  dbedtNFCEF_MAX_PARCELAR.Enabled := (DMNFCeConfig.fdqryTB_NFCE_PGTONFCEF_PARCELAR.AsString = 'S');
end;

procedure TfrmManNFCeFormaPgto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNFCeConfig.IniciarCadastroPgtoNFCe(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbNFCEF_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNFCeConfig.fdqryTB_NFCE_PGTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManNFCeFormaPgto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICÃO', dbedtNFCEF_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFCEF_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESPÉCIE MOEDA', dbcbbNFCEF_ESPECIE_MOEDA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNFCEF_ESPECIE_MOEDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PADRÃO', dbcbbNFCEF_PADRAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNFCEF_PADRAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PARCELAR', dbcbbNFCEF_PARCELAR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNFCEF_PARCELAR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QTDE MAX', dbedtNFCEF_MAX_PARCELAR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtNFCEF_MAX_PARCELAR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VINCULADO', dbcbbNFCEF_VINCULADO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNFCEF_VINCULADO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TEF', dbcbbNFCEF_TEF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbNFCEF_TEF.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
