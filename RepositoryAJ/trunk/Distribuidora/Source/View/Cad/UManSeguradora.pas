unit UManSeguradora;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  cxMaskEdit, cxDBEdit, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  cxCheckBox;

type
  TfrmManSeguradora = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    dbedtSEG_NOME: TcxDBTextEdit;
    dbedtSEG_ID: TcxDBTextEdit;
    dbcbbSEG_STATUS: TJvDBComboBox;
    cxdbmskdtSEG_CNPJ: TcxDBMaskEdit;
    dbedtSEG_APOLICE: TcxDBTextEdit;
    Label1: TLabel;
    dbedtSEG_AVERBACAO: TcxDBTextEdit;
    dbchkSEG_PRINCIPAL: TcxDBCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbchkSEG_PRINCIPALExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManSeguradora: TfrmManSeguradora;

implementation

uses
  UClassSeguradora, UDMSeguradora, UClassGlobal;

{$R *.dfm}

{ TfrmManSeguradora }

procedure TfrmManSeguradora.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Seguradora?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassSeguradora.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSeguradora.fdqryTB_SEGURADORA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSeguradora.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // se Empresa herda de outra empresa então não pode Alterar nem Incluir nem Excluir
    if (Acao <> 'V') and (TGlobal.GetInstance.EmpcHerda = 'S') and (TGlobal.GetInstance.EmpcHerdaProduto = 'S') then
      raise Exception.Create('Não é possível aplicar essa ação pois essa empresa herda os produtos de outra empresa - VERIFIQUE!');
    //.......................................................................................................

    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Seguradora?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassSeguradora.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSeguradora.fdqryTB_SEGURADORA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManSeguradora.dbchkSEG_PRINCIPALExit(Sender: TObject);
var
  vSeguradora: TSeguradora;
begin
  vSeguradora := UClassSeguradora.RetornarSeguradoraPrincipal;
  try
    // Se encontrou uma natureza padrao e ela não for a que esta sendo editada altera a natureza encontrada
    if (vSeguradora.SegId > 0) and (vSeguradora.SegId <> DMSeguradora.fdqryTB_SEGURADORASEG_ID.AsInteger)then
    begin
      if ((MessageDlg('A Seguradora: ' + IntToStr(vSeguradora.SegId) + ' - ' + vSeguradora.SegNome + sLineBreak +
                     ' já está definida como padrão.' + sLineBreak +
                     'Tem certeza que deseja trocar Natureza padrão?', mtConfirmation, mbYesNo, 0) = mrNo))
      then
      begin
        dbchkSEG_PRINCIPAL.Checked := False;
        Exit;
      end;
      // Desmarca NatOp Padrao encontrada
      UClassSeguradora.AlterarSeguradoraPrincipal(vSeguradora.SegId, 'N');
    end;
  finally
    FreeAndNil(vSeguradora);
  end;
end;

procedure TfrmManSeguradora.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Seguradora';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_SEGURADORA', 'pseg_empresa');

    UClassSeguradora.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbSEG_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMSeguradora.fdqryTB_SEGURADORA), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManSeguradora.ValidarCampos(var mensagem: string): Boolean;
begin
  if (DMSeguradora.fdqryTB_SEGURADORASEG_STATUS.AsString = 'I') and (DMSeguradora.fdqryTB_SEGURADORASEG_PRINCIPAL.AsString = 'S') then
  begin
    mensagem := 'Seguradora Inativa não pode ser informada como principal - Verifique!';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbSEG_STATUS.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'STATUS', dbcbbSEG_STATUS.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbSEG_STATUS.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'APOLICE', dbedtSEG_APOLICE.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSEG_APOLICE.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtSEG_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtSEG_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'CNPJ', cxdbmskdtSEG_CNPJ.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cxdbmskdtSEG_CNPJ.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
