unit UManSetorMov;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp,
  dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.DBCtrls;

type
  TfrmManSetorMov = class(TFrmManPadrao)
    grp1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtTIPM_DESCRICAO: TcxDBTextEdit;
    dbedtTIPM_ID: TcxDBTextEdit;
    dbcbbTIPM_STATUS: TJvDBComboBox;
    Label21: TLabel;
    tsEmpresaCopia: TTabSheet;
    pnlEmpresa: TPanel;
    GroupBox1: TGroupBox;
    dbcbbTIPM_EMPRESA_COPIA: TcxDBLookupComboBox;
    tsPrecoUsar: TTabSheet;
    pnlEmpresa1: TPanel;
    dbrgrpTIPM_PRECO_USAR: TDBRadioGroup;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  frmManSetorMov: TfrmManSetorMov;

implementation

uses
  UDMSetorMov, UClassSetorMov, UClassGlobal;

{$R *.dfm}

{ TfrmManSetorMov }

procedure TfrmManSetorMov.AjustarControlesTela(pSituacao: string);
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := ((Acao = 'I') or (Acao = 'A'));
  pnlEmpresa.Enabled := ((Acao = 'I') or (Acao = 'A'));

  if not(TGlobal.GetInstance.EmpTipoEmpresa = 'B') then
  begin
    Self.Caption := 'Manutenção de Setor';
    tsEmpresaCopia.TabVisible := false;
    tsPrecoUsar.TabVisible := false;
  end;

end;

procedure TfrmManSetorMov.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' +
                    TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') +
                    ' do Setor?',
        mtConfirmation, mbYesNo, 0) = mrNo))
    then
      Exit;

    UClassSetorMov.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSetorMov.fdqryTB_SETOR_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSetorMov.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Setor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSetorMov.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSetorMov.fdqryTB_SETOR_MOV), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSetorMov.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassSetorMov.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela('SHOW');
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtTIPM_DESCRICAO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSetorMov.fdqryTB_SETOR_MOV), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManSetorMov.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICAO', dbedtTIPM_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtTIPM_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
