unit UManPermissoesECF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  JvExStdCtrls, JvCombobox, JvDBCombobox, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxTextEdit, cxDBEdit,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxImageComboBox,
  dxGDIPlusClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCheckBox, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, dxDateRanges, dxScrollbarAnnotations,
  cxButtons, dxSkinWXI, dxUIAClasses;

type
  TfrmManPermissoesECF = class(TFrmManPadrao)
    grpCliente: TGroupBox;
    Label3: TLabel;
    Label6: TLabel;
    Label21: TLabel;
    dbedtPER_DATA_CADASTRO: TJvDBDateEdit;
    dbcbbPER_STATUS: TJvDBComboBox;
    tsAuditoria: TTabSheet;
    pnlAuditoria: TPanel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView1AUD_ACAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1AUD_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdbtblvwCadastroDBTableView2: TcxGridDBTableView;
    cxgrdbclmnCadastroDBTableView2AUDI_CAMPO_DESC: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_ANTIGO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView2AUDI_VALOR_NOVO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdlvlCadastroLevel2: TcxGridLevel;
    pnlLegenda: TPanel;
    grpLegenda: TGroupBox;
    img2: TImage;
    img3: TImage;
    lbl1: TLabel;
    lbl2: TLabel;
    cbbPER_ID: TcxDBLookupComboBox;
    grpPermissoes: TGroupBox;
    cxdbchckbxPER_ABRIR_GAVETA: TcxDBCheckBox;
    cxdbchckbxPER_CANCELAR_CUPOM: TcxDBCheckBox;
    cxdbchckbxPER_CANCELAR_ITEM: TcxDBCheckBox;
    cxdbchckbxPER_DESCONTO_CUPOM: TcxDBCheckBox;
    cxdbchckbxPER_DESCONTO_ITEM: TcxDBCheckBox;
    cxdbchckbxPER_FECHAMENTO_CAIXA: TcxDBCheckBox;
    cxdbchckbxPER_LEITURA_X: TcxDBCheckBox;
    cxdbchckbxPER_LIBERAR_VENDA: TcxDBCheckBox;
    cxdbchckbxPER_SAIR_SISTEMA: TcxDBCheckBox;
    cxdbchckbxPER_SANGRIA: TcxDBCheckBox;
    cxdbchckbxPER_SUPRIMENTO: TcxDBCheckBox;
    cxdbchckbxPER_REDUCAO_Z: TcxDBCheckBox;
    dbedtPER_SENHA: TcxDBTextEdit;
    Label1: TLabel;
    chckPER_LIBERAR_LIMITE: TcxDBCheckBox;
    chckPER_FILTRAR_VENDA: TcxDBCheckBox;
    chckPER_ALTERAR_PRECO: TcxDBCheckBox;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela;
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManPermissoesECF: TfrmManPermissoesECF;

implementation

{$R *.dfm}

uses UClassGlobal, UClassPermissoesECF, UDMPermissoesECF, UDMAuditoria,
  UDMUsuario;

{ TFrmManSenhaLiberacao }

procedure TfrmManPermissoesECF.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;

  // Habilitar aba de auditoria se Usuário tiver acesso ao formulário de Movimentação de Auditoria
  tsAuditoria.TabVisible := TGlobal.GetInstance.HabilitarFuncoesForm('act_Mov_Auditoria').pNomeAcao <> EmptyStr;
end;

procedure TfrmManPermissoesECF.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Permissão do ECF?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassPermissoesECF.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPermissoesECF.fdqryTB_PERMISSOES_ECF), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManPermissoesECF.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem))) then
      raise Exception.Create(mensagem);

    if ((Acao = 'E') and (MessageDlg('Deseja excluir a Permissão do ECF?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    if ((Acao = 'I') And (UClassPermissoesECF.VerificaDuplicidadePermissoes(DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_SENHA.AsString) = True)) then
    if (Acao = 'I') and UClassPermissoesECF.VerificaDuplicidadePermissoes(DMPermissoesECF.fdqryTB_PERMISSOES_ECFPER_SENHA.AsString) = True then
      Exit;

    UClassPermissoesECF.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPermissoesECF.fdqryTB_PERMISSOES_ECF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPermissoesECF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManPermissoesECF.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPermissoesECF.IniciarCadastro(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbPER_STATUS.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPermissoesECF.fdqryTB_PERMISSOES_ECF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;

end;

function TfrmManPermissoesECF.ValidarCampos(var mensagem: string): Boolean;
begin
  If not(TGlobal.GetInstance.ValidarCampos(mensagem, 'USUARIO', cbbPER_ID.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    cbbPER_ID.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
