unit UManDependente;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.ComCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, cxContainer,
  cxDBLookupComboBox,
  JvDBCombobox, JvDBControls, cxTextEdit, cxDBEdit,
  Data.DB, cxGridLevel,
  cxGridDBTableView, cxGrid,
  UClassAuditoria, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, cxDBData, cxImageComboBox, dxGDIPlusClasses,
  cxGridCustomTableView, cxGridTableView, cxGridCustomView, cxSpinEdit,
  cxTimeEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  JvExStdCtrls, JvCombobox, Vcl.Mask, JvExMask, JvToolEdit, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, JvBaseEdits, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinscxPCPainter, cxCheckBox, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Menus, cxButtons, cxMemo, ACBrCEP,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses;

type
  TfrmManDependente = class(TFrmManPadrao)
    grpEndereco: TGroupBox;
    lbl17: TLabel;
    lbl18: TLabel;
    lbl19: TLabel;
    lbl20: TLabel;
    lbl21: TLabel;
    lbl23: TLabel;
    lblUF: TLabel;
    dbedtDEP_ENDERECO: TcxDBTextEdit;
    dbedtDEP_COMPLEMENTO: TcxDBTextEdit;
    dbedtDEP_NUMERO: TcxDBTextEdit;
    dbedtDEP_BAIRRO: TcxDBTextEdit;
    dbcbbDEP_CIDADE: TcxDBLookupComboBox;
    grpPessoais: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl10: TLabel;
    dbedtDEP_NOME: TcxDBTextEdit;
    dbedtDEP_RG: TcxDBTextEdit;
    dbedtDEP_ID: TcxDBTextEdit;
    dbedtDEP_DT_CADASTRO: TJvDBDateEdit;
    dbcbbDEP_STATUS: TJvDBComboBox;
    dbedtDEP_DT_NASCIMENTO: TJvDBDateEdit;
    dbedtDEP_CPF: TcxDBMaskEdit;
    Label1: TLabel;
    dbcbbDEP_PARENTESCO: TcxDBLookupComboBox;
    dbcbbDEP_SEXO: TJvDBComboBox;
    lbl81: TLabel;
    dbedtDEP_CARTEIRA: TcxDBMaskEdit;
    Label2: TLabel;
    Label3: TLabel;
    dbedtDEP_NOME_MAE: TcxDBTextEdit;
    dbedtDEP_CEP: TcxDBMaskEdit;
    lbl22: TLabel;
    pmEstCivil: TPopupMenu;
    mniNovoEstCivil: TMenuItem;
    mniEditarEstCivil: TMenuItem;
    dbcbbDEP_EST_CIVIL: TcxDBLookupComboBox;
    pmParentesco: TPopupMenu;
    mniNovoParentesco: TMenuItem;
    mniEditarParentesco: TMenuItem;
    dbcbbDEP_EMITIDA: TJvDBComboBox;
    Label4: TLabel;
    grpComplementares: TGroupBox;
    lbl2: TLabel;
    dbedtDEP_CARTEIRA_TRABALHO: TcxDBTextEdit;
    dbedtDEP_SERIE: TcxDBTextEdit;
    lbl9: TLabel;
    Label23: TLabel;
    dbedtDEP_PROFISSAO: TcxDBTextEdit;
    dbedtCLI_CELULAR: TcxDBTextEdit;
    lbl11: TLabel;
    dbedtDEP_EMAIL: TcxDBTextEdit;
    lbl12: TLabel;
    grpObservacao: TGroupBox;
    dbedtDEP_OBSERVACAO: TcxDBMemo;
    grpCliente: TGroupBox;
    dbcbbDEP_CLIENTE: TcxDBLookupComboBox;
    btnPesquisarFornecedor: TSpeedButton;
    btnParentesco: TcxButton;
    btnCivil1: TcxButton;
    pmProfissao: TPopupMenu;
    mniNovoProfissao: TMenuItem;
    mniEditarProfissao: TMenuItem;
    btnCivil: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbcbbDEP_CIDADEExit(Sender: TObject);
    procedure dbedtDEP_CPFExit(Sender: TObject);
    procedure btnPesquisarFornecedorClick(Sender: TObject);
    procedure dbedtDEP_CEPExit(Sender: TObject);
    procedure mniNovoEstCivilClick(Sender: TObject);
    procedure mniEditarEstCivilClick(Sender: TObject);
    procedure mniEditarParentescoClick(Sender: TObject);
    procedure mniNovoParentescoClick(Sender: TObject);
    procedure mniEditarProfissaoClick(Sender: TObject);
    procedure mniNovoProfissaoClick(Sender: TObject);
    procedure dbedtDEP_CARTEIRAExit(Sender: TObject);
  private
    { Private declarations }
  procedure CarregarDadosCidade;
  procedure CarregarDadosBanco;
  procedure AjustarControlesTela;
  function ValidarCampos(var mensagem: string): Boolean;
    { Public declarations }
  end;

var
  frmManDependente: TfrmManDependente;

implementation

{$R *.dfm}

uses UDMDependente, UClassDependente, UClassGlobal, UClassCidade, UDMAuditoria,
  UntPesquisar, UDMBase, UDMCliente, UDMCidade, UManEstadoCivil, UDMDiversos, UClassDiversos, UManParentesco, UManProfissao, UClassSequencial;

procedure TfrmManDependente.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  //tsDadosComerciais.TabVisible := False;
  CarregarDadosCidade();
  CarregarDadosBanco;

  grpCliente.Enabled := not(ParametroAbertura.pInteger02 > 0);

  if not(ParametroAbertura.pInteger02 > 0) then
  begin
    if (Acao = 'I')  then
      dbcbbDEP_CLIENTE.SetFocus;
  end;

  if (Acao = 'A') then
    dbcbbDEP_STATUS.SetFocus;
end;

procedure TfrmManDependente.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Dependente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassDependente.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDependente.fdqryTB_DEPENDENTE), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManDependente.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Dependente?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDependente.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDependente.fdqryTB_DEPENDENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDependente.btnPesquisarFornecedorClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMCliente.fdqryPESQUISA_CLIENTE, 800, 600);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Cliente';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      DMDependente.fdqryTB_DEPENDENTEDEP_CLIENTE.AsInteger := DMCliente.fdqryPESQUISA_CLIENTECLI_ID.AsInteger;
      dbcbbDEP_CLIENTE.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TfrmManDependente.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (DMAuditoria.fdqryAUDITORIA_REGISTRO.Active) then
    DMAuditoria.fdqryAUDITORIA_REGISTRO.Close;
end;

procedure TfrmManDependente.FormShow(Sender: TObject);
begin
  vAction := 'act_Cad_Dependente';
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_DEPENDENTE', 'dep_empresa');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDependente.fdqryTB_DEPENDENTE), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;

  try
    UClassDependente.IniciarCadastro(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMDependente.fdqryTB_DEPENDENTEDEP_ID.AsInteger;
    AjustarControlesTela();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDependente.fdqryTB_DEPENDENTE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDependente.mniEditarEstCivilClick(Sender: TObject);
var
  vAberturaCivil: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMDependente.fdqryTB_DEPENDENTEDEP_EST_CIVIL.AsString = EmptyStr)then
      Exit;
    vAberturaCivil.pInteger01 := UClassDiversos.ExisteEstadoCivil(DMDependente.fdqryTB_DEPENDENTEDEP_EST_CIVIL.AsString);
    try
      FrmManEstadoCivil := TFrmManEstadoCivil.Create(Self, 'A', vAberturaCivil);
      FrmManEstadoCivil.ShowModal;
    finally
      FrmManEstadoCivil.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_EST_CIVIL.Refresh;;
  end;
end;

procedure TfrmManDependente.mniEditarParentescoClick(Sender: TObject);
var
  vAberturaParente: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMDependente.fdqryTB_DEPENDENTEDEP_PARENTESCO.AsString = EmptyStr)then
      Exit;
    vAberturaParente.pInteger01 := UClassDiversos.ExisteParentesco(DMDependente.fdqryTB_DEPENDENTEDEP_PARENTESCO.AsString);
    try
      frmManParentesco := TfrmManParentesco.Create(Self, 'A', vAberturaParente);
      frmManParentesco.ShowModal;
    finally
      frmManParentesco.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_PARENTESCO.Refresh;;
  end;
end;

procedure TfrmManDependente.mniEditarProfissaoClick(Sender: TObject);
var
  vAberturaProfissao: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (DMDependente.fdqryTB_DEPENDENTEDEP_PROFISSAO.AsString = EmptyStr)then
      Exit;
    vAberturaProfissao.pInteger01 := UClassDiversos.ExisteProfissao(DMDependente.fdqryTB_DEPENDENTEDEP_PROFISSAO.AsString);
    try
      frmManProfissao := TfrmManProfissao.Create(Self, 'A', vAberturaProfissao);
      frmManProfissao.ShowModal;
    finally
      frmManProfissao.Release;
    end;
  finally
    DMDiversos.fdqryPESQUISA_PROFISSAO.Refresh;;
  end;
end;

procedure TfrmManDependente.mniNovoEstCivilClick(Sender: TObject);
var
  vAberturaCivil: TParametro;
begin
  inherited;
  vAberturaCivil.pInteger01 := 0;
  try
    FrmManEstadoCivil := TfrmManEstadoCivil.Create(Self, 'I', vAberturaCivil);
    FrmManEstadoCivil.ShowModal;
  finally
    FrmManEstadoCivil.Release;
    DMDiversos.fdqryPESQUISA_EST_CIVIL.Refresh;;
  end;
end;

procedure TfrmManDependente.mniNovoParentescoClick(Sender: TObject);
var
  vAberturaParentesco: TParametro;
begin
  inherited;
  vAberturaParentesco.pInteger01 := 0;
  try
    frmManParentesco := TfrmManParentesco.Create(Self, 'I', vAberturaParentesco);
    frmManParentesco.ShowModal;
  finally
    frmManParentesco.Release;
    DMDiversos.fdqryPESQUISA_PARENTESCO.Refresh;
  end;
end;

procedure TfrmManDependente.mniNovoProfissaoClick(Sender: TObject);
var
  vAberturaProfissao: TParametro;
begin
  inherited;
  vAberturaProfissao.pInteger01 := 0;
  try
    frmManProfissao := TfrmManProfissao.Create(Self, 'I', vAberturaProfissao);
    frmManProfissao.ShowModal;
  finally
    frmManProfissao.Release;
    DMDiversos.fdqryPESQUISA_PROFISSAO.Refresh;
  end;
end;

procedure TfrmManDependente.CarregarDadosBanco;
begin

end;

procedure TfrmManDependente.CarregarDadosCidade;
Var
  vCidade: TCidade;
begin
  lblUF.Caption := EmptyStr;
  vCidade := TCidade.Create;
  try
    if (not (DMDependente.fdqryTB_DEPENDENTEDEP_CIDADE.AsInteger > 0)) then
      exit;
    vCidade := UClassCidade.RetornarDadosCidade(DMDependente.fdqryTB_DEPENDENTEDEP_CIDADE.AsInteger, EmptyStr);
    lblUF.Caption := vCidade.CidUF;
    // Busca CEP da cidade se estiver Incluindo ou alterando e CEP estiver Vazio
    if ((Acao = 'I') or (Acao = 'A')) and (DMDependente.fdqryTB_DEPENDENTEDEP_CEP.AsString = EmptyStr)then
      DMDependente.fdqryTB_DEPENDENTEDEP_CEP.AsString := vCidade.CidCep;
    // se Não encontrar CIDADE para o ID informado
    if (vCidade.CidId = 0) then
    begin
      MessageDlg('Não existe Cidade Cadastrada para o ID informado', mtWarning, [mbOK], 0);
      DMDependente.fdqryTB_DEPENDENTEDEP_CIDADE.Clear;
      dbcbbDEP_CIDADE.SetFocus;
    end;
  finally
    vCidade.Free;
  end;
end;

procedure TfrmManDependente.dbcbbDEP_CIDADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCidade();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDependente.fdqryTB_Dependente), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDependente.dbedtDEP_CARTEIRAExit(Sender: TObject);
begin
  inherited;
  if (DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsString = EmptyStr)  then
  begin
    DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger := TGlobal.GetInstance.proximoID('TB_CARTEIRINHA');

    while VerificarExistenciaIDCarteirinha(DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger) do
    begin
      DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger := UClassSequencial.RetornarID('TB_CARTEIRINHA', 0) + 1;
      TGlobal.GetInstance.AtualizarSequencia('TB_CARTEIRINHA', DMDependente.fdqryTB_DependenteDEP_CARTEIRA.AsInteger, True);
    end;
  end;
end;

procedure TfrmManDependente.dbedtDEP_CEPExit(Sender: TObject);
var
   i : integer;
   pEstado, pCidade: string;
   vHint: THintWindow;
begin
  inherited;
  if (DMDependente.fdqryTB_DEPENDENTEDEP_ENDERECO.AsString = EmptyStr) then
  begin
    try
      vHint := Tglobal.GetInstance.MensagemAviso('AGUARDE! CONSULTANDO O CEP...', 100);

      DMBase.ACBrCEP.WebService := TACBrCEPWebService(TGlobal.GetInstance.EmpcBuscaCEP);
      DMBase.ACBrCEP.BuscarPorCEP(TGlobal.GetInstance.FormatarCampo('CEP', DMDependente.fdqryTB_DEPENDENTEDEP_CEP.AsString));

      for i := 0 to DMBase.ACBrCEP.Enderecos.Count -1 do
      begin
        DMDependente.fdqryTB_DEPENDENTEDEP_ENDERECO.AsString    := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Tipo_Logradouro + ' ' + DMBase.ACBrCEP.Enderecos[i].Logradouro, False)));
        DMDependente.fdqryTB_DEPENDENTEDEP_COMPLEMENTO.AsString := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Complemento, False)));

        DMDependente.fdqryTB_DEPENDENTEDEP_BAIRRO.AsString      := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(DMBase.ACBrCEP.Enderecos[i].Bairro, False)));

        pCidade := DMBase.ACBrCEP.Enderecos[i].Municipio;
        pEstado := DMBase.ACBrCEP.Enderecos[i].UF;

        if (pCidade = 'Diamante-Ubá') then
          pCidade := 'DIAMANTE';

        if (pCidade = EmptyStr) then
        begin
          pCidade := 'UBA';
          pEstado := 'MG';
        end;

        pCidade := Trim(UpperCase(TGlobal.GetInstance.SubstituirCaracterEspecial(pCidade, False)));

        //Procuro estado
        if (DMCidade.fdqryLISTA_ESTADO.Locate('EST_SIGLA', pEstado)) then
        begin
          if (DMCidade.fdqryLISTA_CIDADE.Locate('CID_NOME; CID_ESTADO', VarArrayOf([pCidade, DMCidade.fdqryLISTA_ESTADOEST_ID.AsInteger]), [])) then
          begin
            DMDependente.fdqryTB_DEPENDENTEDEP_CIDADE.AsInteger := DMCidade.fdqryLISTA_CIDADECID_ID.AsInteger;
            CarregarDadosCidade;
          end;
        end
      end;
    finally
      FreeAndNil(vHint);
    end;
  end;
end;

procedure TfrmManDependente.dbedtDEP_CPFExit(Sender: TObject);
begin
  inherited;
  if (Trim(DMDependente.fdqryTB_DEPENDENTEDEP_CPF.AsString) <> EmptyStr) then
  begin
    if UClassDependente.ExisteCPF(DMDependente.fdqryTB_DEPENDENTEDEP_ID.AsInteger, DMDependente.fdqryTB_DEPENDENTEDEP_CPF.AsString) then
    begin
      MessageDlg('CPF já cadastrado ', mtWarning, [mbOk], 0);
      dbedtDEP_CPF.SetFocus;
    end;

    if not(TGlobal.GetInstance.ValidarDocumento(mensagem, 'CPF','', DMDependente.fdqryTB_DEPENDENTEDEP_CPF.AsString)) then
    begin
      MessageDlg(mensagem, mtWarning, [mbOk], 0);
      dbedtDEP_CPF.SetFocus;
    end;
  end;
end;

function TFrmManDependente.ValidarCampos(var mensagem: string): Boolean;
begin
  if (Trim(DMDependente.fdqryTB_DEPENDENTEDEP_CPF.AsString) <> EmptyStr) then
  begin
    if UClassDependente.ExisteCPF(DMDependente.fdqryTB_DEPENDENTEDEP_ID.AsInteger, DMDependente.fdqryTB_DEPENDENTEDEP_CPF.AsString) then
    begin
      MessageBox(Handle, 'CPF JÁ CADASTRADO', '<<<   Mensagem de Sistema   >>>', MB_OK + MB_ICONSTOP);
      pgcManutencao.ActivePage := tsDadosPrincipais;
      DMDependente.fdqryTB_DEPENDENTEDEP_CPF.Clear;
      dbedtDEP_CPF.SetFocus;
      Result := False;
      Exit;
    end;
  end;

  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtDEP_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtDEP_NOME.SetFocus;
    Result := False;
    Exit;
  end;

  Result := True;
end;

end.
