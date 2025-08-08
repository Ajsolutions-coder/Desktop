program FrenteFiscal;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  Windows,
  UPrincipal in 'View\UPrincipal.pas' {FrmPrincipal},
  UDMCupomFiscal in 'Model\UDMCupomFiscal.pas' {DMCupomFiscal: TDataModule},
  UClassCupomFiscal in 'Controller\UClassCupomFiscal.pas',
  UDMProdCor in '..\..\ParmaComercial\Source\Model\UDMProdCor.pas' {DMProdCor: TDataModule},
  UDMProdGrupo in '..\..\ParmaComercial\Source\Model\UDMProdGrupo.pas' {DMProdGrupo: TDataModule},
  UDMProdLigacao in '..\..\ParmaComercial\Source\Model\UDMProdLigacao.pas' {DMProdLigacao: TDataModule},
  UDMProdMarca in '..\..\ParmaComercial\Source\Model\UDMProdMarca.pas' {DMProdMarca: TDataModule},
  UDMProdSubGrupo in '..\..\ParmaComercial\Source\Model\UDMProdSubGrupo.pas' {DMProdSubGrupo: TDataModule},
  UDMProduto in '..\..\ParmaComercial\Source\Model\UDMProduto.pas' {DMProduto: TDataModule},
  UClassProdCor in '..\..\ParmaComercial\Source\Controller\UClassProdCor.pas',
  UClassProdLigacao in '..\..\ParmaComercial\Source\Controller\UClassProdLigacao.pas',
  UClassProdMarca in '..\..\ParmaComercial\Source\Controller\UClassProdMarca.pas',
  UClassProdSubGrupo in '..\..\ParmaComercial\Source\Controller\UClassProdSubGrupo.pas',
  UClassProduto in '..\..\ParmaComercial\Source\Controller\UClassProduto.pas',
  UClassAuditoria in '..\..\ParmaComercial\Source\Controller\UClassAuditoria.pas',
  UDMAuditoria in '..\..\ParmaComercial\Source\Model\UDMAuditoria.pas' {DMAuditoria: TDataModule},
  UDMUnidadeMedida in '..\..\ParmaComercial\Source\Model\UDMUnidadeMedida.pas' {DMUnidadeMedida: TDataModule},
  UClassUnidadeMedida in '..\..\ParmaComercial\Source\Controller\UClassUnidadeMedida.pas',
  UClassCliente in '..\..\ParmaComercial\Source\Controller\UClassCliente.pas',
  UDMCliente in '..\..\ParmaComercial\Source\Model\UDMCliente.pas' {DMCliente: TDataModule},
  UClassCidade in '..\..\Global\Source\Controller\UClassCidade.pas',
  UDMCidade in '..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  UClassFormaPagto in '..\..\ParmaComercial\Source\Controller\UClassFormaPagto.pas',
  UDMFormaPagto in '..\..\ParmaComercial\Source\Model\UDMFormaPagto.pas' {DMFormaPagto: TDataModule},
  UClassECF in 'Controller\UClassECF.pas',
  UClassGrade in '..\..\ParmaComercial\Source\Controller\UClassGrade.pas',
  UDMGrade in '..\..\ParmaComercial\Source\Model\UDMGrade.pas' {DMGrade: TDataModule},
  UClassLogin in 'Controller\UClassLogin.pas',
  UClassEmpresa in 'Controller\UClassEmpresa.pas',
  UClassExportarCadastro in '..\..\ParmaComercial\Source\Controller\UClassExportarCadastro.pas',
  UClassProdGrupo in '..\..\ParmaComercial\Source\Controller\UClassProdGrupo.pas',
  UClassConfiguracao in 'Controller\UClassConfiguracao.pas',
  UClassGlobal in '..\..\Global\Source\Controller\UClassGlobal.pas',
  UFrmPesquisaCliente in 'View\Cad\UFrmPesquisaCliente.pas' {frmPesquisaCliente},
  UFrmPesquisaCupomItem in 'View\Cad\UFrmPesquisaCupomItem.pas' {frmPesquisaCupomItem},
  UFrmFinalizarCupom in 'View\Cad\UFrmFinalizarCupom.pas' {FrmFinalizarCupom},
  UManPadrao in '..\..\Global\Source\View\UManPadrao.pas' {FrmManPadrao},
  UntPesquisar in '..\..\Global\Source\View\UntPesquisar.pas' {FrmPesquisar},
  UCadPadrao in '..\..\Global\Source\View\UCadPadrao.pas' {FrmCadPadrao},
  UClassRegistroUtilizado in '..\..\Global\Source\Controller\UClassRegistroUtilizado.pas',
  UDMRegistroUtilizado in '..\..\Global\Source\Model\UDMRegistroUtilizado.pas' {DMRegistroUtilizado: TDataModule},
  UClassUsuario in '..\..\Global\Source\Controller\UClassUsuario.pas',
  UDMUsuario in '..\..\Global\Source\Model\UDMUsuario.pas' {DMUsuario: TDataModule},
  UClassUsuPerfil in '..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UDMUsuPerfil in '..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  UFrmManLiberaAcao in 'View\Cad\UFrmManLiberaAcao.pas' {frmManLiberaAcao},
  UClassPermissoesECF in '..\..\Configura\Source\Controller\UClassPermissoesECF.pas',
  UDMPermissoesECF in '..\..\Configura\Source\Model\UDMPermissoesECF.pas' {DMPermissoesECF: TDataModule},
  UFrmSuprimentoSangria in 'View\Cad\UFrmSuprimentoSangria.pas' {frmSuprimentoSangria},
  UFrmMensagemSistema in 'View\Cad\UFrmMensagemSistema.pas' {frmMensagemSistema},
  UFrmManGerarParcelas in 'View\Cad\UFrmManGerarParcelas.pas' {frmManGerarParcelas},
  UManMenuFiscal in 'View\Cad\UManMenuFiscal.pas' {frmManMenuFiscal},
  UFrmProdutoNaoCadastrado in '..\..\ParmaComercial\Source\View\Mov\UFrmProdutoNaoCadastrado.pas' {FrmProdutoNaoCadastrado},
  UClassNCM in '..\..\Global\Source\Controller\UClassNCM.pas',
  UDMNcm in '..\..\Global\Source\Model\UDMNcm.pas' {DMNCM: TDataModule},
  UFrmManClienteAvulso in 'View\Cad\UFrmManClienteAvulso.pas' {frmManClienteAvulso},
  UFrmManVendaOrcamento in 'View\Cad\UFrmManVendaOrcamento.pas' {frmManVendaOrcamento},
  UManChequeRecebido in 'View\Cad\UManChequeRecebido.pas' {FrmManChequeRecebido},
  UDMChequeRecebido in '..\..\ParmaComercial\Source\Model\UDMChequeRecebido.pas' {DMChequeRecebido: TDataModule},
  UDMBanco in '..\..\ParmaComercial\Source\Model\UDMBanco.pas' {DMBanco: TDataModule},
  UClassBanco in '..\..\ParmaComercial\Source\Controller\UClassBanco.pas',
  UClassChequeRecebido in '..\..\ParmaComercial\Source\Controller\UClassChequeRecebido.pas',
  UClassContaBancaria in '..\..\ParmaComercial\Source\Controller\UClassContaBancaria.pas',
  UDMContaBancaria in '..\..\ParmaComercial\Source\Model\UDMContaBancaria.pas' {DMContaBancaria: TDataModule},
  UClassAgencia in '..\..\ParmaComercial\Source\Controller\UClassAgencia.pas',
  UDMAgencia in '..\..\ParmaComercial\Source\Model\UDMAgencia.pas' {DMAgencia: TDataModule},
  UManInformarVendedor in 'View\Cad\UManInformarVendedor.pas' {frmManInformarVendedor},
  UClassFechamentoCaixa in '..\..\ParmaComercial\Source\Controller\UClassFechamentoCaixa.pas',
  UManFechamentoCaixa in '..\..\ParmaComercial\Source\View\Mov\UManFechamentoCaixa.pas' {FrmManFechamentoCaixa},
  UCadNCM in '..\..\Global\Source\View\Cad\UCadNCM.pas' {FrmCadNCM},
  UManNCM in '..\..\Global\Source\View\Cad\UManNCM.pas' {FrmManNCM},
  UManNCMTributos in '..\..\Global\Source\View\Cad\UManNCMTributos.pas' {FrmManNCMTributo},
  UClassGondola in '..\..\ParmaComercial\Source\Controller\UClassGondola.pas',
  UDMGondola in '..\..\ParmaComercial\Source\Model\UDMGondola.pas' {DMGondola: TDataModule},
  UFrmDescontoAcrescimo in 'View\Cad\UFrmDescontoAcrescimo.pas' {frmDescontoAcrescimo},
  UClassSpedFiscal in '..\..\ParmaComercial\Source\Controller\UClassSpedFiscal.pas',
  UManSpedFiscal in 'View\Mov\UManSpedFiscal.pas' {frmManSpedFiscal},
  UDMSpedFiscal in '..\..\ParmaComercial\Source\Model\UDMSpedFiscal.pas' {DMSpedFiscal: TDataModule},
  UManSintegraSpedFiscal in 'View\Mov\UManSintegraSpedFiscal.pas' {frmManSintegraSpedFiscal},
  UManSintegra in 'View\Mov\UManSintegra.pas' {frmManSintegra},
  UClassSintegra in '..\..\ParmaComercial\Source\Controller\UClassSintegra.pas',
  UDMSintegra in '..\..\ParmaComercial\Source\Model\UDMSintegra.pas' {DMSintegra: TDataModule},
  UManNotaSerieD in 'View\Mov\UManNotaSerieD.pas' {frmManNotaSerieD},
  UClassNotaSerieD in 'Controller\UClassNotaSerieD.pas',
  UDMNotaSerieD in 'Model\UDMNotaSerieD.pas' {DMNotaSerieD: TDataModule},
  UClassProdPrecoLicitacao in '..\..\ParmaComercial\Source\Controller\UClassProdPrecoLicitacao.pas',
  UDMProdPrecoLigacao in '..\..\ParmaComercial\Source\Model\UDMProdPrecoLigacao.pas' {DMProdPrecoLicitacao: TDataModule},
  UClassCFOPGrupo in '..\..\ParmaComercial\Source\Controller\UClassCFOPGrupo.pas',
  UDMNaturezaOperacao in '..\..\ParmaComercial\Source\Model\UDMNaturezaOperacao.pas' {DMNaturezaOperacao: TDataModule},
  UClassNCMGrupo in '..\..\Global\Source\Controller\UClassNCMGrupo.pas',
  UDMNCMGrupo in '..\..\Global\Source\Model\UDMNCMGrupo.pas' {DMNCMGrupo: TDataModule},
  UDMNCMTributoMsg in '..\..\Global\Source\Model\UDMNCMTributoMsg.pas' {DMNCMTributoMsg: TDataModule},
  UDMCfop in '..\..\ParmaComercial\Source\Model\UDMCfop.pas' {DMCFOP: TDataModule},
  UClassCFOP in '..\..\ParmaComercial\Source\Controller\UClassCFOP.pas',
  UClassNaturezaOperacao in '..\..\ParmaComercial\Source\Controller\UClassNaturezaOperacao.pas',
  UClassNCMTributoMsg in '..\..\Global\Source\Controller\UClassNCMTributoMsg.pas',
  UManNCMGrupo in '..\..\Global\Source\View\Cad\UManNCMGrupo.pas' {FrmManNCMGrupo},
  UDMCfopGrupo in '..\..\ParmaComercial\Source\Model\UDMCfopGrupo.pas' {DMCfopGrupo: TDataModule},
  UManNCMTributoMsg in '..\..\Global\Source\View\Cad\UManNCMTributoMsg.pas' {FrmManNCMTributoMsg},
  UCadBoletoConf in '..\..\ParmaComercial\Source\View\Mov\UCadBoletoConf.pas' {FrmCadBoletoConf},
  UDMBoleto in '..\..\ParmaComercial\Source\Model\UDMBoleto.pas' {DMBoleto: TDataModule},
  UClassBoleto in '..\..\ParmaComercial\Source\Controller\UClassBoleto.pas',
  UManBoletoConf in '..\..\ParmaComercial\Source\View\Mov\UManBoletoConf.pas' {FrmManBoletoConf},
  UClassFornecedor in '..\..\ParmaComercial\Source\Controller\UClassFornecedor.pas',
  UDMFornecedor in '..\..\ParmaComercial\Source\Model\UDMFornecedor.pas' {DMFornecedor: TDataModule},
  UClassCaixa in '..\..\ParmaComercial\Source\Controller\UClassCaixa.pas',
  UDMCaixa in '..\..\ParmaComercial\Source\Model\UDMCaixa.pas' {DMCaixa: TDataModule},
  UClassMovimentoCaixa in '..\..\ParmaComercial\Source\Controller\UClassMovimentoCaixa.pas',
  UDMMovimentoCaixa in '..\..\ParmaComercial\Source\Model\UDMMovimentoCaixa.pas' {DMMovimentoCaixa: TDataModule},
  ULogin in 'View\Cad\ULogin.pas' {FrmLogin},
  UClassMovimentoConta in '..\..\ParmaComercial\Source\Controller\UClassMovimentoConta.pas',
  UDMMovimentoConta in '..\..\ParmaComercial\Source\Model\UDMMovimentoConta.pas' {DMMovimentoConta: TDataModule},
  UManObtemCampo in 'View\Mov\UManObtemCampo.pas' {frmManObtemCampo},
  UManExibeMenu in 'View\Mov\UManExibeMenu.pas' {frmManExibeMenu},
  UFrmFinalizarCupomTEF in 'View\Cad\UFrmFinalizarCupomTEF.pas' {frmFinalizarCupomTEF},
  UFrmCupomPesquisaProduto in 'View\Cad\UFrmCupomPesquisaProduto.pas' {FrmCupomPesquisaProduto},
  UDMBase in '..\..\ParmaComercial\Source\Model\UDMBase.pas' {DMBase: TDataModule},
  UDMEmpresa in '..\..\Global\Source\Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UDMRecebimento in '..\..\ParmaComercial\Source\Model\UDMRecebimento.pas' {DMRecebimento: TDataModule},
  UClassRecebimento in '..\..\ParmaComercial\Source\Controller\UClassRecebimento.pas',
  UConfEstacao in '..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  UFrmDescontoAcrescimoCupom in 'View\Cad\UFrmDescontoAcrescimoCupom.pas' {FrmDescontoAcrescimoCupom},
  UClassPais in '..\..\Global\Source\Controller\UClassPais.pas',
  UDMPais in '..\..\Global\Source\Model\UDMPais.pas' {DMPais: TDataModule},
  UManImportarTabIBPT in '..\..\Global\Source\View\Cad\UManImportarTabIBPT.pas' {frmManImportarTabIBPT},
  UFrmCupomPesquisaConvUnidade in 'View\Cad\UFrmCupomPesquisaConvUnidade.pas' {FrmCupomPesquisaConvUnidade},
  UFrmManMapaMesaTouch in 'View\Mov\UFrmManMapaMesaTouch.pas' {frmManMapaMesaTouch},
  UFrmManTransferenciaMesa in 'View\Mov\UFrmManTransferenciaMesa.pas' {frmManTransferenciaMesa},
  UFrmManGerencialMesa in 'View\Mov\UFrmManGerencialMesa.pas' {frmManGerencialMesa},
  UManCancelaItem in 'View\Mov\UManCancelaItem.pas' {frmManCancelaItem},
  UManFxCaixaItem in '..\..\ParmaComercial\Source\View\Mov\UManFxCaixaItem.pas' {frmManFxCaixaItem},
  UDMFechamentoCaixa in '..\..\ParmaComercial\Source\Model\UDMFechamentoCaixa.pas' {DMFechamentoCaixa: TDataModule},
  UMovNCMUsados in '..\..\ParmaComercial\Source\View\Mov\UMovNCMUsados.pas',
  UMovPadrao in '..\..\Global\Source\View\UMovPadrao.pas' {FrmMovPadrao},
  UManAlteracaoNCM in '..\..\ParmaComercial\Source\View\Mov\UManAlteracaoNCM.pas' {frmManAlteracaoNCM},
  UFrmManInventarioTXT in '..\..\ParmaComercial\Source\View\Mov\UFrmManInventarioTXT.pas' {FrmManInventarioTXT},
  UClassInventario in '..\..\Global\Source\Controller\UClassInventario.pas',
  UDMInventario in '..\..\Global\Source\Model\UDMInventario.pas' {DMInventario: TDataModule},
  UManInventario in '..\..\Global\Source\View\UManInventario.pas' {frmManInventario},
  UManInventarioSelItens in '..\..\Global\Source\View\UManInventarioSelItens.pas' {frmManInventarioSelItens},
  Vcl.Themes,
  Vcl.Styles,
  UManNCMCalcMVA in '..\..\ParmaDistribuidora\Source\View\Mov\UManNCMCalcMVA.pas' {FrmManNCMCalcMVA},
  UClassEstado in '..\..\Global\Source\Controller\UClassEstado.pas',
  UDMEstado in '..\..\Global\Source\Model\UDMEstado.pas' {DMEstado: TDataModule};

{$R *.res}

var
  handle: HWND;
  sExename: string;

begin
  Application.Initialize;
  //Verifico se a aplicação já está rodando, se estiver eu não deixo abrir outra
  handle := FindWindow(nil, 'Frente Fiscal Parmasoft');
  if (handle > 0) then
    Application.Terminate;
  Application.MainFormOnTaskbar := True;
  TStyleManager.TrySetStyle('Cyan Dusk');
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMCupomFiscal, DMCupomFiscal);
  Application.CreateForm(TDMProdCor, DMProdCor);
  Application.CreateForm(TDMProdGrupo, DMProdGrupo);
  Application.CreateForm(TDMProdLigacao, DMProdLigacao);
  Application.CreateForm(TDMAuditoria, DMAuditoria);
  Application.CreateForm(TDMProdMarca, DMProdMarca);
  Application.CreateForm(TDMProdSubGrupo, DMProdSubGrupo);
  Application.CreateForm(TDMUnidadeMedida, DMUnidadeMedida);
  Application.CreateForm(TDMProduto, DMProduto);
  Application.CreateForm(TDMCliente, DMCliente);
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMFormaPagto, DMFormaPagto);
  Application.CreateForm(TDMGrade, DMGrade);
  Application.CreateForm(TDMRegistroUtilizado, DMRegistroUtilizado);
  Application.CreateForm(TDMUsuario, DMUsuario);
  Application.CreateForm(TDMPermissoesECF, DMPermissoesECF);
  Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
  Application.CreateForm(TDMNCM, DMNCM);
  Application.CreateForm(TDMChequeRecebido, DMChequeRecebido);
  Application.CreateForm(TDMBanco, DMBanco);
  Application.CreateForm(TDMContaBancaria, DMContaBancaria);
  Application.CreateForm(TDMAgencia, DMAgencia);
  Application.CreateForm(TDMGondola, DMGondola);
  Application.CreateForm(TDMSpedFiscal, DMSpedFiscal);
  Application.CreateForm(TDMFechamentoCaixa, DMFechamentoCaixa);
  Application.CreateForm(TDMSintegra, DMSintegra);
  Application.CreateForm(TDMNotaSerieD, DMNotaSerieD);
  Application.CreateForm(TDMProdPrecoLicitacao, DMProdPrecoLicitacao);
  Application.CreateForm(TDMNaturezaOperacao, DMNaturezaOperacao);
  Application.CreateForm(TDMNCMGrupo, DMNCMGrupo);
  Application.CreateForm(TDMNCMTributoMsg, DMNCMTributoMsg);
  Application.CreateForm(TDMCFOP, DMCFOP);
  Application.CreateForm(TDMBoleto, DMBoleto);
  Application.CreateForm(TDMCfopGrupo, DMCfopGrupo);
  Application.CreateForm(TDMFornecedor, DMFornecedor);
  Application.CreateForm(TDMEstado, DMEstado);
  Application.CreateForm(TDMCaixa, DMCaixa);
  Application.CreateForm(TDMMovimentoCaixa, DMMovimentoCaixa);
  Application.CreateForm(TDMEmpresa, DMEmpresa);
  Application.CreateForm(TDMPais, DMPais);
  Application.CreateForm(TDMMovimentoConta, DMMovimentoConta);
  Application.CreateForm(TDMRecebimento, DMRecebimento);
  Application.CreateForm(TDMInventario, DMInventario);
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
