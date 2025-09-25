unit UManEnviarEmail;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  cxControls, cxContainer, cxEdit, cxTextEdit, cxGroupBox, cxRadioGroup,
  Vcl.StdCtrls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  cxButtons, Vcl.ComCtrls, Vcl.ExtCtrls, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, Data.DB, cxDBData, cxImage,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxMemo, Vcl.Buttons, dxLayoutLookAndFeels,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, dxLayoutContainer,
  cxGridViewLayoutContainer, cxGridLayoutView, cxGridDBLayoutView,
  cxGridCustomLayoutView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, dxLayoutControl, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxScrollbarAnnotations, INiFiles;

type
  TFrmManEnviaEmail = class(TFrmManPadrao)
    pnlLeft: TPanel;
    grp2: TGroupBox;
    rdgrpOpcoes: TcxRadioGroup;
    grpDestinatario: TGroupBox;
    btnIncluirDestinatario: TSpeedButton;
    btnExcluiDestinatario: TSpeedButton;
    mmoListaDestinatarios: TcxMemo;
    edtDestinatarioEmail: TcxTextEdit;
    grpEmail: TGroupBox;
    lbl4: TLabel;
    lbl6: TLabel;
    mmoMensagem: TcxMemo;
    btnPesquisarAssuntos: TSpeedButton;
    dlgOpen: TOpenDialog;
    cbbAssunto: TcxLookupComboBox;
    lbl8: TLabel;
    btnAnexar: TSpeedButton;
    btnExcluirAnexo: TSpeedButton;
    mmoListaAnexos: TcxMemo;
    cbJPG: TCheckBox;
    btnIncluirAssunto: TSpeedButton;
    btnAlterarAssunto: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure rdgrpOpcoesPropertiesEditValueChanged(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnIncluirDestinatarioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnAnexarClick(Sender: TObject);
    procedure btnExcluirAnexoClick(Sender: TObject);
    procedure btnPesquisarAssuntosClick(Sender: TObject);
    procedure btnExcluiDestinatarioClick(Sender: TObject);
    procedure edtDestinatarioEmailKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbbAssuntoPropertiesEditValueChanged(Sender: TObject);
    procedure btnIncluirAssuntoClick(Sender: TObject);
    procedure btnAlterarAssuntoClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(pSituacao: String);
    procedure CarregarDadosAssunto(pAssunto: integer);
    procedure SalvarEmailTransportadoraIni;
    procedure BuscarEmailTransportadoraIni;

  public
    { Public declarations }
     var
      vListaDestinatarios, vListaAnexos: TStringList;
      vTabela, vTabelaDescricao: String;
  end;

var
  FrmManEnviaEmail: TFrmManEnviaEmail;

implementation

{$R *.dfm}

uses UDMEmpresa, UClassGlobal, UDMBase, UClassAssuntoEmail, UntPesquisar,
  UDMAssuntoEmail, UManAssuntoEmail;

procedure TFrmManEnviaEmail.AjustarControlesTela(pSituacao: String);
begin
  if (pSituacao = 'SHOW') then
  begin
    tsDadosPrincipais.TabVisible := False;
    tsDadosPrincipais.Visible := True;
    edtDestinatarioEmail.Enabled         := False;
    vListaDestinatarios.Text := ParametroAbertura.pString01;
    mmoListaDestinatarios.Lines := vListaDestinatarios;
    rdgrpOpcoes.SetFocus;

    if ParametroAbertura.pString02 = 'Celular' then
    begin
        FrmManEnviaEmail.Caption := 'Enviar Mensagem por WhatsApp do Cliente: ' + ParametroAbertura.pString03;
        lbl8.visible := false;
        mmoListaAnexos.visible := false;
        btnanexar.visible := false;
        btnExcluirAnexo.visible := false;
//        rdgrpOpcoes.visible := false;
        rdgrpOpcoes.Properties.Items[2].Caption := 'Informar celular';
        grpemail.caption := 'WhatsApp';
        edtDestinatarioEmail.Enabled  := true;
    end;

  end
  else
  if (pSituacao = 'DEST') then
  begin
    mmoListaDestinatarios.Clear;
    mmoListaDestinatarios.Lines := vListaDestinatarios;
    edtDestinatarioEmail.clear;
  end
  else
  if (pSituacao = 'ANEXO') then
  begin
    mmoListaAnexos.Clear;
    mmoListaAnexos.Lines := vListaAnexos;
  end;
end;

procedure TFrmManEnviaEmail.btnAlterarAssuntoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAILMAIL_ID.AsInteger > 0))then
      Exit;
    vAbertura.pInteger01 := DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAILMAIL_ID.AsInteger;
    try
      FrmManAssuntoEmail := TFrmManAssuntoEmail.Create(Self, 'A', vAbertura);
      FrmManAssuntoEmail.ShowModal;
    finally
      FrmManAssuntoEmail.Release;
    end;
    DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.Refresh;
  finally
    cbbAssunto.SetFocus;
  end;
end;

procedure TFrmManEnviaEmail.btnAnexarClick(Sender: TObject);
begin
  inherited;
  dlgOpen.Title := 'Selecione um arquivo para ser Anexado';
  dlgOpen.InitialDir := ExtractFileDir(application.ExeName);
  if dlgOpen.Execute then
   begin
     vListaAnexos.Add(dlgOpen.FileName);
     AjustarControlesTela('ANEXO');
   end;
   SetForegroundWindow(Handle);
end;

procedure TFrmManEnviaEmail.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (rdgrpOpcoes.ItemIndex > 0) and (Trim(mmoListaDestinatarios.Lines.Text) = EmptyStr) then
      raise Exception.Create('Informe o e-mail do Destinatário.');

    Self.ParametroAbertura.pString01 := Trim(mmoListaDestinatarios.Lines.Text);
    Self.ParametroAbertura.pInteger01 := rdgrpOpcoes.ItemIndex;
    ModalResult := mrOk;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TFrmManEnviaEmail.btnExcluiDestinatarioClick(Sender: TObject);
begin
  inherited;
  vListaDestinatarios.Delete(vListaDestinatarios.Count - 1);
  AjustarControlesTela('DEST');
end;

procedure TFrmManEnviaEmail.btnExcluirAnexoClick(Sender: TObject);
begin
  inherited;
  if (vListaAnexos.Count = 1) then
    Exit;
  vListaAnexos.Delete(vListaAnexos.Count - 1);
  AjustarControlesTela('ANEXO');
end;

procedure TFrmManEnviaEmail.btnFecharClick(Sender: TObject);
begin
  podeFechar := True;
  ModalREsult := mrCancel;
end;

procedure TFrmManEnviaEmail.btnIncluirAssuntoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    FrmManAssuntoEmail := TFrmManAssuntoEmail.Create(Self, 'I', vAbertura);
    FrmManAssuntoEmail.ShowModal;
  finally
    FrmManAssuntoEmail.Release;
  end;
  // Refresh Grupo Incluído ficar Acessivel no Produto
  DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL.Refresh;
end;

procedure TFrmManEnviaEmail.btnIncluirDestinatarioClick(Sender: TObject);
begin
  inherited;
  if (edtDestinatarioEmail.Text <> EmptyStr)then
    vListaDestinatarios.Add(Trim(edtDestinatarioEmail.Text));
  AjustarControlesTela('DEST');
  edtDestinatarioEmail.SetFocus;
end;

procedure TFrmManEnviaEmail.btnPesquisarAssuntosClick(Sender: TObject);
var
  vRetorno: Integer;
begin
  inherited;
  try
    UClassAssuntoEmail.AbrirQueryPesquisa(vTabela);
    FrmPesquisar := TFrmPesquisar.Create(Self, DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAIL, 600, 600);
    try
//      FrmPesquisar.btnLimpar.Visible := True;
      FrmPesquisar.Caption := 'Pesquisar Assuntos de E-mails';
      FrmPesquisar.vParametro.pString01 := vTabela;
//      FrmPesquisar.vParametro.pString02 := vTabelaDescricao;
      vRetorno := FrmPesquisar.ShowModal;
      if (vRetorno = mrOk) then
      begin
        CarregarDadosAssunto(DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAILMAIL_ID.AsInteger);
        cbbAssunto.SetFocus;
      end
      else
      if (vRetorno = mrNo) then
      begin
        cbbAssunto.Clear;
        mmoMensagem.Clear;
        cbbAssunto.SetFocus;
      end;
    finally
      FreeAndNil(FrmPesquisar);
      UClassAssuntoEmail.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManEnviaEmail.CarregarDadosAssunto(pAssunto: integer);
var
  vAssunto: TAssuntoEmail;
begin
  vAssunto := UClassAssuntoEmail.RetornaDadosAssunto(pAssunto);
  try
    cbbAssunto.Text := vAssunto.MailAssunto;
    mmoMensagem.Text := vAssunto.MailMensagem;
  finally
    FreeAndNil(vAssunto);
  end;
end;

procedure TFrmManEnviaEmail.cbbAssuntoPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if (cbbAssunto.ItemIndex > -1) then
    CarregarDadosAssunto(DMAssuntoEmail.fdqryPESQUISA_ASSUNTO_EMAILMAIL_ID.AsInteger);
end;

procedure TFrmManEnviaEmail.edtDestinatarioEmailKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_RETURN) and (Trim(edtDestinatarioEmail.Text) <> EmptyStr) then
  begin
    btnIncluirDestinatario.Click;
  end;
end;

procedure TFrmManEnviaEmail.FormCreate(Sender: TObject);
begin
  inherited;
  vListaDestinatarios := TStringList.Create;
  vListaAnexos := TStringList.Create;
end;

procedure TFrmManEnviaEmail.FormDestroy(Sender: TObject);
begin
  inherited;
  FreeAndNil(vListaDestinatarios);
  FreeAndNil(vListaAnexos);

  if ParametroAbertura.pString02 = 'T' then
    SalvarEmailTransportadoraIni;
end;

procedure TFrmManEnviaEmail.FormShow(Sender: TObject);
begin
  inherited;
  UClassAssuntoEmail.AbrirQueryPesquisa(vTabela);
  btnCancelar.Visible       := False;
  btnConfirmar.Visible     := True;
  btnFechar.Visible        := True;
  AjustarControlesTela('SHOW');
  if ParametroAbertura.pstring02 = 'T' then
  begin
     BuscarEmailTransportadoraIni;
  end;
end;

procedure TFrmManEnviaEmail.rdgrpOpcoesPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edtDestinatarioEmail.Enabled := rdgrpOpcoes.ItemIndex = 2;

  if (rdgrpOpcoes.ItemIndex = 0) then
  begin
    vListaDestinatarios.Clear;
    AjustarControlesTela('DEST');
    mmoListaDestinatarios.Lines.Text := ParametroAbertura.pString01;
  end
  else
  if (rdgrpOpcoes.ItemIndex = 2) then
  begin
    vListaDestinatarios.Clear;
    AjustarControlesTela('DEST');
  end
  else
  if (rdgrpOpcoes.ItemIndex = 1) then
  begin
    // Abrir Query Contador pra pegar email
    DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
    DMEmpresa.fdqryTB_EMP_CONTADOR.ParamByName('econ_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    DMEmpresa.fdqryTB_EMP_CONTADOR.Open;
    try
      vListaDestinatarios.Clear;
      if (ParametroAbertura.pString02 = 'Celular') then
        mmoListaDestinatarios.Lines.Text := Trim(DMEmpresa.fdqryTB_EMP_CONTADORECON_TELEFONE.AsString)
      else
        mmoListaDestinatarios.Lines.Text := Trim(DMEmpresa.fdqryTB_EMP_CONTADORECON_EMAIL.AsString);
      AjustarControlesTela('DEST');
    finally
      DMEmpresa.fdqryTB_EMP_CONTADOR.Close;
    end;
  end;
end;

procedure TFrmManEnviaEmail.SalvarEmailTransportadoraIni;
var ArquivoINI: TIniFile;
begin
  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.exename) + 'Transportadora.ini');
  ArquivoINI.WriteString('EMAIL','EMAIL', mmoListaDestinatarios.lines.text );
  ArquivoINI.WriteString('EMAIL','ASSUNTO', cbbAssunto.text );
  ArquivoINI.WriteString('EMAIL','MENSAGEM', mmoMensagem.lines.text );
  ArquivoINI.Free;
end;

procedure TFrmManEnviaEmail.BuscarEmailTransportadoraIni;
var
  ArquivoINI: TIniFile;
  email: string;
begin
  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.exename) + 'Transportadora.ini');
  email := ArquivoINI.ReadString('EMAIL', 'EMAIL', '');
  if email <> '' then
  begin
    vListaDestinatarios.Add(Trim(email));
    mmoListaDestinatarios.lines.Add(Trim(email));
  end;
  cbbAssunto.Text :=  ArquivoINI.ReadString('EMAIL', 'ASSUNTO', '');
  mmoMensagem.Text :=  ArquivoINI.ReadString('EMAIL', 'MENSAGEM', '');
  ArquivoINI.Free;
end;


end.
