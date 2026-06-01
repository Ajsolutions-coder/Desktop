program ControleBackup;

uses
  Vcl.Forms,
  UCadPadrao in '..\..\Global\Source\View\UCadPadrao.pas' {FrmCadPadrao},
  UMovPadrao in '..\..\Global\Source\View\UMovPadrao.pas' {FrmMovPadrao},
  UManPadrao in '..\..\Global\Source\View\UManPadrao.pas' {FrmManPadrao},
  URelPadrao in '..\..\Global\Source\View\URelPadrao.pas' {FrmRelPadrao},
  UDMBase in '..\..\ParmaComercial\Source\Model\UDMBase.pas' {DMBase: TDataModule},
  UPrincipal in 'View\UPrincipal.pas' {frmPrincipal},
  UClassCidade in '..\..\Global\Source\Controller\UClassCidade.pas',
  UDMCidade in '..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  UConfFormulario in '..\..\Global\Source\View\UConfFormulario.pas' {frmConfFormulario},
  UDMFormulario in '..\..\Global\Source\Model\UDMFormulario.pas' {DMFormulario: TDataModule},
  UClassFormulario in '..\..\Global\Source\Controller\UClassFormulario.pas',
  UCadECF in 'View\Cad\UCadECF.pas' {frmCadECF},
  UDMECF in 'Model\UDMECF.pas' {DMECF: TDataModule},
  UClassRegistroUtilizado in '..\..\Global\Source\Controller\UClassRegistroUtilizado.pas',
  UDMRegistroUtilizado in '..\..\Global\Source\Model\UDMRegistroUtilizado.pas' {DMRegistroUtilizado: TDataModule},
  UClassECF in 'Controller\UClassECF.pas',
  UClassAuditoria in '..\..\ParmaComercial\Source\Controller\UClassAuditoria.pas',
  UDMAuditoria in '..\..\ParmaComercial\Source\Model\UDMAuditoria.pas' {DMAuditoria: TDataModule},
  UCadSoftHouse in 'View\Cad\UCadSoftHouse.pas' {frmCadSoftHouse},
  UClassSoftHouse in 'Controller\UClassSoftHouse.pas',
  UDMSoftHouse in 'Model\UDMSoftHouse.pas' {DMSoftHouse: TDataModule},
  UManSoftHouse in 'View\Cad\UManSoftHouse.pas' {frmManSoftHouse},
  UManGerarEAD in 'View\Cad\UManGerarEAD.pas' {frmManGerarEAD},
  UClassEAD in 'Controller\UClassEAD.pas',
  UClassECFFormaPgto in 'Controller\UClassECFFormaPgto.pas',
  UManECFFormaPgto in 'View\Cad\UManECFFormaPgto.pas' {frmManECFFormaPgto},
  UManECF in 'View\Cad\UManECF.pas' {frmManECF},
  UntPesquisar in '..\..\Global\Source\View\UntPesquisar.pas' {FrmPesquisar},
  UClassCliente in '..\..\ParmaComercial\Source\Controller\UClassCliente.pas',
  UDMCliente in '..\..\ParmaComercial\Source\Model\UDMCliente.pas' {DMCliente: TDataModule},
  UClassExportarCadastro in '..\..\ParmaComercial\Source\Controller\UClassExportarCadastro.pas',
  UManConsultaCNPJ in '..\..\Global\Source\View\UManConsultaCNPJ.pas' {FrmManConsultaCNPJ},
  UManConsultaCPF in '..\..\Global\Source\View\UManConsultaCPF.pas' {FrmManConsultaCPF},
  UClassFormaPagto in '..\..\ParmaComercial\Source\Controller\UClassFormaPagto.pas',
  UClassVendedor in '..\..\ParmaComercial\Source\Controller\UClassVendedor.pas',
  UClassContato in '..\..\ParmaComercial\Source\Controller\UClassContato.pas',
  UDMVendedor in '..\..\ParmaComercial\Source\Model\UDMVendedor.pas' {DMVendedor: TDataModule},
  UDMContato in '..\..\ParmaComercial\Source\Model\UDMContato.pas' {DMContato: TDataModule},
  UClassTabelaPreco in '..\..\ParmaComercial\Source\Controller\UClassTabelaPreco.pas',
  UDMTabelaPreco in '..\..\ParmaComercial\Source\Model\UDMTabelaPreco.pas' {DMTabelaPreco: TDataModule},
  UClassClienteGrupo in '..\..\ParmaComercial\Source\Controller\UClassClienteGrupo.pas',
  UDMClienteGrupo in '..\..\ParmaComercial\Source\Model\UDMClienteGrupo.pas' {DMClienteGrupo: TDataModule},
  UManContato in '..\..\ParmaComercial\Source\View\Cad\UManContato.pas' {FrmManContato},
  UClassFornecedor in '..\..\ParmaComercial\Source\Controller\UClassFornecedor.pas',
  UDMFornecedor in '..\..\ParmaComercial\Source\Model\UDMFornecedor.pas' {DMFornecedor: TDataModule},
  UManFornecedor in '..\..\ParmaComercial\Source\View\Cad\UManFornecedor.pas' {FrmManFornecedor},
  UManClienteExportar in '..\..\ParmaComercial\Source\View\Cad\UManClienteExportar.pas' {FrmManClienteExportar},
  UManClienteGrupo in '..\..\ParmaComercial\Source\View\Cad\UManClienteGrupo.pas' {frmManClienteGrupo},
  UDMPermissoesECF in 'Model\UDMPermissoesECF.pas' {DMPermissoesECF: TDataModule},
  UManLiberacaoSenha in '..\..\ParmaComercial\Source\View\Cad\UManLiberacaoSenha.pas' {FrmManLiberacaoSenha},
  UClassSenhaLiberacao in '..\..\Minas Rio\Source\Controller\UClassSenhaLiberacao.pas',
  UDMSenhaLiberacao in '..\..\ParmaComercial\Source\Model\UDMSenhaLiberacao.pas' {DMSenhaLiberacao: TDataModule},
  UClassGlobal in '..\..\Global\Source\Controller\UClassGlobal.pas',
  UClassLogin in '..\..\Global\Source\Controller\UClassLogin.pas',
  UClassUsuario in '..\..\Global\Source\Controller\UClassUsuario.pas',
  UClassUsuPerfil in '..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UDMEmpresa in '..\..\Global\Source\Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UDMUsuario in '..\..\Global\Source\Model\UDMUsuario.pas' {DMUsuario: TDataModule},
  UDMUsuPerfil in '..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  UClassEmpresa in '..\..\Global\Source\Controller\UClassEmpresa.pas',
  ULogin in '..\..\Global\Source\View\ULogin.pas' {FrmLogin},
  UCadEmpresa in '..\..\Global\Source\View\UCadEmpresa.pas' {FrmCadEmpresa},
  UCadUsuario in '..\..\Global\Source\View\UCadUsuario.pas' {FrmCadUsuario},
  UCadUsuPerfil in '..\..\Global\Source\View\UCadUsuPerfil.pas' {FrmCadUsuPerfil},
  UManUsuario in '..\..\Global\Source\View\UManUsuario.pas' {FrmManUsuario},
  UManUsuPerfil in '..\..\Global\Source\View\UManUsuPerfil.pas' {FrmManUsuPerfil},
  UManUsuPermissoes in '..\..\Global\Source\View\UManUsuPermissoes.pas' {FrmManUsuPermissoes},
  UManUsuPerfilEscolherForm in '..\..\Global\Source\View\UManUsuPerfilEscolherForm.pas' {FrmManUsuPerfilEscolherForm},
  UManUsuEscolherForm in '..\..\Global\Source\View\UManUsuEscolherForm.pas' {FrmManUsuEscolherForm},
  UManCliente in '..\..\ParmaComercial\Source\View\Cad\UManCliente.pas' {FrmManCliente},
  UCadPermissoesECF in 'View\Cad\UCadPermissoesECF.pas' {frmCadPermissoesECF},
  UManPermissoesECF in 'View\Cad\UManPermissoesECF.pas' {frmManPermissoesECF},
  UDMFormaPagto in '..\..\ParmaComercial\Source\Model\UDMFormaPagto.pas' {DMFormaPagto: TDataModule},
  UClassPlanoContas in '..\..\ParmaComercial\Source\Controller\UClassPlanoContas.pas',
  UDMCaixa in '..\..\ParmaComercial\Source\Model\UDMCaixa.pas' {DMCaixa: TDataModule},
  UDMPlanoContas in '..\..\ParmaComercial\Source\Model\UDMPlanoContas.pas' {DmPlanoContas: TDataModule},
  UManPlanoContas in '..\..\ParmaComercial\Source\View\Cad\UManPlanoContas.pas' {FrmManPlanoContas},
  UClassProdPrecoLicitacao in '..\..\ParmaComercial\Source\Controller\UClassProdPrecoLicitacao.pas',
  UDMProdPrecoLigacao in '..\..\ParmaComercial\Source\Model\UDMProdPrecoLigacao.pas' {DMProdPrecoLicitacao: TDataModule},
  UDMRegiao in '..\..\ParmaComercial\Source\Model\UDMRegiao.pas' {DMRegiao: TDataModule},
  UClassRegiao in '..\..\ParmaComercial\Source\Controller\UClassRegiao.pas',
  UManRegiao in '..\..\ParmaComercial\Source\View\Cad\UManRegiao.pas' {frmManRegiao},
  UClassCaixa in '..\..\ParmaComercial\Source\Controller\UClassCaixa.pas',
  UClassContaBancaria in '..\..\ParmaComercial\Source\Controller\UClassContaBancaria.pas',
  UDMContaBancaria in '..\..\ParmaComercial\Source\Model\UDMContaBancaria.pas' {DMContaBancaria: TDataModule},
  UClassAgencia in '..\..\ParmaComercial\Source\Controller\UClassAgencia.pas',
  UDMAgencia in '..\..\ParmaComercial\Source\Model\UDMAgencia.pas' {DMAgencia: TDataModule},
  UClassBanco in '..\..\ParmaComercial\Source\Controller\UClassBanco.pas',
  UDMBanco in '..\..\ParmaComercial\Source\Model\UDMBanco.pas' {DMBanco: TDataModule},
  UDMProduto in '..\..\ParmaComercial\Source\Model\UDMProduto.pas' {DMProduto: TDataModule},
  UClassTipoServico in '..\..\ParmaComercial\Source\Controller\UClassTipoServico.pas',
  UDMTipoServico in '..\..\ParmaComercial\Source\Model\UDMTipoServico.pas' {DMTipoServico: TDataModule},
  UClassProdGrupo in '..\..\ParmaComercial\Source\Controller\UClassProdGrupo.pas',
  UDMProdGrupo in '..\..\ParmaComercial\Source\Model\UDMProdGrupo.pas' {DMProdGrupo: TDataModule},
  UClassProdMarca in '..\..\ParmaComercial\Source\Controller\UClassProdMarca.pas',
  UClassProdCor in '..\..\ParmaComercial\Source\Controller\UClassProdCor.pas',
  UClassProdSubGrupo in '..\..\ParmaComercial\Source\Controller\UClassProdSubGrupo.pas',
  UDMProdMarca in '..\..\ParmaComercial\Source\Model\UDMProdMarca.pas' {DMProdMarca: TDataModule},
  UDMProdSubGrupo in '..\..\ParmaComercial\Source\Model\UDMProdSubGrupo.pas' {DMProdSubGrupo: TDataModule},
  UClassProdLigacao in '..\..\ParmaComercial\Source\Controller\UClassProdLigacao.pas',
  UDMProdLigacao in '..\..\ParmaComercial\Source\Model\UDMProdLigacao.pas' {DMProdLigacao: TDataModule},
  UDMProdCor in '..\..\ParmaComercial\Source\Model\UDMProdCor.pas' {DMProdCor: TDataModule},
  UClassUnidadeMedida in '..\..\ParmaComercial\Source\Controller\UClassUnidadeMedida.pas',
  UDMUnidadeMedida in '..\..\ParmaComercial\Source\Model\UDMUnidadeMedida.pas' {DMUnidadeMedida: TDataModule},
  UDMGrade in '..\..\ParmaComercial\Source\Model\UDMGrade.pas' {DMGrade: TDataModule},
  UClassGrade in '..\..\ParmaComercial\Source\Controller\UClassGrade.pas',
  UFrmPesquisarProduto in 'View\Cad\UFrmPesquisarProduto.pas' {FrmPesquisarProdutos},
  UManProdPrecoLicitacao in '..\..\ParmaComercial\Source\View\Cad\UManProdPrecoLicitacao.pas' {FrmManProdPrecoLicitacao},
  UManPecaCliente in '..\..\ParmaComercial\Source\View\Cad\UManPecaCliente.pas' {FrmManPecaCliente},
  UClassPecaCliente in '..\..\ParmaComercial\Source\Controller\UClassPecaCliente.pas',
  UDMPecaCliente in '..\..\ParmaComercial\Source\Model\UDMPecaCliente.pas' {DMPecaCliente: TDataModule},
  UManProduto in '..\..\ParmaComercial\Source\View\Cad\UManProduto.pas' {FrmManProduto},
  UClassNCM in '..\..\Global\Source\Controller\UClassNCM.pas',
  UClassNCMGrupo in '..\..\Global\Source\Controller\UClassNCMGrupo.pas',
  UClassNCMTributoMsg in '..\..\Global\Source\Controller\UClassNCMTributoMsg.pas',
  UManProdSubGrupo in '..\..\ParmaComercial\Source\View\Cad\UManProdSubGrupo.pas' {FrmManProdSubGrupo},
  UManProdGrupo in '..\..\ParmaComercial\Source\View\Cad\UManProdGrupo.pas' {FrmManProdGrupo},
  UManProdMarca in '..\..\ParmaComercial\Source\View\Cad\UManProdMarca.pas' {FrmManProdMarca},
  UDMNcm in '..\..\Global\Source\Model\UDMNcm.pas' {DMNCM: TDataModule},
  UCadNCM in '..\..\Global\Source\View\Cad\UCadNCM.pas' {FrmCadNCM},
  UManNCM in '..\..\Global\Source\View\Cad\UManNCM.pas' {FrmManNCM},
  UManProdLigacao in '..\..\ParmaComercial\Source\View\Cad\UManProdLigacao.pas' {FrmManProdLigacao},
  UManProdutoChassi in '..\..\ParmaComercial\Source\View\Cad\UManProdutoChassi.pas' {FrmManProdutoChassi},
  UManProdCor in '..\..\ParmaComercial\Source\View\Cad\UManProdCor.pas' {FrmManProdCor},
  UManProdutoUnidade in '..\..\ParmaComercial\Source\View\Cad\UManProdutoUnidade.pas' {FrmManProdutoUnidade},
  UManProdutoGrade in '..\..\ParmaComercial\Source\View\Cad\UManProdutoGrade.pas' {FrmManProdutoGrade},
  UManGrade in '..\..\ParmaComercial\Source\View\Cad\UManGrade.pas' {FrmManGrade},
  UManProdutoComposicao in '..\..\ParmaComercial\Source\View\Cad\UManProdutoComposicao.pas' {FrmManProdutoComposicao},
  UManProdutoPromocao in '..\..\ParmaComercial\Source\View\Cad\UManProdutoPromocao.pas' {FrmManProdutoPromocao},
  UClassNaturezaOperacao in '..\..\ParmaComercial\Source\Controller\UClassNaturezaOperacao.pas',
  UDMNaturezaOperacao in '..\..\ParmaComercial\Source\Model\UDMNaturezaOperacao.pas' {DMNaturezaOperacao: TDataModule},
  UDMNCMGrupo in '..\..\Global\Source\Model\UDMNCMGrupo.pas' {DMNCMGrupo: TDataModule},
  UClassCEST in '..\..\ParmaComercial\Source\Controller\UClassCEST.pas',
  UDMCest in '..\..\ParmaComercial\Source\Model\UDMCest.pas' {DMCEST: TDataModule},
  UDMNCMTributoMsg in '..\..\Global\Source\Model\UDMNCMTributoMsg.pas' {DMNCMTributoMsg: TDataModule},
  UManNCMGrupo in '..\..\Global\Source\View\Cad\UManNCMGrupo.pas' {FrmManNCMGrupo},
  UClassCFOP in '..\..\ParmaComercial\Source\Controller\UClassCFOP.pas',
  UDMCfop in '..\..\ParmaComercial\Source\Model\UDMCfop.pas' {DMCFOP: TDataModule},
  UClassCFOPGrupo in '..\..\ParmaComercial\Source\Controller\UClassCFOPGrupo.pas',
  UDMCfopGrupo in '..\..\ParmaComercial\Source\Model\UDMCfopGrupo.pas' {DMCfopGrupo: TDataModule},
  UManNCMTributos in '..\..\Global\Source\View\Cad\UManNCMTributos.pas' {FrmManNCMTributo},
  UManNCMTributoMsg in '..\..\Global\Source\View\Cad\UManNCMTributoMsg.pas' {FrmManNCMTributoMsg},
  UManCEST in '..\..\ParmaComercial\Source\View\Cad\UManCEST.pas' {FrmManCest},
  UManProdTabelaServ in '..\..\ParmaComercial\Source\View\Cad\UManProdTabelaServ.pas' {FrmManProdTabelaServ},
  UManTipoServico in '..\..\ParmaComercial\Source\View\Cad\UManTipoServico.pas' {FrmManTipoServico},
  UClassMovimentoConta in '..\..\ParmaComercial\Source\Controller\UClassMovimentoConta.pas',
  UDMMovimentoConta in '..\..\ParmaComercial\Source\Model\UDMMovimentoConta.pas' {DMMovimentoConta: TDataModule},
  UDMGondola in 'Model\UDMGondola.pas' {DMGondola: TDataModule},
  UClassGondola in 'Controller\UClassGondola.pas',
  UConfEstacao in '..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  UClassProduto in 'Controller\UClassProduto.pas',
  UClassPais in '..\..\Global\Source\Controller\UClassPais.pas',
  UDMPais in '..\..\Global\Source\Model\UDMPais.pas' {DMPais: TDataModule},
  UManBorderoRecebimento in '..\..\ParmaComercial\Source\View\Mov\UManBorderoRecebimento.pas' {FrmManBorderoRecebimento},
  UDMBorderoRecebimento in '..\..\ParmaComercial\Source\Model\UDMBorderoRecebimento.pas' {DMBorderoRecebimento: TDataModule},
  UClassBorderoRecebimento in '..\..\ParmaComercial\Source\Controller\UClassBorderoRecebimento.pas',
  UManMovimentoContaBancaria in '..\..\ParmaComercial\Source\View\Cad\UManMovimentoContaBancaria.pas' {FrmManMovimentoContaBancaria},
  UClassPermissoesECF in 'Controller\UClassPermissoesECF.pas',
  UClassRecebimento in '..\..\ParmaComercial\Source\Controller\UClassRecebimento.pas',
  UCadBoletoConf in '..\..\ParmaComercial\Source\View\Mov\UCadBoletoConf.pas' {FrmCadBoletoConf},
  UDMBoleto in '..\..\ParmaComercial\Source\Model\UDMBoleto.pas' {DMBoleto: TDataModule},
  UDMRecebimento in '..\..\ParmaComercial\Source\Model\UDMRecebimento.pas' {DMRecebimento: TDataModule},
  UClassBoleto in '..\..\ParmaComercial\Source\Controller\UClassBoleto.pas',
  UManBoletoConf in '..\..\ParmaComercial\Source\View\Mov\UManBoletoConf.pas' {FrmManBoletoConf},
  UClassChequeRecebido in '..\..\ParmaComercial\Source\Controller\UClassChequeRecebido.pas',
  UDMChequeRecebido in '..\..\ParmaComercial\Source\Model\UDMChequeRecebido.pas' {DMChequeRecebido: TDataModule},
  UClassMovimentoCaixa in '..\..\ParmaComercial\Source\Controller\UClassMovimentoCaixa.pas',
  UDMMovimentoCaixa in '..\..\ParmaComercial\Source\Model\UDMMovimentoCaixa.pas' {DMMovimentoCaixa: TDataModule},
  UManBorderoRecSelecionarRec in '..\..\ParmaComercial\Source\View\Mov\UManBorderoRecSelecionarRec.pas' {FrmManBorderoRecSelecionarRec},
  UManChequeRecebido in '..\..\ParmaComercial\Source\View\Mov\UManChequeRecebido.pas' {FrmManChequeRecebido},
  UManBanco in '..\..\ParmaComercial\Source\View\Cad\UManBanco.pas' {FrmManBanco},
  UManImportarTabIBPT in '..\..\Global\Source\View\Cad\UManImportarTabIBPT.pas' {frmManImportarTabIBPT},
  UManImpressorasSistema in '..\..\Global\Source\View\Mov\UManImpressorasSistema.pas' {frmManImpressorasSistema},
  UClassLocalPreparo in '..\..\ParmaComercial\Source\Controller\UClassLocalPreparo.pas',
  UDMLocalPreparo in '..\..\ParmaComercial\Source\Model\UDMLocalPreparo.pas' {DMLocalPrepraro: TDataModule},
  UManLocalPreparo in '..\..\ParmaComercial\Source\View\Cad\UManLocalPreparo.pas' {FrmManLocalPreparo},
  UPesquisarImpressoras in '..\..\Global\Source\View\UPesquisarImpressoras.pas' {FrmPesquisarImpressoras},
  UManProdutoComplemento in '..\..\ParmaComercial\Source\View\Cad\UManProdutoComplemento.pas' {FrmManProdutoComplemento},
  UClassComplemento in '..\..\ParmaComercial\Source\Controller\UClassComplemento.pas',
  UDMComplemento in '..\..\ParmaComercial\Source\Model\UDMComplemento.pas' {DMComplemento: TDataModule},
  UManComplemento in '..\..\ParmaComercial\Source\View\Cad\UManComplemento.pas' {FrmManComplemento},
  UManECFRelGerencial in 'View\Cad\UManECFRelGerencial.pas' {frmManECFRelGerencial},
  UClassECFRelGerencial in 'Controller\UClassECFRelGerencial.pas',
  UManEmpresa in 'View\Cad\UManEmpresa.pas' {FrmManEmpresa},
  UCadAliquotas in 'View\Cad\UCadAliquotas.pas' {frmCadAliquotas},
  UManAlterarPrecoTabelaCliente in 'View\Mov\UManAlterarPrecoTabelaCliente.pas' {frmManAlterarPrecoTabelaCliente},
  UManProdutoSelecionar in '..\..\ParmaComercial\Source\View\Cad\UManProdutoSelecionar.pas' {FrmManProdutoSelecionar},
  UManProdutoGradeIdentificacao in '..\..\ParmaComercial\Source\View\Cad\UManProdutoGradeIdentificacao.pas' {frmManProdutoGradeIdentificacao},
  UManProdModoPreparo in '..\..\ParmaComercial\Source\View\Cad\UManProdModoPreparo.pas' {frmManProdModoPreparo},
  UDMProdModoPreparo in '..\..\ParmaComercial\Source\Model\UDMProdModoPreparo.pas' {DMProdModoPreparo: TDataModule},
  UClassProdModoPreparo in '..\..\ParmaComercial\Source\Controller\UClassProdModoPreparo.pas',
  UDMModoPreparo in '..\..\ParmaComercial\Source\Model\UDMModoPreparo.pas' {DMModoPreparo: TDataModule},
  UClassModoPreparo in '..\..\ParmaComercial\Source\Controller\UClassModoPreparo.pas',
  UManModoPreparo in '..\..\ParmaComercial\Source\View\Cad\UManModoPreparo.pas' {frmManModoPreparo},
  UManUsuarioMsgSistema in '..\..\Global\Source\View\UManUsuarioMsgSistema.pas' {frmManUsuarioMsgSistema},
  UMovNCMUsados in '..\..\ParmaComercial\Source\View\Mov\UMovNCMUsados.pas' {frmMovNCMUsados},
  UManAlteracaoNCM in '..\..\ParmaComercial\Source\View\Mov\UManAlteracaoNCM.pas' {frmManAlteracaoNCM},
  UFrmManInventarioTXT in '..\..\ParmaComercial\Source\View\Mov\UFrmManInventarioTXT.pas' {FrmManInventarioTXT},
  UClassInventario in '..\..\Global\Source\Controller\UClassInventario.pas',
  UDMInventario in '..\..\Global\Source\Model\UDMInventario.pas' {DMInventario: TDataModule},
  UManInventario in '..\..\Global\Source\View\UManInventario.pas' {frmManInventario},
  UManInventarioSelItens in '..\..\Global\Source\View\UManInventarioSelItens.pas' {frmManInventarioSelItens},
  UManNCMCalcMVA in '..\..\ParmaDistribuidora\Source\View\Mov\UManNCMCalcMVA.pas' {FrmManNCMCalcMVA},
  UClassEstado in '..\..\Global\Source\Controller\UClassEstado.pas',
  UDMEstado in '..\..\Global\Source\Model\UDMEstado.pas' {DMEstado: TDataModule},
  UDMSetorMov in '..\..\ParmaDistribuidora\Source\Model\UDMSetorMov.pas' {DMSetorMov: TDataModule},
  UManSetorMov in '..\..\ParmaDistribuidora\Source\View\Mov\UManSetorMov.pas' {frmManSetorMov},
  UClassSetorMov in '..\..\ParmaDistribuidora\Source\Controller\UClassSetorMov.pas',
  UCadLicencas in 'View\Cad\UCadLicencas.pas' {FrmCadLicencas},
  UManLicencaAlterar in 'View\Cad\UManLicencaAlterar.pas' {FrmManLicencaAlterar},
  UManLicenca in 'View\Cad\UManLicenca.pas' {FrmManLicenca},
  UDMLicencas in '..\Source\Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UClassLicencas in '..\Source\Controler\UClassLicencas.pas',
  uPainelAWS in 'AWS\uPainelAWS.pas' {frmPainelAWS};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMFormulario, DMFormulario);
  Application.CreateForm(TDMECF, DMECF);
  Application.CreateForm(TDMRegistroUtilizado, DMRegistroUtilizado);
  Application.CreateForm(TDMAuditoria, DMAuditoria);
  Application.CreateForm(TDMSoftHouse, DMSoftHouse);
  Application.CreateForm(TDMCliente, DMCliente);
  Application.CreateForm(TDMVendedor, DMVendedor);
  Application.CreateForm(TDMContato, DMContato);
  Application.CreateForm(TDMTabelaPreco, DMTabelaPreco);
  Application.CreateForm(TDMClienteGrupo, DMClienteGrupo);
  Application.CreateForm(TDMFornecedor, DMFornecedor);
  Application.CreateForm(TDMPermissoesECF, DMPermissoesECF);
  Application.CreateForm(TDMSenhaLiberacao, DMSenhaLiberacao);
  Application.CreateForm(TDMEmpresa, DMEmpresa);
  Application.CreateForm(TDMUsuario, DMUsuario);
  Application.CreateForm(TDMFormaPagto, DMFormaPagto);
  Application.CreateForm(TDMCaixa, DMCaixa);
  Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
  Application.CreateForm(TDMProdPrecoLicitacao, DMProdPrecoLicitacao);
  Application.CreateForm(TDMRegiao, DMRegiao);
  Application.CreateForm(TDMContaBancaria, DMContaBancaria);
  Application.CreateForm(TDMAgencia, DMAgencia);
  Application.CreateForm(TDMContaBancaria, DMContaBancaria);
  Application.CreateForm(TDMBanco, DMBanco);
  Application.CreateForm(TDMAgencia, DMAgencia);
  Application.CreateForm(TDMBanco, DMBanco);
  Application.CreateForm(TDMProduto, DMProduto);
  Application.CreateForm(TDMTipoServico, DMTipoServico);
  Application.CreateForm(TDMProdGrupo, DMProdGrupo);
  Application.CreateForm(TDMProdMarca, DMProdMarca);
  Application.CreateForm(TDMProdMarca, DMProdMarca);
  Application.CreateForm(TDMProdSubGrupo, DMProdSubGrupo);
  Application.CreateForm(TDMProdLigacao, DMProdLigacao);
  Application.CreateForm(TDMProdCor, DMProdCor);
  Application.CreateForm(TDMUnidadeMedida, DMUnidadeMedida);
  Application.CreateForm(TDMGrade, DMGrade);
  Application.CreateForm(TDMPecaCliente, DMPecaCliente);
  Application.CreateForm(TDMNCM, DMNCM);
  Application.CreateForm(TDMNaturezaOperacao, DMNaturezaOperacao);
  Application.CreateForm(TDMNCMGrupo, DMNCMGrupo);
  Application.CreateForm(TDmPlanoContas, DmPlanoContas);
  Application.CreateForm(TDMCEST, DMCEST);
  Application.CreateForm(TDMPais, DMPais);
  Application.CreateForm(TDMBorderoRecebimento, DMBorderoRecebimento);
  Application.CreateForm(TDMNCMTributoMsg, DMNCMTributoMsg);
  Application.CreateForm(TDMBoleto, DMBoleto);
  Application.CreateForm(TDMCFOP, DMCFOP);
  Application.CreateForm(TDMRecebimento, DMRecebimento);
  Application.CreateForm(TDMEstado, DMEstado);
  Application.CreateForm(TDMChequeRecebido, DMChequeRecebido);
  Application.CreateForm(TDMLocalPrepraro, DMLocalPrepraro);
  Application.CreateForm(TDMComplemento, DMComplemento);
  Application.CreateForm(TDMProdModoPreparo, DMProdModoPreparo);
  Application.CreateForm(TDMModoPreparo, DMModoPreparo);
  Application.CreateForm(TDMMovimentoConta, DMMovimentoConta);
  Application.CreateForm(TDMMovimentoCaixa, DMMovimentoCaixa);
  Application.CreateForm(TDMInventario, DMInventario);
  Application.CreateForm(TDMGondola, DMGondola);
  Application.CreateForm(TDMCfopGrupo, DMCfopGrupo);
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.CreateForm(TDMLicencas, DMLicencas);
  Application.CreateForm(TfrmPainelAWS, frmPainelAWS);
  Application.Run;
end.
