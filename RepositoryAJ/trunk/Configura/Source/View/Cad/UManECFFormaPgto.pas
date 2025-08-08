unit UManECFFormaPgto;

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
  TfrmManECFFormaPgto = class(TFrmManPadrao)
    lblCodigo: TLabel;
    lblDescricao: TLabel;
    lblStatus: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    dbedtECFF_ID: TcxDBTextEdit;
    dbedtECFF_DESCRICAO: TcxDBTextEdit;
    dbcbbECFF_STATUS: TJvDBComboBox;
    dbedtECFF_INDICE: TcxDBTextEdit;
    dbcbbECFF_PADRAO: TJvDBComboBox;
    Label4: TLabel;
    dbcbbECFF_TEF: TJvDBComboBox;
    Label5: TLabel;
    dbcbbECFF_PARCELAR: TJvDBComboBox;
    Label3: TLabel;
    dbcbbECFF_VINCULADO: TJvDBComboBox;
    dbcbbECFF_ESPECIE_MOEDA: TJvDBComboBox;
    lbl6: TLabel;
    Label6: TLabel;
    dbedtECFF_MAX_PARCELAR: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure dbcbbECFF_PARCELARChange(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManECFFormaPgto: TfrmManECFFormaPgto;

implementation

{$R *.dfm}

uses UClassGlobal, UClassECFFormaPgto, UDMECF;

{ TfrmECFFormaPgto }

procedure TfrmManECFFormaPgto.AjustarControlesTela;
begin
  pnlDados.Enabled            := True;
  pgcManutencao.ActivePage    := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled  := (Acao = 'I') or (Acao = 'A');
  dbedtECFF_DESCRICAO.Enabled := (Acao = 'I');
  dbcbbECFF_VINCULADO.Enabled := (Acao = 'I');
  dbedtECFF_MAX_PARCELAR.Enabled := (DMECF.fdqryTB_ECF_FORMA_PGTOECFF_PARCELAR.AsString = 'S');
  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  //tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TfrmManECFFormaPgto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassECFFormaPgto.FinalizarCadastro('CAN', Acao, False);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_FORMA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECFFormaPgto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Forma de Pagamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassECFFormaPgto.FinalizarCadastro('CON', Acao, (Acao = 'I'));
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_FORMA_PGTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManECFFormaPgto.dbcbbECFF_PARCELARChange(Sender: TObject);
begin
  inherited;
  dbedtECFF_MAX_PARCELAR.Enabled := (DMECF.fdqryTB_ECF_FORMA_PGTOECFF_PARCELAR.AsString = 'S');
end;

procedure TfrmManECFFormaPgto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassECFFormaPgto.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbECFF_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMECF.fdqryTB_ECF_FORMA_PGTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManECFFormaPgto.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRICÃO', dbedtECFF_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtECFF_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ESPÉCIE MOEDA', dbcbbECFF_ESPECIE_MOEDA.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECFF_ESPECIE_MOEDA.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PADRÃO', dbcbbECFF_PADRAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECFF_PADRAO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PARCELAR', dbcbbECFF_PARCELAR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECFF_PARCELAR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'QTDE MAX', dbedtECFF_MAX_PARCELAR.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtECFF_MAX_PARCELAR.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'VINCULADO', dbcbbECFF_VINCULADO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECFF_VINCULADO.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'TEF', dbcbbECFF_TEF.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbECFF_TEF.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
