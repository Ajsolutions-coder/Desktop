unit UPrincipal;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Menus,
  Vcl.CustomizeDlg, System.Actions,
  Vcl.ActnList, Vcl.ActnMan, Vcl.ActnMenus, Vcl.ActnCtrls,
  Vcl.ComCtrls, UClassGlobal,
   Vcl.Themes,  dxSkinsForm, cxClasses, cxLookAndFeels, Vcl.ImgList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ToolWin, dxGDIPlusClasses,
  Vcl.Buttons,
  System.ImageList, FireDAC.UI.Intf, FireDAC.Stan.Async,
  FireDAC.Comp.ScriptCommands, FireDAC.Stan.Util,
  FireDAC.Stan.Intf, FireDAC.Comp.Script,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans,
  dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin,
  dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, UClassLicencas, UDMLicencas, ACBrUtil, cxLocalization, System.IniFiles,
  TDI, cxPC, Vcl.StdCtrls, dxCore, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI;

type
  TFrmPrincipal = class(TForm)
    BarraPadrao: TActionToolBar;
    ActionMainMenuBar: TActionMainMenuBar;
    Acoes: TActionManager;
    CustomizeDlg: TCustomizeDlg;
    PopupMenu: TPopupMenu;
    Personalizar1: TMenuItem;
    Imagens: TImageList;
    Timer: TTimer;
    act_Cad_Cliente: TAction;
    act_Cad_Fornecedor: TAction;
    act_Cad_Usuario: TAction;
    act_Cad_Empresa: TAction;
    act_Cad_Cidade: TAction;
    act_Conf_Formulario: TAction;
    act_Sis_Sair: TAction;
    act_Sis_Logoff: TAction;
    act_Cad_Usu_Perfil: TAction;
    act_Mov_Recebimento: TAction;
    act_Mov_Bordero_Recebimento: TAction;
    act_Mov_Cheque_Recebido: TAction;
    act_Cad_Banco: TAction;
    act_Mov_Pagamento: TAction;
    act_Cad_Agencia: TAction;
    act_Cad_Conta_Bancaria: TAction;
    act_Mov_Cheque_Emitido: TAction;
    act_Mov_Bordero_Pagamento: TAction;
    act_Cad_Forma_Pagto: TAction;
    act_Rel_Contas_Receber: TAction;
    dxskncntrlr1: TdxSkinController;
    act_Sis_Registro_Utilizado: TAction;
    act_Mov_Boleto: TAction;
    act_Cad_Tabela_Preco: TAction;
    act_Cad_Contato: TAction;
    act_Cad_Emp_Cliente: TAction;
    act_Rel_Contas_Pagar: TAction;
    act_Mov_Bordero_Residuo: TAction;
    act_Rel_Boleto_Importados: TAction;
    act_Rel_Cliente_Resumo: TAction;
    act_Cad_Plano_Contas: TAction;
    act_Mov_Movimento_Caixa: TAction;
    act_Cad_Caixa: TAction;
    ImagensGrandes: TImageList;
    act_Rel_Plano_Contas: TAction;
    act_Cad_Regiao: TAction;
    act_Mov_Fechamento_Cx_Fin: TAction;
    act_Mov_Bordero_Negociacao: TAction;
    act_Mov_Bordero_Cobranca: TAction;
    act_Mov_Colaborador_Ocorrencia: TAction;
    act_Mov_Bordero_Boleto: TAction;
    act_Cad_Feriado: TAction;
    act_Sis_Gerenciamento: TAction;
    act_Mov_Movimento_Conta: TAction;
    act_Fast_Report: TAction;
    act_Cad_Estado: TAction;
    act_Mov_Conta_Extrato: TAction;
    act_Mov_Auditoria: TAction;
    act_Mov_Plano_Contas: TAction;
    act_Mov_Folha_Pagamento: TAction;
    act_Mov_Bordero_Folha_Pagto: TAction;
    statPrincipal: TStatusBar;
    act_Controle_Versao: TAction;
    cxLocalizer: TcxLocalizer;
    act_Skin: TAction;
    act_Mov_Guia: TAction;
    act_Cad_Dependente: TAction;
    pgcControle: TPageControl;
    tsDashBoard: TTabSheet;
    pnlGrafico: TPanel;
    ilTreeView: TImageList;
    act_Cad_Procedimento: TAction;
    act_Importar_Dados: TAction;
    act_Cad_Senha_Liberacao: TAction;
    act_Cad_Sequencial: TAction;
    act_Rel_Dados_Cliente: TAction;
    act_Mov_Bordero_Cobranca_Empresa: TAction;
    act_Rel_Fechamento_Empresa: TAction;
    act_Rel_Carteirinha_Preferencial: TAction;
    act_Grafico_Movimentacao_Carne: TAction;
    act_Rel_Novos_Cadastros: TAction;

    procedure Personalizar1Click(Sender: TObject);
    procedure act_Cad_ClienteExecute(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure act_Cad_UsuarioExecute(Sender: TObject);
    procedure act_Cad_EmpresaExecute(Sender: TObject);
    procedure act_Cad_CidadeExecute(Sender: TObject);
    procedure act_Conf_FormularioExecute(Sender: TObject);
    procedure act_Sis_SairExecute(Sender: TObject);
    procedure act_Sis_LogoffExecute(Sender: TObject);
    procedure act_Cad_FornecedorExecute(Sender: TObject);
    procedure act_Cad_Usu_PerfilExecute(Sender: TObject);
    procedure act_Mov_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Cheque_RecebidoExecute(Sender: TObject);
    procedure act_Cad_BancoExecute(Sender: TObject);
    procedure act_Mov_PagamentoExecute(Sender: TObject);
    procedure act_Cad_AgenciaExecute(Sender: TObject);
    procedure act_Cad_Conta_BancariaExecute(Sender: TObject);
    procedure act_Mov_Cheque_EmitidoExecute(Sender: TObject);
    procedure act_Mov_Bordero_PagamentoExecute(Sender: TObject);
    procedure act_Cad_Forma_PagtoExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure act_Rel_Contas_ReceberExecute(Sender: TObject);
    procedure Windows1Click(Sender: TObject);
    procedure CyanDusk1Click(Sender: TObject);
    procedure IcebergClassico1Click(Sender: TObject);
    procedure ShapphireKamri1Click(Sender: TObject);
    procedure act_Sis_Registro_UtilizadoExecute(Sender: TObject);
    procedure act_Cad_Tabela_PrecoExecute(Sender: TObject);
    procedure act_Cad_ContatoExecute(Sender: TObject);
    procedure act_Cad_Emp_ClienteExecute(Sender: TObject);
    procedure act_Rel_Contas_PagarExecute(Sender: TObject);
    procedure act_Rel_Boleto_ImportadosExecute(Sender: TObject);
    procedure act_Cad_Plano_ContasExecute(Sender: TObject);
    procedure act_Cad_CaixaExecute(Sender: TObject);
    procedure act_Rel_Fechamento_CaixaExecute(Sender: TObject);
    procedure act_Sincronizacao_PDVExecute(Sender: TObject);
    procedure act_Rel_Plano_ContasExecute(Sender: TObject);
    procedure act_Cad_RegiaoExecute(Sender: TObject);
    procedure act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
    procedure act_Cad_ComissionadoExecute(Sender: TObject);
    procedure act_Mov_Bordero_NegociacaoExecute(Sender: TObject);
    procedure act_Comissao_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Colaborador_OcorrenciaExecute(Sender: TObject);
    procedure act_Mov_Bordero_BoletoExecute(Sender: TObject);
    procedure act_Cad_FeriadoExecute(Sender: TObject);
    procedure act_Tipo_ServicoExecute(Sender: TObject);
    procedure act_Sis_GerenciamentoExecute(Sender: TObject);
    procedure act_Mov_Movimento_ContaExecute(Sender: TObject);
    procedure act_Fast_ReportExecute(Sender: TObject);
    procedure act_Cad_EstadoExecute(Sender: TObject);
    procedure act_Mov_Conta_ExtratoExecute(Sender: TObject);
    procedure act_Controle_VersaoExecute(Sender: TObject);
    procedure act_SkinExecute(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure act_Mov_BoletoExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure act_Cad_DependenteExecute(Sender: TObject);
    procedure act_Cad_ProcedimentoExecute(Sender: TObject);
    procedure act_Mov_GuiaExecute(Sender: TObject);
    procedure act_Mov_Movimento_CaixaExecute(Sender: TObject);
    procedure act_Importar_DadosExecute(Sender: TObject);
    procedure act_Cad_Senha_LiberacaoExecute(Sender: TObject);
    procedure act_Cad_SequencialExecute(Sender: TObject);
    procedure act_Rel_Dados_ClienteExecute(Sender: TObject);
    procedure act_Mov_Bordero_CobrancaExecute(Sender: TObject);
    procedure act_Mov_Bordero_Cobranca_EmpresaExecute(Sender: TObject);
    procedure act_Rel_Fechamento_EmpresaExecute(Sender: TObject);
    procedure act_Mov_AuditoriaExecute(Sender: TObject);
    procedure act_Rel_Carteirinha_PreferencialExecute(Sender: TObject);
    procedure act_Grafico_Movimentacao_CarneExecute(Sender: TObject);
    procedure act_Mov_Bordero_ResiduoExecute(Sender: TObject);
    procedure act_Rel_Novos_CadastrosExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirloginSistema();
  public
    { Public declarations }
    procedure CarregarParametrosSistema();
  end;

var
  FrmPrincipal: TFrmPrincipal;
  TextoPanel: String;
  giroHorario: Integer;
  FTDI: TTDI;

implementation

{$R *.dfm}

uses  ULogin, UCadUsuario, UCadEmpresa, UCadCidade, UClassFormulario, UConfFormulario,
  UCadUsuPerfil, UCadCliente, UCadFornecedor, UMovRecebimento, UMovBorderoRecebimento, UMovChequeRecebido,
  UCadBanco, UMovPagamento, UCadAgencia, UCadContaBancaria, UMovChequeEmitido,
  UMovBorderoPagamento, UMovBorderoDeposito, UCadFormaPagto,
  UMovBorderoCompensarCartao, URelContasReceber, UMovAuditoria,
  UDMBase, UManRegistroUtilizado, UMovBoleto, UCadTabelaPreco, UCadContato, UCadClienteGrupo, URelBoletos,
  URelContasPagar, URelBoletosImportados, UCadPlanoContas, UCadCaixa, UClassUsuario, URelVendaCaixa, URelPlanoContas, URelValoresRecebidos, UCadRegiao,
  UMovFechamentoCxFin, UMovBorderoNegociacao, UMovColaboradorOcorrencia, UMovBorderoBoleto,
  UCadFeriado, URelBorderoResiduo, UCadSenhaLiberacao, UClassAtivacao, UManSolicitaLicenca, URelChequeEmitido,
  UManGerenciamento, UMovMovimentoConta, UManFastReport, UCadEstado,
  UManContaExtrato, UBemVindo, UManEmpresa, UCadClienteRede, UMovFechamentoCaixa,
  UClassControleVersao, UControleVersao, UManSkins, UCadEmpCliente, UFrmHome, UCadDependentes, UCadProcedimento, UMovPedidoVenda, UMovMovimentoCaixa, UManImportarDados, UCadSequencial, URelClienteResumo, UFrmMovBorderoCobranca, UFrmMovBorderoCobrancaEmpresa, URelFechamentoEmpresa, RelCarteirinhaPreferencial, UFrmManGraficoMovCarne, UMovBorderoResiduo, URelNovosPlanos;

procedure TFrmPrincipal.AbrirloginSistema;
var
  vParametroEmpresa: TParametro;
  vMensagem: String;
begin
  FrmLogin := TFrmLogin.Create(Self);
  try
    try
      if (FrmLogin.ShowModal <> mrOk) then
      begin
        Application.Terminate;
      end
      else
      begin
        CarregarParametrosSistema;

        // Se não for Demo e não for usuario de configuração valida Licença
        if not(TGlobal.GetInstance.UsuarioSistema) then
        begin
           // Se a Empresa Logada não possuir CNPJ/CPF Abre o Cadastro de Empresa para atualizar os dados
          if (TGlobal.GetInstance.EmpCnpj = EmptyStr) then
          begin
            MessageDlg('É necessário atualizar os dados da empresa para utilizar o sistema.', mtInformation, [mbOk], 0);
            try
              vParametroEmpresa.pInteger01 := TGlobal.GetInstance.EmpId;
              FrmManEmpresa := TFrmManEmpresa.Create(Self, 'A', vParametroEmpresa);
              if not(FrmManEmpresa.ShowModal = mrOk) then
              begin
                Application.Terminate;
                exit;
              end;
            finally
              FreeAndNil(FrmManEmpresa);
            end;
          end;

          vMensagem := EmptyStr;
          CarregarParametrosSistema();
          if (vMensagem <> EmptyStr) then
            MessageDlg(vMensagem, mtInformation, [mbOk], 0);

        end;
        ActionMainMenuBar.ActionClient.Items[Pred(ActionMainMenuBar.ActionClient.Items[0].ActionClients.Count)].Visible := TGlobal.GetInstance.UsuarioSistema;

      end;
    except
      on E: Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil),mtError,[mbOk],0);
        Application.Terminate;
      end;
    end;
  finally
    FreeAndNil(FrmLogin);
  end;
end;

procedure TFrmPrincipal.act_Mov_Bordero_Cobranca_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Cobranca_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmMovBorderoCobrancaEmpresa, False, act_Mov_Bordero_Cobranca_Empresa.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_AgenciaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Agencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadAgencia, False, act_Cad_Agencia.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_BancoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Banco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadBanco, False, act_Cad_Banco.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadCaixa, False, act_Cad_Caixa.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_CidadeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cidade.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadCidade, False, act_Cad_Cidade.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadCliente, False, act_Cad_Cliente.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Emp_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Emp_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadEmpCliente, False, act_Cad_Emp_Cliente.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_ComissionadoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Comissionado.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  Application.CreateForm(TFrmCadComissionado, FrmCadComissionado);
//  try
//    FrmCadComissionado.ShowModal
//  finally
//    FreeAndNil(FrmCadComissionado);
//  end;
end;

procedure TFrmPrincipal.act_Cad_ContatoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Contato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadContato, False, act_Cad_Contato.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Conta_BancariaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Conta_Bancaria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadContaBancaria, False, act_Cad_Conta_Bancaria.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_DependenteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Dependente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadDependentes, False, act_Cad_Dependente.ImageIndex, 'Dependentes');

end;

procedure TFrmPrincipal.act_Cad_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadEmpresa,
                         False,
                         act_Cad_Empresa.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_EstadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Estado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadEstado, False, act_Cad_Estado.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_FeriadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Feriado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadFeriado, False, act_Cad_Feriado.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Forma_PagtoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Forma_Pagto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadFormaPagto, False, act_Cad_Forma_Pagto.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_FornecedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Fornecedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadFornecedor, False, act_Cad_Fornecedor.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Plano_ContasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Plano_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadPlanoContas, False, act_Cad_Plano_Contas.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_ProcedimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Procedimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadProcedimento, False, act_Cad_Procedimento.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_RegiaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Regiao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadRegiao, False, act_Cad_Regiao.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Senha_LiberacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Senha_Liberacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadSenhaLiberacao, False, act_Cad_Senha_Liberacao.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_SequencialExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Sequencial.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadSequencial, False, act_Cad_Sequencial.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Tabela_PrecoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tabela_Preco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmCadTabelaPreco, False, act_Cad_Tabela_Preco.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_UsuarioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadUsuario, False, act_Cad_Usuario.ImageIndex);
end;

procedure TFrmPrincipal.act_Cad_Usu_PerfilExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmCadUsuPerfil, False, act_Cad_Usuario.ImageIndex);
end;

procedure TFrmPrincipal.act_Comissao_RecebimentoExecute(Sender: TObject);
begin    //act_Comissao_Recebimento


end;

procedure TFrmPrincipal.act_Conf_FormularioExecute(Sender: TObject);
begin
  try
    FrmConfFormulario := TFrmConfFormulario.Create (Self, Acoes);
    FrmConfFormulario.ShowModal;
  finally
    FreeAndNil(FrmConfFormulario);
  end;
end;

procedure TFrmPrincipal.act_Controle_VersaoExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmControleVersao, FrmControleVersao);
  try
    FrmControleVersao.ShowModal;
  finally
    FreeAndNil(FrmControleVersao);
  end;
end;

procedure TFrmPrincipal.act_Fast_ReportExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmManFastReport, frmManFastReport);
  try
    frmManFastReport.ShowModal
  finally
    FreeAndNil(frmManFastReport);
  end;
end;

procedure TFrmPrincipal.act_Grafico_Movimentacao_CarneExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Grafico_Movimentacao_Carne.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;

  Application.CreateForm(TfrmManGraficoMovCarne, frmManGraficoMovCarne);
  try
    frmManGraficoMovCarne.ShowModal;
  finally
    FreeAndNil(frmManGraficoMovCarne);
  end;
end;

procedure TFrmPrincipal.act_Importar_DadosExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmManImportarDados, frmManImportarDados);
  try
    frmManImportarDados.ShowModal;
  finally
    FreeAndNil(frmManImportarDados);
  end;
end;

procedure TFrmPrincipal.act_Rel_Fechamento_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Fechamento_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelFechamentoEmpresa, frmRelFechamentoEmpresa);
  try
    frmRelFechamentoEmpresa.ShowModal
  finally
    FreeAndNil(frmRelFechamentoEmpresa);
  end;

end;

procedure TFrmPrincipal.act_Rel_Novos_CadastrosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Novos_Cadastros.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelNovosPlanos, frmRelNovosPlanos);
  try
    frmRelNovosPlanos.ShowModal
  finally
    FreeAndNil(frmRelNovosPlanos);
  end;
end;

procedure TFrmPrincipal.act_Mov_BoletoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Boleto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovBoleto, False, act_Mov_Boleto.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_Bordero_BoletoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Boleto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoResiduo, FrmMovBorderoResiduo);
//  try
//    FrmMovBorderoResiduo.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoResiduo);
//  end;
  if (not Assigned(FrmMovBorderoBoleto)) then
    FrmMovBorderoBoleto := TFrmMovBorderoBoleto.Create(Self);
  FrmMovBorderoBoleto.Show;
  FrmMovBorderoBoleto.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_CobrancaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Cobranca.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TfrmMovBorderoCobranca, False, act_Mov_Bordero_Cobranca.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_Bordero_NegociacaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Negociacao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoPagamento, FrmMovBorderoPagamento);
//  try
//    FrmMovBorderoPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoPagamento);
//  end;
  if (not Assigned(frmMovBorderoNegociacao)) then
    frmMovBorderoNegociacao := TfrmMovBorderoNegociacao.Create(Self);
  frmMovBorderoNegociacao.Show;
  frmMovBorderoNegociacao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoPagamento, FrmMovBorderoPagamento);
//  try
//    FrmMovBorderoPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoPagamento);
//  end;
  if (not Assigned(FrmMovBorderoPagamento)) then
    FrmMovBorderoPagamento := TFrmMovBorderoPagamento.Create(Self);
  FrmMovBorderoPagamento.Show;
  FrmMovBorderoPagamento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovBorderoRecebimento, FrmMovBorderoRecebimento);
//  try
//    FrmMovBorderoRecebimento.ShowModal
//  finally
//    FreeAndNil(FrmMovBorderoRecebimento);
//  end;
  if (not Assigned(FrmMovBorderoRecebimento)) then
    FrmMovBorderoRecebimento := TFrmMovBorderoRecebimento.Create(Self);
  FrmMovBorderoRecebimento.Show;
  FrmMovBorderoRecebimento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_ResiduoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Residuo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovBorderoResiduo, False, act_Mov_Bordero_Residuo.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_Cheque_EmitidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cheque_Emitido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovChequeEmitido, FrmMovChequeEmitido);
//  try
//    FrmMovChequeEmitido.ShowModal
//  finally
//    FreeAndNil(FrmMovChequeEmitido);
//  end;
  if (not Assigned(FrmMovChequeEmitido)) then
    FrmMovChequeEmitido := TFrmMovChequeEmitido.Create(Self);
  FrmMovChequeEmitido.Show;
  FrmMovChequeEmitido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cheque_RecebidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovChequeRecebido, FrmMovChequeRecebido);
//  try
//    FrmMovChequeRecebido.ShowModal
//  finally
//    FreeAndNil(FrmMovChequeRecebido);
//  end;
  if (not Assigned(FrmMovChequeRecebido)) then
    FrmMovChequeRecebido := TFrmMovChequeRecebido.Create(Self);
  FrmMovChequeRecebido.Show;
  FrmMovChequeRecebido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Colaborador_OcorrenciaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Colaborador_Ocorrencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  if (not Assigned(frmMovColaboradorOcorrencia)) then
    frmMovColaboradorOcorrencia := TfrmMovColaboradorOcorrencia.Create(Self);
  frmMovColaboradorOcorrencia.Show;
  frmMovColaboradorOcorrencia.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Conta_ExtratoExecute(Sender: TObject);
var
  vAbertura: TParametro;
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Conta_Extrato.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  try
    vAbertura.pInteger01 := 0;
    vAbertura.pData01 := getDate;
    vAbertura.pData02 := getDate;
    FrmManContaExtrato := TFrmManContaExtrato.Create(Self, EmptyStr, vAbertura);
    FrmManContaExtrato.ShowModal;
  finally
    FrmManContaExtrato.Release;
  end;
//  if (not Assigned(FrmManContaExtrato)) then
//    FrmManContaExtrato := TFrmManContaExtrato.Create(Self);
//  FrmManContaExtrato.Show;
//  FrmManContaExtrato.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Cx_Fin.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovFechamentoCxFin, False, act_Mov_Fechamento_Cx_Fin.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_GuiaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Guia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovPedidoVenda, False, act_Mov_Guia.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_Movimento_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovMovimentoCaixa, False, act_Mov_Movimento_Caixa.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_Movimento_ContaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Conta.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovMovimentoCaixa, FrmMovMovimentoCaixa);
//  try
//    FrmMovMovimentoCaixa.ShowModal
//  finally
//    FreeAndNil(FrmMovMovimentoCaixa);
//  end;
  if (not Assigned(FrmMovMovimentoConta)) then
    FrmMovMovimentoConta := TFrmMovMovimentoConta.Create(Self);
  FrmMovMovimentoConta.Show;
  FrmMovMovimentoConta.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovPagamento, False, act_Mov_Pagamento.ImageIndex);
end;

procedure TFrmPrincipal.act_Mov_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  FTDI.MostrarFormulario(TFrmMovRecebimento, False, act_Mov_Recebimento.ImageIndex);
end;

procedure TFrmPrincipal.act_Rel_Boleto_ImportadosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Boleto_Importados.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelBoletosImportados, FrmRelBoletosImportados);
  try
    FrmRelBoletosImportados.ShowModal;
  finally
    FreeAndNil(FrmRelBoletosImportados);
  end;
end;

procedure TFrmPrincipal.act_Rel_Carteirinha_PreferencialExecute(
  Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Carteirinha_Preferencial.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelCarteirinhaPreferencial, frmRelCarteirinhaPreferencial);
  try
    frmRelCarteirinhaPreferencial.ShowModal
  finally
    FreeAndNil(frmRelCarteirinhaPreferencial);
  end;
end;

procedure TFrmPrincipal.act_Rel_Contas_PagarExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Contas_Pagar.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelContasPagar, frmRelContasPagar);
  try
    frmRelContasPagar.ShowModal
  finally
    FreeAndNil(frmRelContasPagar);
  end;
end;

procedure TFrmPrincipal.act_Rel_Contas_ReceberExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Contas_Receber.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelContasReceber, FrmRelContasReceber);
  try
    FrmRelContasReceber.ShowModal
  finally
    FreeAndNil(FrmRelContasReceber);
  end;
end;

procedure TFrmPrincipal.act_Rel_Dados_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Dados_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmRelClienteResumo, FrmRelClienteResumo);
  try
    FrmRelClienteResumo.ShowModal
  finally
    FreeAndNil(FrmRelClienteResumo);
  end;
end;

procedure TFrmPrincipal.act_Rel_Fechamento_CaixaExecute(Sender: TObject);
begin
//  Application.CreateForm(TFrmRelFechamentoCaixa, FrmRelFechamentoCaixa);
//  try
//    FrmRelFechamentoCaixa.ShowModal;
//  finally
//    FreeAndNil(FrmRelFechamentoCaixa);
//  end;
end;

procedure TFrmPrincipal.act_Rel_Plano_ContasExecute(Sender: TObject);
begin
  Application.CreateForm(TFrmRelPlanoContas, FrmRelPlanoContas);
  try
    FrmRelPlanoContas.ShowModal;
  finally
    FreeAndNil(FrmRelPlanoContas);
  end;
end;

procedure TFrmPrincipal.act_Sincronizacao_PDVExecute(Sender: TObject);
begin
//act_Sincronizacao_PDV
 
end;

procedure TFrmPrincipal.act_Mov_AuditoriaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Auditoria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmMovAuditoria, FrmMovAuditoria);
  try
    FrmMovAuditoria.ShowModal
  finally
    FreeAndNil(FrmMovAuditoria);
  end;

end;

procedure TFrmPrincipal.act_Sis_GerenciamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sis_Gerenciamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmManGerenciamento)) then
    Application.CreateForm(TFrmManGerenciamento, FrmManGerenciamento);
  FrmManGerenciamento.Show;
  FrmManGerenciamento.WindowState := wsNormal;
//  Application.CreateForm(TFrmManGerenciamento, FrmManGerenciamento);
//  try
//    FrmManGerenciamento.ShowModal
//  finally
//    FreeAndNil(FrmManGerenciamento);
//  end;
end;

procedure TFrmPrincipal.act_Sis_LogoffExecute(Sender: TObject);
var
  Count : word;
begin
  // Fechar todas as janelas
  for Count := 0 to ComponentCount - 1 do
    if Components[Count] is TForm then
      TForm(Components[Count]).Close;
  UClassUsuario.FinalizarUsuarioLogin;
  AbrirloginSistema;
end;

procedure TFrmPrincipal.act_Sis_Registro_UtilizadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Sis_Registro_Utilizado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmManRegistroUtilizado, FrmManRegistroUtilizado);
  try
    FrmManRegistroUtilizado.ShowModal
  finally
    FreeAndNil(FrmManRegistroUtilizado);
  end;
end;

procedure TFrmPrincipal.act_Sis_SairExecute(Sender: TObject);
begin
  if (MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end;
end;

procedure TFrmPrincipal.act_SkinExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmManSkins, frmManSkins);
  try
    frmManSkins.ShowModal;
  finally
    FreeAndNil(frmManSkins);
  end;
end;

procedure TFrmPrincipal.act_Tipo_ServicoExecute(Sender: TObject);
begin
//  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Tipo_Servico.Name))) then
//  begin
//    MessageDlg('Formulário não habilitado para esse sistema, contacte o responsável pelo sistema.', mtInformation, [mbOk], 0);
//    Exit;
//  end;
//  if (not Assigned(FrmCadTipoServico)) then
//    FrmCadTipoServico := TFrmCadTipoServico.Create(Self);
//  FrmCadTipoServico.Show;
//  FrmCadTipoServico.WindowState := wsNormal;
end;

procedure TFrmPrincipal.CarregarParametrosSistema;
var
  vCaminhoLogo, CaminhoINI: string;
  ArquivoINI: TIniFile;
begin
  FrmPrincipal.Caption := 'Sistema Gerenciador <--> '+ TGlobal.GetInstance.EmpRazao_social + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
  // Carregar informações da barra de status na página inicial
  // Carregar informações da barra de status na página inicial
  statPrincipal.Panels[0].Text := 'Empresa: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[1].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[3].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe;
  statPrincipal.Panels[5].Text := 'Servidor: ' + dmbase.fdconBase.Params.Values['Server'];

  if (TGlobal.GetInstance.StatusLicenca = 'A') then
    statPrincipal.Panels[2].Text := 'LICENÇA ATIVADA'
  else
  if (TGlobal.GetInstance.StatusLicenca = 'B') then
    statPrincipal.Panels[2].Text := 'Sistema Bloqueado'
  else
  if (TGlobal.GetInstance.StatusLicenca = 'V') then
    statPrincipal.Panels[2].Text := 'Licença valida até: ' + FormatDateTime('dd/mm/yyyy', TGlobal.GetInstance.ValidadeLicenca);
  TGlobal.GetInstance.CarregarPermissoesUsuario(Acoes);
  //ConstruirArvore;
  //btnFecharArvoreClick(Self);
  textoPanel := statPrincipal.Panels[0].Text;

  //Carregar logo tela principal
  vCaminhoLogo := ExtractFilePath(Application.ExeName) + 'Imagens\Logo.png';
  if FilesExists(vCaminhoLogo) then
 

  CaminhoINI  := ExtractFilePath(Application.ExeName) + 'Conf.INI';
  ArquivoINI := TIniFile.Create(caminhoINI);
  try
    TGlobal.GetInstance.EmpSkin := ArquivoINI.ReadString('SKIN', 'Style', TGlobal.GetInstance.EmpSkin);
  finally
    ArquivoINI.Free;
  end;

  if (TGlobal.GetInstance.EmpSkin <> EmptyStr) then
    TStyleManager.TrySetStyle(TGlobal.GetInstance.EmpSkin)
  else
    TStyleManager.TrySetStyle('Cyan Dusk');
end;

procedure TFrmPrincipal.CyanDusk1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Cyan Dusk');
end;


procedure TFrmPrincipal.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  Application.Terminate;
//  KillTask(Application.ExeName);
end;

procedure TFrmPrincipal.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  CanClose := False;
  if (MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    CanClose := True;
    // Finalizar Login do Usuário
    UClassUsuario.FinalizarUsuarioLogin;
    Application.Terminate;
  end;
end;

procedure TFrmPrincipal.FormCreate(Sender: TObject);
var
  handle: Thandle;
  cArqIni : String;
  Retorno: TModalResult;
  hSysMenu: HMENU;
begin

//  frmAberturaSistema := TfrmAberturaSistema.Create(Application);
//  frmAberturaSistema.show;

  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName) + '\UpBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
   cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName) + '\UpBr.ini');
   cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
   cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
    cxLocalizer.Active := False;

  // Atualizar Atualizações
  UClassControleVersao.AtualizarScript;

  // Verificar Versão se não estiver atualizado abre controle de versões
  if (UClassControleVersao.VerificarAtualizacaoPendente) then
  begin
    Application.CreateForm(TFrmControleVersao, FrmControleVersao);
    try
      FrmControleVersao.ShowModal;
    finally
      FreeAndNil(FrmControleVersao);
    end;
  end;

  cArqIni := ExtractFilePath(Application.ExeName) + 'Ativacao.ini';
  if not FileExists(cArqIni) then
  begin
    Application.CreateForm(TFrmBemVindo, FrmBemVindo);
    try
      Retorno := FrmBemVindo.ShowModal;
      if (Retorno = mrRetry) then
      begin
        TGlobal.GetInstance.Demo := False;
        Application.CreateForm(TfrmManSolicitaLicenca, frmManSolicitaLicenca);
        try
          frmManSolicitaLicenca.ShowModal;
        finally
          FreeAndNil(frmManSolicitaLicenca);
        end;
      end
      else
      if (Retorno = mrOk) then
      begin
        TGlobal.GetInstance.Demo := True;
        AbrirLoginSistema();
        giroHorario := 1;
      end
      else
      begin
        Application.Terminate;
      end;
    finally
      FreeAndNil(FrmBemVindo);
    end;
  end
  else
  begin
//    if (UClassAtivacao.ValidaChave) then
//    begin
      TGlobal.GetInstance.Demo := False;
      AbrirLoginSistema();
      giroHorario := 1;
//    end;
  end;

  FTDI := TTDI.Create(Self, TFrmHome);
  FTDI.MostrarMenuPopup := True;
  FTDI.PageControl.Images := Imagens;
  FTDI.PageControl.Properties.CloseButtonMode := cbmActiveTab;
  FTDI.PageControl.Properties.AllowTabDragDrop := True;
  FTDI.PageControl.Options := [pcoAlwaysShowGoDialogButton,
                               pcoCloseButton,
                               pcoGoDialog,
                               pcoGradient,
                               pcoGradientClientArea,
                               pcoRedrawOnResize];

end;

procedure TFrmPrincipal.FormDestroy(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFrmPrincipal.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_ESCAPE) and( MessageDlg('Tem certeza que deseja Sair do Sistema?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Application.Terminate;
  end
end;

procedure TFrmPrincipal.IcebergClassico1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Luna');
end;

procedure TFrmPrincipal.Personalizar1Click(Sender: TObject);
var
  a: string;
begin
  CustomizeDlg.Show;
end;

procedure TFrmPrincipal.ShapphireKamri1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Sapphire Kamri');
end;

procedure TFrmPrincipal.TimerTimer(Sender: TObject);
procedure _giroHorario();
  begin
    case giroHorario of
      1 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   -';
            giroHorario := 2;
            Exit;
          end;
      2 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   \';
            giroHorario := 3;
            Exit;
          end;
      3 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   |';
            giroHorario := 4;
            Exit;
          end;
      4 : begin
            statPrincipal.Panels[0].Text := textoPanel + '   /';
            giroHorario := 1;
            Exit;
          end;
    end;
  end;
begin
  try
    statPrincipal.Panels[4].Text := TGlobal.getInstance.mostradata() + ' ' + TGlobal.getInstance.mostrahora();
    _giroHorario();
  except
    on E : Exception do
    begin
      Timer.Enabled := False;
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtError, [mbOK], 0);
      Timer.Enabled := True;
    end;
  end;
end;


procedure TFrmPrincipal.Windows1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Windows');
end;

end.
