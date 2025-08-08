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
  dxSkinXmas2008Blue, cxLocalization, Winapi.ShellAPI,
  UClassLicencas, UDMLicencas, UCadLicencas, UMovRecebimento,
  UMovBorderoRecebimento, UMovMovimentoCaixa, UMovFechamentoCxFin, UCadCaixa,
  UCadContaBancaria, UCadAgencia, UCadBanco, UCadPlanoContas, UCadFornecedor,
  UMovPagamento, UMovBorderoPagamento, UMovChequeEmitido, UMovCupomFiscal;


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
    act_Cad_Usuario: TAction;
    act_Cad_Empresa: TAction;
    act_Cad_Cidade: TAction;
    act_Conf_Formulario: TAction;
    act_Sis_Sair: TAction;
    act_Sis_Logoff: TAction;
    act_Cad_Usu_Perfil: TAction;
    dxskncntrlr1: TdxSkinController;
    tvwPrincipal: TTreeView;
    ilTreeView: TImageList;
    tlb1: TToolBar;
    btnMostrarArvore: TToolButton;
    btnExpandir: TToolButton;
    btnRecolher: TToolButton;
    btnFecharArvore: TToolButton;
    imgri: TImage;
    act_Sis_Registro_Utilizado: TAction;
    ImagensGrandes: TImageList;
    cxLocalizer: TcxLocalizer;
    act_Cad_Licencas: TAction;
    statPrincipal: TStatusBar;
    act_Cad_Estado: TAction;
    act_Mov_Auditoria: TAction;
    act_Cad_Tipo_Apto: TAction;
    act_Cad_Apto: TAction;
    act_Cad_Cliente: TAction;
    act_Cad_Produto: TAction;
    act_Mov_Hospedagem: TAction;
    act_Cad_Convenio: TAction;
    act_Mov_Bordero_Recebimento: TAction;
    act_Mov_Recebimento: TAction;
    act_Mov_Movimento_Caixa: TAction;
    act_Mov_Fechamento_Cx_Fin: TAction;
    act_Cad_Caixa: TAction;
    act_Cad_Conta_Bancaria: TAction;
    act_Cad_Agencia: TAction;
    act_Cad_Banco: TAction;
    act_Mov_Hospedagem_Periodo: TAction;
    act_Mov_Bordero_Deposito: TAction;
    act_Mov_Bordero_Comp_Cartao: TAction;
    act_Mov_Cheque_Recebido: TAction;
    act_Mov_Pagamento: TAction;
    act_Mov_Bordero_Pagamento: TAction;
    act_Mov_Cheque_Emitido: TAction;
    act_Cad_Plano_Contas: TAction;
    act_Cad_Fornecedor: TAction;
    act_Mov_Acerto_Estoque: TAction;
    act_FastReport: TAction;
    act_Mov_Sintegra: TAction;
    act_Rel_Produtos_Vendidos: TAction;
    act_Rel_Contas_Receber: TAction;
    act_Rel_Estoque: TAction;
    act_Mov_Cupom_Fiscal: TAction;
    act_Mov_Reducao_Z: TAction;

    procedure Personalizar1Click(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure act_Cad_UsuarioExecute(Sender: TObject);
    procedure act_Cad_EmpresaExecute(Sender: TObject);
    procedure act_Cad_CidadeExecute(Sender: TObject);
    procedure act_Conf_FormularioExecute(Sender: TObject);
    procedure act_Cad_LicencasExecute(Sender: TObject);
    procedure act_Sis_SairExecute(Sender: TObject);
    procedure act_Suporte_SistemaExecute(Sender: TObject);
    procedure act_Sis_LogoffExecute(Sender: TObject);
    procedure act_Sis_Registro_UtilizadoExecute(Sender: TObject);
    procedure act_Cad_Usu_PerfilExecute(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Windows1Click(Sender: TObject);
    procedure CyanDusk1Click(Sender: TObject);
    procedure IcebergClassico1Click(Sender: TObject);
    procedure ShapphireKamri1Click(Sender: TObject);
    procedure btnFecharArvoreClick(Sender: TObject);
    procedure btnRecolherClick(Sender: TObject);
    procedure btnExpandirClick(Sender: TObject);
    procedure btnMostrarArvoreClick(Sender: TObject);
    procedure tvwPrincipalDblClick(Sender: TObject);
    procedure CustomizeDlgClose(Sender: TObject);
    procedure AcoesExecute(Action: TBasicAction; var Handled: Boolean);
    procedure act_Cad_EstadoExecute(Sender: TObject);
    procedure act_Mov_AuditoriaExecute(Sender: TObject);
    procedure act_Cad_Tipo_AptoExecute(Sender: TObject);
    procedure act_Cad_AptoExecute(Sender: TObject);
    procedure act_Cad_ClienteExecute(Sender: TObject);
    procedure act_Cad_ProdutoExecute(Sender: TObject);
    procedure act_Mov_HospedagemExecute(Sender: TObject);
    procedure act_Cad_ConvenioExecute(Sender: TObject);
    procedure act_Mov_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
    procedure act_Mov_Movimento_CaixaExecute(Sender: TObject);
    procedure act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
    procedure act_Cad_CaixaExecute(Sender: TObject);
    procedure act_Cad_Conta_BancariaExecute(Sender: TObject);
    procedure act_Cad_AgenciaExecute(Sender: TObject);
    procedure act_Cad_BancoExecute(Sender: TObject);
    procedure act_Mov_Hospedagem_PeriodoExecute(Sender: TObject);
    procedure act_Mov_Bordero_DepositoExecute(Sender: TObject);
    procedure act_Mov_Bordero_Comp_CartaoExecute(Sender: TObject);
    procedure act_Mov_Cheque_RecebidoExecute(Sender: TObject);
    procedure act_Cad_Plano_ContasExecute(Sender: TObject);
    procedure act_Cad_FornecedorExecute(Sender: TObject);
    procedure act_Mov_PagamentoExecute(Sender: TObject);
    procedure act_Mov_Bordero_PagamentoExecute(Sender: TObject);
    procedure act_Mov_Cheque_EmitidoExecute(Sender: TObject);
    procedure act_Mov_Acerto_EstoqueExecute(Sender: TObject);
    procedure act_FastReportExecute(Sender: TObject);
    procedure act_Mov_SintegraExecute(Sender: TObject);
    procedure act_Rel_Produtos_VendidosExecute(Sender: TObject);
    procedure act_Rel_Contas_ReceberExecute(Sender: TObject);
    procedure act_Rel_EstoqueExecute(Sender: TObject);
    procedure act_Mov_Cupom_FiscalExecute(Sender: TObject);
    procedure act_Mov_Reducao_ZExecute(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirloginSistema();
    procedure ConstruirArvore;
    function EncontrarNo(const aNome: string): TTreeNode;

  public
    { Public declarations }
    procedure CarregarParametrosSistema();
  end;

var
  FrmPrincipal: TFrmPrincipal;
  TextoPanel: String;
  giroHorario: Integer;

implementation

{$R *.dfm}

uses  ULogin, UCadUsuario, UCadEmpresa, UCadCidade, UClassFormulario, UConfFormulario,
  UCadUsuPerfil, UDMBase, UManRegistroUtilizado, UClassUsuario, UCadRegiao,
  UCadEstado, UManEmpresa, UBemVindo, UManSolicitaLicenca, UClassAtivacao, UMovAuditoria, UCadTipoApto, UCadApto, UCadCliente, UCadProduto, UMovHospedagem, UCadConvenio,
  UMovHospedagemPeriodo, UMovBorderoCompensarCartao, UMovBorderoDeposito,
  UMovChequeRecebido, UMovAcertoEstoque, UManFastReport, UMovSintegra, URelListagemProdutosVendidos, URelListagemContasReceber, UMovReducaoZ;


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
        if not(TGlobal.GetInstance.Demo) and not(TGlobal.GetInstance.UsuarioParmasoft) then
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
          // ValidarLicenca
                   // Se passar na validação Grava Serial
//          if (UClassLicencas.ValidarLicenca(vMensagem)) then
//          begin
//            CarregarParametrosSistema();
//            if (vMensagem <> EmptyStr) then
//              MessageDlg(vMensagem, mtInformation, [mbOk], 0);
//          end
//          else
//          begin
//            raise Exception.Create(vMensagem);
//          end;

        end;
        ActionMainMenuBar.ActionClient.Items[Pred(ActionMainMenuBar.ActionClient.Items[0].ActionClients.Count)].Visible := TGlobal.GetInstance.UsuarioParmasoft;
        ConstruirArvore;
        btnFecharArvoreClick(Self);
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

procedure TFrmPrincipal.AcoesExecute(Action: TBasicAction;
  var Handled: Boolean);
var
  no: TTreeNode;
begin
  no := EncontrarNo(TAction (Action).Caption);
  tvwPrincipal.Select(no, []);
end;

procedure TFrmPrincipal.act_Mov_Acerto_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Acerto_Estoque.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovAcertoEstoque, FrmMovAcertoEstoque);
//  try
//    FrmMovAcertoEstoque.ShowModal
//  finally
//    FreeAndNil(FrmMovAcertoEstoque);
//  end;
  if (not Assigned(FrmMovAcertoEstoque)) then
    FrmMovAcertoEstoque := TFrmMovAcertoEstoque.Create(Self);
  FrmMovAcertoEstoque.Show;
  FrmMovAcertoEstoque.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_AuditoriaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Auditoria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovAuditoria)) then
    FrmMovAuditoria := TFrmMovAuditoria.Create(nil);
  FrmMovAuditoria.Show;
  FrmMovAuditoria.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_Comp_CartaoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Comp_Cartao.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovBorderoCompensarCartao)) then
    FrmMovBorderoCompensarCartao := TFrmMovBorderoCompensarCartao.Create(nil);
  FrmMovBorderoCompensarCartao.Show;
  FrmMovBorderoCompensarCartao.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_DepositoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Deposito.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovBorderoDeposito)) then
    FrmMovBorderoDeposito := TFrmMovBorderoDeposito.Create(nil);
  FrmMovBorderoDeposito.Show;
  FrmMovBorderoDeposito.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_PagamentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovBorderoPagamento)) then
    FrmMovBorderoPagamento := TFrmMovBorderoPagamento.Create(nil);
  FrmMovBorderoPagamento.Show;
  FrmMovBorderoPagamento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Bordero_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Bordero_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovBorderoRecebimento)) then
    FrmMovBorderoRecebimento := TFrmMovBorderoRecebimento.Create(nil);
  FrmMovBorderoRecebimento.Show;
  FrmMovBorderoRecebimento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cheque_EmitidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cheque_Emitido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovChequeEmitido)) then
    FrmMovChequeEmitido := TFrmMovChequeEmitido.Create(Self);
  FrmMovChequeEmitido.Show;
  FrmMovChequeEmitido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cheque_RecebidoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cheque_Recebido.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovChequeRecebido)) then
    FrmMovChequeRecebido := TFrmMovChequeRecebido.Create(Self);
  FrmMovChequeRecebido.Show;
  FrmMovChequeRecebido.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Cupom_FiscalExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Cupom_Fiscal.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovCupomFiscal, FrmMovCupomFiscal);
//  try
//    FrmMovCupomFiscal.ShowModal
//  finally
//    FreeAndNil(FrmMovCupomFiscal);
//  end;
  if (not Assigned(FrmMovCupomFiscal)) then
    FrmMovCupomFiscal := TFrmMovCupomFiscal.Create(Self);
  FrmMovCupomFiscal.Show;
  FrmMovCupomFiscal.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Fechamento_Cx_FinExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Fechamento_Cx_Fin.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovFichaProducao, FrmMovFichaProducao);
//  try
//    FrmMovFichaProducao.ShowModal
//  finally
//    FreeAndNil(FrmMovFichaProducao);
//  end;
  if (not Assigned(FrmMovFechamentoCxFin)) then
    FrmMovFechamentoCxFin := TFrmMovFechamentoCxFin.Create(Self);
  FrmMovFechamentoCxFin.Show;
  FrmMovFechamentoCxFin.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_HospedagemExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Hospedagem.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovHospedagem)) then
    FrmMovHospedagem := TFrmMovHospedagem.Create(Self);
  FrmMovHospedagem.Show;
  FrmMovHospedagem.WindowState := wsMaximized;
end;

procedure TFrmPrincipal.act_Mov_Hospedagem_PeriodoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Hospedagem_Periodo.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovHospedagemPeriodo)) then
    FrmMovHospedagemPeriodo := TFrmMovHospedagemPeriodo.Create(Self);
  FrmMovHospedagemPeriodo.Show;
end;

procedure TFrmPrincipal.act_Mov_Movimento_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Movimento_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovMovimentoCaixa, FrmMovMovimentoCaixa);
//  try
//    FrmMovMovimentoCaixa.ShowModal
//  finally
//    FreeAndNil(FrmMovMovimentoCaixa);
//  end;
  if (not Assigned(FrmMovMovimentoCaixa)) then
    FrmMovMovimentoCaixa := TFrmMovMovimentoCaixa.Create(Self);
  FrmMovMovimentoCaixa.Show;
  FrmMovMovimentoCaixa.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_PagamentoExecute(Sender: TObject);
begin
   if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Pagamento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovPagamento, FrmMovPagamento);
//  try
//    FrmMovPagamento.ShowModal
//  finally
//    FreeAndNil(FrmMovPagamento);
//  end;
  if (not Assigned(FrmMovPagamento)) then
    FrmMovPagamento := TFrmMovPagamento.Create(Self);
  FrmMovPagamento.Show;
  FrmMovPagamento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_RecebimentoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Recebimento.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmMovRecebimento)) then
    FrmMovRecebimento := TFrmMovRecebimento.Create(Self);
  FrmMovRecebimento.Show;
  FrmMovRecebimento.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_Reducao_ZExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Reducao_Z.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovReducaoZ, FrmMovReducaoZ);
//  try
//    FrmMovReducaoZ.ShowModal
//  finally
//    FreeAndNil(FrmMovReducaoZ);
//  end;
  if (not Assigned(FrmMovReducaoZ)) then
    FrmMovReducaoZ := TFrmMovReducaoZ.Create(Self);
  FrmMovReducaoZ.Show;
  FrmMovReducaoZ.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Mov_SintegraExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Mov_Sintegra.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmMovSintegra, FrmMovSintegra);
//  try
//    FrmMovSintegra.ShowModal
//  finally
//    FreeAndNil(FrmMovSintegra);
//  end;
  if (not Assigned(FrmMovSintegra)) then
    FrmMovSintegra := TFrmMovSintegra.Create(Self);
  FrmMovSintegra.Show;
  FrmMovSintegra.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Rel_Contas_ReceberExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Contas_Receber.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelListagemContasReceber, frmRelListagemContasReceber);
  try
    frmRelListagemContasReceber.ShowModal;
  finally
    FreeAndNil(frmRelListagemContasReceber);
  end;
end;

procedure TFrmPrincipal.act_Rel_Produtos_VendidosExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Produtos_Vendidos.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmRelListagemProdutosVendidos, frmRelListagemProdutosVendidos);
  try
    frmRelListagemProdutosVendidos.ShowModal;
  finally
    FreeAndNil(frmRelListagemProdutosVendidos);
  end;
end;

procedure TFrmPrincipal.act_Rel_EstoqueExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Rel_Estoque.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TfrmRelEstoque, frmRelEstoque);
//  try
//    frmRelEstoque.ShowModal;
//  finally
//    FreeAndNil(frmRelEstoque);
//  end;
end;

procedure TFrmPrincipal.act_Cad_AgenciaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Agencia.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmCadAgencia)) then
    FrmCadAgencia := TFrmCadAgencia.Create(Self);
  FrmCadAgencia.Show;
  FrmCadAgencia.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_AptoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Apto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(frmCadApto)) then
    frmCadApto := TfrmCadApto.Create(Self);
  frmCadApto.Show;
  frmCadApto.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_BancoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Banco.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(FrmCadBanco)) then
    FrmCadBanco := TFrmCadBanco.Create(Self);
  FrmCadBanco.Show;
  FrmCadBanco.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_CaixaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Caixa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadCaixa, frmCadCaixa);
  try
    frmCadCaixa.ShowModal
  finally
    FreeAndNil(frmCadCaixa);
  end;
end;

procedure TFrmPrincipal.act_Cad_CidadeExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cidade.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadCidade, FrmCadCidade);
//  try
//    FrmCadCidade.ShowModal
//  finally
//    FreeAndNil(FrmCadCidade);
//  end;
  if (not Assigned(FrmCadCidade)) then
    FrmCadCidade := TFrmCadCidade.Create(nil);
  FrmCadCidade.Show;
  FrmCadCidade.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ClienteExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Cliente.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadCliente, FrmCadCliente);
  try
    FrmCadCliente.ShowModal
  finally
    FreeAndNil(FrmCadCliente);
  end;
end;

procedure TFrmPrincipal.act_Cad_Conta_BancariaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Conta_Bancaria.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadContaBancaria, FrmCadContaBancaria);
  try
    FrmCadContaBancaria.ShowModal
  finally
    FreeAndNil(FrmCadContaBancaria);
  end;
end;

procedure TFrmPrincipal.act_Cad_ConvenioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Convenio.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TfrmCadConvenio, frmCadConvenio);
  try
    frmCadConvenio.ShowModal
  finally
    FreeAndNil(frmCadConvenio);
  end;
end;

procedure TFrmPrincipal.act_Cad_EmpresaExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Empresa.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadEmpresa, FrmCadEmpresa);
  try
    FrmCadEmpresa.ShowModal
  finally
    FreeAndNil(FrmCadEmpresa);
  end;
//  if (not Assigned(FrmCadEmpresa)) then
//    FrmCadEmpresa := TFrmCadEmpresa.Create(nil);
//  FrmCadEmpresa.Show;
end;

procedure TFrmPrincipal.act_Cad_EstadoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Estado.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(frmCadEstado)) then
    frmCadEstado := TfrmCadEstado.Create(Self);
  frmCadEstado.Show;
  frmCadEstado.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_FornecedorExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Fornecedor.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadFornecedor, FrmCadFornecedor);
//  try
//    FrmCadFornecedor.ShowModal
//  finally
//    FreeAndNil(FrmCadFornecedor);
//  end;
  if (not Assigned(FrmCadFornecedor)) then
    FrmCadFornecedor := TFrmCadFornecedor.Create(Self);
  FrmCadFornecedor.Show;
  FrmCadFornecedor.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_UsuarioExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadUsuario, FrmCadUsuario);
//  try
//    FrmCadUsuario.ShowModal
//  finally
//    FreeAndNil(FrmCadUsuario);
//  end;
  if (not Assigned(FrmCadUsuario)) then
    FrmCadUsuario := TFrmCadUsuario.Create(Self);
  FrmCadUsuario.Show;
  FrmCadUsuario.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_Usu_PerfilExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Usuario.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadUsuPerfil, FrmCadUsuPerfil);
//  try
//    FrmCadUsuPerfil.ShowModal
//  finally
//    FreeAndNil(FrmCadUsuPerfil);
//  end;
  if (not Assigned(FrmCadUsuPerfil)) then
    FrmCadUsuPerfil := TFrmCadUsuPerfil.Create(Self);
  FrmCadUsuPerfil.Show;
  FrmCadUsuPerfil.WindowState := wsNormal;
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

procedure TFrmPrincipal.act_FastReportExecute(Sender: TObject);
begin
  Application.CreateForm(TfrmManFastReport, frmManFastReport);
  try
    frmManFastReport.ShowModal
  finally
    FreeAndNil(frmManFastReport);
  end;
end;

procedure TFrmPrincipal.act_Cad_LicencasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Licencas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;

  DMLicencas.fdconTestarConexao.Connected := False;
  DMLicencas.fdconTestarConexao.Connected := True;
  if not(DMLicencas.fdconTestarConexao.Connected) then
    exit;

  Application.CreateForm(TFrmCadLicencas, FrmCadLicencas);
  try
    FrmCadLicencas.ShowModal
  finally
    FreeAndNil(FrmCadLicencas);
  end;
end;

procedure TFrmPrincipal.act_Cad_Plano_ContasExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Plano_Contas.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
//  Application.CreateForm(TFrmCadPlanoContas, FrmCadPlanoContas);
//  try
//    FrmCadPlanoContas.ShowModal
//  finally
//    FreeAndNil(FrmCadPlanoContas);
//  end;
  if (not Assigned(FrmCadPlanoContas)) then
    FrmCadPlanoContas := TFrmCadPlanoContas.Create(Self);
  FrmCadPlanoContas.Show;
  FrmCadPlanoContas.WindowState := wsNormal;
end;

procedure TFrmPrincipal.act_Cad_ProdutoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Produto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  Application.CreateForm(TFrmCadProduto, FrmCadProduto);
  try
    FrmCadProduto.ShowModal
  finally
    FreeAndNil(FrmCadProduto);
  end;
end;

procedure TFrmPrincipal.act_Cad_Tipo_AptoExecute(Sender: TObject);
begin
  if (not(UClassFormulario.VerificarFormularioHabilitado(act_Cad_Tipo_Apto.Name))) then
  begin
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
    Exit;
  end;
  if (not Assigned(frmCadTipoApto)) then
    frmCadTipoApto := TfrmCadTipoApto.Create(Self);
  frmCadTipoApto.Show;
  frmCadTipoApto.WindowState := wsNormal;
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
    MessageDlg('Formulário não habilitado para esse sistema, contacte a Parmasoft', mtInformation, [mbOk], 0);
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

procedure TFrmPrincipal.act_Suporte_SistemaExecute(Sender: TObject);
var
  vCaminho: string;
begin
  vCaminho := ExtractFilePath(Application.ExeName) + 'Suporte_Remoto.exe';
  if FileExists(vCaminho) then
    ShellExecute(handle, 'open', PChar(vCaminho), '','',SW_SHOWNORMAL);
end;

procedure TFrmPrincipal.btnExpandirClick(Sender: TObject);
begin
  tvwPrincipal.FullExpand;
end;

procedure TFrmPrincipal.btnFecharArvoreClick(Sender: TObject);
begin
  tvwPrincipal.FullCollapse;
  tvwPrincipal.Visible := false;
  btnExpandir.Visible := false;
  btnRecolher.Visible := false;
  btnFecharArvore.Visible := false;
  btnMostrarArvore.Visible := true;
end;

procedure TFrmPrincipal.btnMostrarArvoreClick(Sender: TObject);
begin
  tvwPrincipal.Visible := true;
  btnExpandir.Visible := true;
  btnRecolher.Visible := true;
  btnFecharArvore.Visible := true;
  btnMostrarArvore.Visible := False;
end;

procedure TFrmPrincipal.btnRecolherClick(Sender: TObject);
begin
  tvwPrincipal.Select(tvwPrincipal.Items.GetFirstNode,[]);
  tvwPrincipal.FullCollapse;
end;

procedure TFrmPrincipal.CarregarParametrosSistema;
begin
  FrmPrincipal.Caption := 'GP - Gestor Parmasoft Ltda <--> '+ TGlobal.GetInstance.EmpRazao_social + ' - ' + TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj);
  // Carregar informações da barra de status na página inicial
  statPrincipal.Panels[0].Text := 'Empresa: ' + TGlobal.GetInstance.EmpFantasia;
  statPrincipal.Panels[1].Text := 'Usuário: ' + TGlobal.GetInstance.UsuNome;
  statPrincipal.Panels[3].Text := 'Versão: ' + TGlobal.GetInstance.VersaoExe;//'V1.0A';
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
end;

procedure TFrmPrincipal.ConstruirArvore;
var
  i, j: Integer;
  noPai, no: TTreeNode;

  procedure Filho(pNoPai: TTreeNode; pMenu: TActionClientItem);
  var
    i: Integer;
  begin
    for i := 0 to Pred(pMenu.Items[0].ActionClients.Count) do
    begin
      if not(pMenu.Items[i].Visible) then
        Continue;
      no := tvwPrincipal.Items.AddChild(pNoPai, TGlobal.GetInstance.RemoveMascara(pMenu.Items[i].Caption));
      if (Assigned(pMenu.Items[i].Action)) then
        no.Enabled := TAction(pMenu.Items[i].Action).Enabled;
      no.ImageIndex := pMenu.Items[i].ImageIndex;
      no.SelectedIndex := pMenu.Items[i].ImageIndex;
      if pMenu.Items[i].HasItems then
        Filho(no, TActionClientItem(pMenu.Items[i]));
    end;
  end;
begin
 tvwPrincipal.Items.Clear;
  for i := 0 to Pred(ActionMainMenuBar.ActionClient.Items[0].ActionClients.Count) do
  begin
    if not(ActionMainMenuBar.ActionClient.Items[i].Visible) then
      Continue;
    noPai := tvwPrincipal.Items.Add(tvwPrincipal.Items.GetFirstNode, TGlobal.GetInstance.RemoveMascara(ActionMainMenuBar.ActionClient.Items[i].Caption));
    noPai.ImageIndex := -1;
    noPai.SelectedIndex := -1;
    Filho(noPai, ActionMainMenuBar.ActionClient.Items[i]);
  end;
end;

procedure TFrmPrincipal.CustomizeDlgClose(Sender: TObject);
begin
  ConstruirArvore;
end;

procedure TFrmPrincipal.CyanDusk1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Cyan Dusk');
end;

function TFrmPrincipal.EncontrarNo(const aNome: string): TTreeNode;
var
  i: Integer;
begin
  Result := nil;
  with tvwPrincipal.Items do
  begin
    for i := 0 to Pred(Count) do
    begin
      if (Item[i].Text = aNome) then
      begin
        Result := Item[i];
        Break;
      end;
    end;
  end;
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
begin
  //  Arquivo de tradução
  if FileExists(ExtractFilePath(Application.ExeName)+'\UpBr.ini') then // VERIFICA SE EXISTE O ARQUIVO DENTRO DA PASTA
  begin
   cxLocalizer.LoadFromFile(ExtractFilePath(Application.ExeName)+'\UpBr.ini');
   cxLocalizer.LanguageIndex := 1; // MUDA DE LINGUAGEM
   cxLocalizer.Active := TRUE;     // ATIVA O COMPONENTE
  end
  else
    cxLocalizer.Active := False;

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
    if (UClassAtivacao.ValidaChave) then
    begin
      TGlobal.GetInstance.Demo := False;
      AbrirLoginSistema();
      giroHorario := 1;
    end;
  end;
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

procedure TFrmPrincipal.tvwPrincipalDblClick(Sender: TObject);
var
  i: integer;
begin
  for i := 0 to Pred(Acoes.ActionCount) do
  begin
    if (tvwPrincipal.Selected.Text = TAction(Acoes.Actions[i]).Caption) then
      TAction(Acoes.Actions[i]).Execute;
  end;
end;

procedure TFrmPrincipal.Windows1Click(Sender: TObject);
begin
  TStyleManager.SetStyle('Windows');
end;

end.
