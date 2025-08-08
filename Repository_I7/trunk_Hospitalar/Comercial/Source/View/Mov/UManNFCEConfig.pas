unit UManNFCEConfig;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxBarBuiltInMenu, cxCheckBox,
  cxDBEdit, JvBaseEdits, JvDBControls, cxPC, Vcl.StdCtrls, JvExStdCtrls,
  JvCombobox, JvDBCombobox, cxTextEdit, Vcl.Mask, JvExMask, JvToolEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvBaseDlg, JvSelectDirectory, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, dxGDIPlusClasses, cxMaskEdit, cxCalc, cxCurrencyEdit, Vcl.Printers,
  cxImageComboBox;

type
  TfrmManNFCEConfig = class(TFrmManPadrao)
    pnlConfNFe: TPanel;
    pnlDadosNFCe: TPanel;
    grp1: TGroupBox;
    lbl1: TLabel;
    dbedtEMPN_SERIE: TJvDBCalcEdit;
    dbedtNFCEC_DESCRICAO: TcxDBTextEdit;
    Label1: TLabel;
    JvSelectDirectory1: TJvSelectDirectory;
    dlgOpen: TOpenDialog;
    dbedtNFCEC_DATA_CADASTRO: TJvDBDateEdit;
    lblDataCadastro: TLabel;
    dbcbbNFCEC_STATUS: TJvDBComboBox;
    lblStatus: TLabel;
    dbedtNFCEC_ID: TcxDBTextEdit;
    lblCodigoECF: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;

  public
    { Public declarations }
  end;

var
  frmManNFCEConfig: TfrmManNFCEConfig;
  vAcaoPgto: string;

implementation

uses
  UClassGlobal,UDMBase, UClassNFCeConfig;

{$R *.dfm}


procedure TfrmManNFCEConfig.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
end;

procedure TfrmManNFCEConfig.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' da Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassNFCeConfig.FinalizarCadastroConfNFCe('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNFCeConfig.fdqryTB_NFCE_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCEConfig.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassNFCeConfig.FinalizarCadastroConfNFCe('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNFCeConfig.fdqryTB_NFCE_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNFCEConfig.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassNFCeConfig.IniciarCadastroConfNFCe(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbNFCEC_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMNFCeConfig.fdqryTB_NFCE_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManNFCEConfig.ValidarCampos(var mensagem: string): Boolean;
begin
//  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESTOQUE', dbcbbECF_QUAL_ESTOQUE_BAIXAR.Text)) then
//  begin
//    pgcECF.TabIndex := 0;
//    pgcManutencao.ActivePage := tsDadosPrincipais;
//    dbcbbECF_QUAL_ESTOQUE_BAIXAR.SetFocus;
//    Result := False;
//    Exit;
//  end;
  Result := True;
end;

end.
