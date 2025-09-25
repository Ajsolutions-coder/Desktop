program Retaguarda;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  System.IniFiles,
  System.SysUtils,
  Windows,
  UDMCidade in '..\..\..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  UDMEmpresa in '..\..\..\..\Global\Source\Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UDMFormulario in '..\..\..\..\Global\Source\Model\UDMFormulario.pas' {DMFormulario: TDataModule},
  UDMGondola in '..\..\..\..\Global\Source\Model\UDMGondola.pas' {DMGondola: TDataModule},
  UDMGrafico in '..\..\..\..\Global\Source\Model\UDMGrafico.pas' {DMGrafico: TDataModule},
  UDMInventario in '..\..\..\..\Global\Source\Model\UDMInventario.pas' {DMInventario: TDataModule},
  UDMLicencas in '..\..\..\..\Global\Source\Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UDMNcm in '..\..\..\..\Global\Source\Model\UDMNcm.pas' {DMNCM: TDataModule},
  UDMNCMGrupo in '..\..\..\..\Global\Source\Model\UDMNCMGrupo.pas' {DMNCMGrupo: TDataModule},
  UDMNCMTributoMsg in '..\..\..\..\Global\Source\Model\UDMNCMTributoMsg.pas' {DMNCMTributoMsg: TDataModule},
  UDMPais in '..\..\..\..\Global\Source\Model\UDMPais.pas' {DMPais: TDataModule},
  UDMRegistroUtilizado in '..\..\..\..\Global\Source\Model\UDMRegistroUtilizado.pas' {DMRegistroUtilizado: TDataModule},
  UDMSintegra in '..\..\..\..\Global\Source\Model\UDMSintegra.pas' {DMSintegra: TDataModule},
  UDMSpedPisCofins in '..\..\..\..\Global\Source\Model\UDMSpedPisCofins.pas' {DMSpedPisCofins: TDataModule},
  UDMUsuario in '..\..\..\..\Global\Source\Model\UDMUsuario.pas' {DMUsuario: TDataModule},
  UDMUsuPerfil in '..\..\..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  GifImage in '..\..\..\..\Global\Source\Controller\GifImage.pas',
  UClassAtivacao in '..\..\..\..\Global\Source\Controller\UClassAtivacao.pas',
  UClassCidade in '..\..\..\..\Global\Source\Controller\UClassCidade.pas',
  UClassEmpresa in '..\..\..\..\Global\Source\Controller\UClassEmpresa.pas',
  UClassFormulario in '..\..\..\..\Global\Source\Controller\UClassFormulario.pas',
  UClassGondola in '..\..\..\..\Global\Source\Controller\UClassGondola.pas',
  UClassGrafico in '..\..\..\..\Global\Source\Controller\UClassGrafico.pas',
  UClassInventario in '..\..\..\..\Global\Source\Controller\UClassInventario.pas',
  UClassLicencas in '..\..\..\..\Global\Source\Controller\UClassLicencas.pas',
  UClassLogin in '..\..\..\..\Global\Source\Controller\UClassLogin.pas',
  UClassNCM in '..\..\..\..\Global\Source\Controller\UClassNCM.pas',
  UClassNCMGrupo in '..\..\..\..\Global\Source\Controller\UClassNCMGrupo.pas',
  UClassNCMTributoMsg in '..\..\..\..\Global\Source\Controller\UClassNCMTributoMsg.pas',
  UClassPais in '..\..\..\..\Global\Source\Controller\UClassPais.pas',
  UClassRegistroUtilizado in '..\..\..\..\Global\Source\Controller\UClassRegistroUtilizado.pas',
  UClassSintegra in '..\..\..\..\Global\Source\Controller\UClassSintegra.pas',
  UClassSpedFiscal in '..\..\..\..\Global\Source\Controller\UClassSpedFiscal.pas',
  UClassSpedPisCofins in '..\..\..\..\Global\Source\Controller\UClassSpedPisCofins.pas',
  UClassUsuario in '..\..\..\..\Global\Source\Controller\UClassUsuario.pas',
  UClassUsuPerfil in '..\..\..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UCadPadrao in '..\..\..\..\Global\Source\View\UCadPadrao.pas' {FrmCadPadrao},
  URelPadrao in '..\..\..\..\Global\Source\View\URelPadrao.pas' {FrmRelPadrao},
  UAvisoCertificado in '..\..\..\..\Global\Source\View\UAvisoCertificado.pas' {FrmAvisoCertificado},
  UCadCidade in '..\..\..\..\Global\Source\View\UCadCidade.pas' {FrmCadCidade},
  UCadEmpresa in '..\..\..\..\Global\Source\View\UCadEmpresa.pas' {FrmCadEmpresa},
  UCadLicencas in '..\..\..\..\Global\Source\View\UCadLicencas.pas' {FrmCadLicencas},
  UCadUsuario in '..\..\..\..\Global\Source\View\UCadUsuario.pas' {FrmCadUsuario},
  UCadUsuPerfil in '..\..\..\..\Global\Source\View\UCadUsuPerfil.pas' {FrmCadUsuPerfil},
  UConfEstacao in '..\..\..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  ULogin in '..\..\..\..\Global\Source\View\ULogin.pas' {FrmLogin},
  UManCidade in '..\..\..\..\Global\Source\View\UManCidade.pas' {FrmManCidade},
  UManConsultaCNPJ in '..\..\..\..\Global\Source\View\UManConsultaCNPJ.pas' {FrmManConsultaCNPJ},
  UManConsultaCPF in '..\..\..\..\Global\Source\View\UManConsultaCPF.pas' {FrmManConsultaCPF},
  UManEmpresa in '..\..\..\..\Global\Source\View\UManEmpresa.pas' {FrmManEmpresa},
  UManGrafico in '..\..\..\..\Global\Source\View\UManGrafico.pas' {frmManGrafico},
  UManInventario in '..\..\..\..\Global\Source\View\UManInventario.pas' {frmManInventario},
  UManInventarioSelItens in '..\..\..\..\Global\Source\View\UManInventarioSelItens.pas' {frmManInventarioSelItens},
  UManLicenca in '..\..\..\..\Global\Source\View\UManLicenca.pas' {FrmManLicenca},
  UManLicencaAlterar in '..\..\..\..\Global\Source\View\UManLicencaAlterar.pas' {FrmManLicencaAlterar},
  UManRegistroUtilizado in '..\..\..\..\Global\Source\View\UManRegistroUtilizado.pas' {FrmManRegistroUtilizado},
  UManSolicitaLicenca in '..\..\..\..\Global\Source\View\UManSolicitaLicenca.pas' {FrmManSolicitaLicenca},
  UManUsuario in '..\..\..\..\Global\Source\View\UManUsuario.pas' {FrmManUsuario},
  UManUsuEscolherForm in '..\..\..\..\Global\Source\View\UManUsuEscolherForm.pas' {FrmManUsuEscolherForm},
  UManUsuPerfil in '..\..\..\..\Global\Source\View\UManUsuPerfil.pas' {FrmManUsuPerfil},
  UManUsuPerfilEscolherForm in '..\..\..\..\Global\Source\View\UManUsuPerfilEscolherForm.pas' {FrmManUsuPerfilEscolherForm},
  UManUsuPermissoes in '..\..\..\..\Global\Source\View\UManUsuPermissoes.pas' {FrmManUsuPermissoes},
  UMovInventario in '..\..\..\..\Global\Source\View\UMovInventario.pas' {frmMovInventario},
  UntPesquisar in '..\..\..\..\Global\Source\View\UntPesquisar.pas' {FrmPesquisar},
  UPesquisarImpressoras in '..\..\..\..\Global\Source\View\UPesquisarImpressoras.pas' {FrmPesquisarImpressoras},
  URelInventarioModeloP7 in '..\..\..\..\Global\Source\View\URelInventarioModeloP7.pas' {frmRelInventarioModeloP7},
  URelMovimentoContaBancaria in '..\..\..\..\Global\Source\View\Rel\URelMovimentoContaBancaria.pas' {frmRelMovimentoContaBancaria},
  URelSintegraResumo in '..\..\..\..\Global\Source\View\Rel\URelSintegraResumo.pas' {frmRelSintegraResumo},
  URelVendasProdutos in '..\..\..\..\Global\Source\View\Rel\URelVendasProdutos.pas' {frmRelVendasProdutosGerente},
  UCadGondola in '..\..\..\..\Global\Source\View\Cad\UCadGondola.pas' {FrmCadGondola},
  UCadNCM in '..\..\..\..\Global\Source\View\Cad\UCadNCM.pas' {FrmCadNCM},
  UCadNCMGrupoTrib in '..\..\..\..\Global\Source\View\Cad\UCadNCMGrupoTrib.pas' {FrmCadNCMGrupoTrib},
  UManCorrigirSped in '..\..\..\..\Global\Source\View\Cad\UManCorrigirSped.pas' {frmManCorrigirSped},
  UManGondola in '..\..\..\..\Global\Source\View\Cad\UManGondola.pas' {FrmManGondola},
  UManGondolaImprimir in '..\..\..\..\Global\Source\View\Cad\UManGondolaImprimir.pas' {FrmManGondolaImprimir},
  UManImportarTabIBPT in '..\..\..\..\Global\Source\View\Cad\UManImportarTabIBPT.pas' {frmManImportarTabIBPT},
  UManNCM in '..\..\..\..\Global\Source\View\Cad\UManNCM.pas' {FrmManNCM},
  UManNCMGrupo in '..\..\..\..\Global\Source\View\Cad\UManNCMGrupo.pas' {FrmManNCMGrupo},
  UManNCMTributoMsg in '..\..\..\..\Global\Source\View\Cad\UManNCMTributoMsg.pas' {FrmManNCMTributoMsg},
  UManNCMTributos in '..\..\..\..\Global\Source\View\Cad\UManNCMTributos.pas' {FrmManNCMTributo},
  UManConfiguraSpedFiscal in '..\..\..\..\Global\Source\View\Mov\UManConfiguraSpedFiscal.pas' {frmManConfiguraSpedFiscal},
  UManSintegra in '..\..\..\..\Global\Source\View\Mov\UManSintegra.pas' {FrmManSintegra},
  UManSpedFiscal in '..\..\..\..\Global\Source\View\Mov\UManSpedFiscal.pas' {FrmManSpedFiscal},
  UManSpedPISCOFINS in '..\..\..\..\Global\Source\View\Mov\UManSpedPISCOFINS.pas' {FrmManSpedPisCofins},
  UDMAcertoEstoque in 'Model\UDMAcertoEstoque.pas' {DMAcertoEstoque: TDataModule},
  UDMAgencia in 'Model\UDMAgencia.pas' {DMAgencia: TDataModule},
  UDMAuditoria in 'Model\UDMAuditoria.pas' {DMAuditoria: TDataModule},
  UDMAuditoriaTablet in 'Model\UDMAuditoriaTablet.pas' {DMAuditoriaTablet: TDataModule},
  UDMBalcao in 'Model\UDMBalcao.pas' {DMBalcao: TDataModule},
  UDMBanco in 'Model\UDMBanco.pas' {DMBanco: TDataModule},
  UDMBorderoBoleto in 'Model\UDMBorderoBoleto.pas' {DMBorderoBoleto: TDataModule},
  UDMBorderoCobranca in 'Model\UDMBorderoCobranca.pas' {DMBorderoCobranca: TDataModule},
  UDMBorderoCompCartao in 'Model\UDMBorderoCompCartao.pas' {DMBorderoCompCartao: TDataModule},
  UDMBorderoFolhaPagto in 'Model\UDMBorderoFolhaPagto.pas' {DMBorderoFolhaPagto: TDataModule},
  UDMBorderoNegociacao in 'Model\UDMBorderoNegociacao.pas' {DMBorderoNegociacao: TDataModule},
  UDMBorderoPagamento in 'Model\UDMBorderoPagamento.pas' {DMBorderoPagamento: TDataModule},
  UDMBorderoRecebimento in 'Model\UDMBorderoRecebimento.pas' {DMBorderoRecebimento: TDataModule},
  UDMBorderoResiduo in 'Model\UDMBorderoResiduo.pas' {DMBorderoResiduo: TDataModule},
  UDMBuscaPreco in 'Model\UDMBuscaPreco.pas' {DMBuscaPreco: TDataModule},
  UDMCaixa in 'Model\UDMCaixa.pas' {DMCaixa: TDataModule},
  UDMCarga in 'Model\UDMCarga.pas' {DMCarga: TDataModule},
  UDMCargaBalanca in 'Model\UDMCargaBalanca.pas' {DMCargaBalanca: TDataModule},
  UDmCatalogo in 'Model\UDmCatalogo.pas' {DMCatalogo: TDataModule},
  UDMCest in 'Model\UDMCest.pas' {DMCEST: TDataModule},
  UDMCfop in 'Model\UDMCfop.pas' {DMCFOP: TDataModule},
  UDMCfopGrupo in 'Model\UDMCfopGrupo.pas' {DMCfopGrupo: TDataModule},
  UDMChequeEmitido in 'Model\UDMChequeEmitido.pas' {DMChequeEmitido: TDataModule},
  UDMChequeRecebido in 'Model\UDMChequeRecebido.pas' {DMChequeRecebido: TDataModule},
  UDMCliente in 'Model\UDMCliente.pas' {DMCliente: TDataModule},
  UDMClienteGrupo in 'Model\UDMClienteGrupo.pas' {DMClienteGrupo: TDataModule},
  UDMColaborador in 'Model\UDMColaborador.pas' {DMColaborador: TDataModule},
  UDMColaboradorOcorrencia in 'Model\UDMColaboradorOcorrencia.pas' {DMColaboradorOcorrencia: TDataModule},
  UDMComissionado in 'Model\UDMComissionado.pas' {DMComissionado: TDataModule},
  UDMConexaoTerminalPDV in 'Model\UDMConexaoTerminalPDV.pas' {DMConexaoTerminalPDV: TDataModule},
  UDMConferePedidoTablet in 'Model\UDMConferePedidoTablet.pas' {DMConferePedidoTablet: TDataModule},
  UDMConhecimentoTransporte in 'Model\UDMConhecimentoTransporte.pas' {DMConhecimentoTransp: TDataModule},
  UDMConhecimentoTranspPessoa in 'Model\UDMConhecimentoTranspPessoa.pas' {DMConhecimentoTranspPessoa: TDataModule},
  UDMContaBancaria in 'Model\UDMContaBancaria.pas' {DMContaBancaria: TDataModule},
  UDMContato in 'Model\UDMContato.pas' {DMContato: TDataModule},
  UDMContrato in 'Model\UDMContrato.pas' {DMContrato: TDataModule},
  UDMCTe in 'Model\UDMCTe.pas' {DMCTe: TDataModule},
  UDMDemonstrativo in 'Model\UDMDemonstrativo.pas' {DMDemonstrativo: TDataModule},
  UDMDevolucao in 'Model\UDMDevolucao.pas' {DMDevolucao: TDataModule},
  UDMDevolucaoMotivo in 'Model\UDMDevolucaoMotivo.pas' {DMDevolucaoMotivo: TDataModule},
  UDMDRE in 'Model\UDMDRE.pas' {DMDRE: TDataModule},
  UDMEmprestimo in 'Model\UDMEmprestimo.pas' {DMEmprestimo: TDataModule},
  UDMEstado in 'Model\UDMEstado.pas' {DMEstado: TDataModule},
  UDMExportacaoTekSystem in 'Model\UDMExportacaoTekSystem.pas' {DMExportacaoTekSystem: TDataModule},
  UDMFCI in 'Model\UDMFCI.pas' {DMFCI: TDataModule},
  UDMFechamentoCaixa in 'Model\UDMFechamentoCaixa.pas' {DMFechamentoCaixa: TDataModule},
  UDMFechamentoCxFin in 'Model\UDMFechamentoCxFin.pas' {DMFechamentoCxFin: TDataModule},
  UDMFeriado in 'Model\UDMFeriado.pas' {DMFeriado: TDataModule},
  UDMFichaProducao in 'Model\UDMFichaProducao.pas' {DMFichaProducao: TDataModule},
  UDMFinanceiroTekSystem in 'Model\UDMFinanceiroTekSystem.pas' {DMFinanceiroTekSystem: TDataModule},
  UDMFolhaPagamento in 'Model\UDMFolhaPagamento.pas' {DMFolhaPagamento: TDataModule},
  UDMFolhaPgto in 'Model\UDMFolhaPgto.pas' {DMFolhaPgto: TDataModule},
  UDMFormaPagto in 'Model\UDMFormaPagto.pas' {DMFormaPagto: TDataModule},
  UDMFornecedor in 'Model\UDMFornecedor.pas' {DMFornecedor: TDataModule},
  UDMGerenciamento in 'Model\UDMGerenciamento.pas' {DMGerenciamento: TDataModule},
  UClassAcertoEstoque in 'Controller\UClassAcertoEstoque.pas',
  UClassAgencia in 'Controller\UClassAgencia.pas',
  UClassAuditoria in 'Controller\UClassAuditoria.pas',
  UClassBanco in 'Controller\UClassBanco.pas',
  UClassBorderoBoleto in 'Controller\UClassBorderoBoleto.pas',
  UClassBorderoCompensarCartao in 'Controller\UClassBorderoCompensarCartao.pas',
  UClassBorderoDeposito in 'Controller\UClassBorderoDeposito.pas',
  UClassBorderoFolhaPagto in 'Controller\UClassBorderoFolhaPagto.pas',
  UClassBorderoNegociacao in 'Controller\UClassBorderoNegociacao.pas',
  UClassBorderoPagamento in 'Controller\UClassBorderoPagamento.pas',
  UClassBorderoRecebimento in 'Controller\UClassBorderoRecebimento.pas',
  UClassBorderoResiduo in 'Controller\UClassBorderoResiduo.pas',
  UClassBuscaPreco in 'Controller\UClassBuscaPreco.pas',
  UClassCaixa in 'Controller\UClassCaixa.pas',
  UClassCarga in 'Controller\UClassCarga.pas',
  UClassCargaBalanca in 'Controller\UClassCargaBalanca.pas',
  UClassCEST in 'Controller\UClassCEST.pas',
  UClassCFOP in 'Controller\UClassCFOP.pas',
  UClassCFOPGrupo in 'Controller\UClassCFOPGrupo.pas',
  UClassChequeEmitido in 'Controller\UClassChequeEmitido.pas',
  UClassChequeRecebido in 'Controller\UClassChequeRecebido.pas',
  UClassCliente in 'Controller\UClassCliente.pas',
  UClassClienteGrupo in 'Controller\UClassClienteGrupo.pas',
  UClassColaborador in 'Controller\UClassColaborador.pas',
  UClassColaboradorOcorrencia in 'Controller\UClassColaboradorOcorrencia.pas',
  UClassComissionado in 'Controller\UClassComissionado.pas',
  UClassComunicaPDV in 'Controller\UClassComunicaPDV.pas',
  UClassConferePedidoTablet in 'Controller\UClassConferePedidoTablet.pas',
  UClassConhecimentoTransp in 'Controller\UClassConhecimentoTransp.pas',
  UClassConhecimentoTranspPessoa in 'Controller\UClassConhecimentoTranspPessoa.pas',
  UClassContaBancaria in 'Controller\UClassContaBancaria.pas',
  UClassContato in 'Controller\UClassContato.pas',
  UClassContrato in 'Controller\UClassContrato.pas',
  UClassCTE in 'Controller\UClassCTE.pas',
  UClassDevolucao in 'Controller\UClassDevolucao.pas',
  UClassDevolucaoMotivo in 'Controller\UClassDevolucaoMotivo.pas',
  UClassDRE in 'Controller\UClassDRE.pas',
  UClassECF in 'Controller\UClassECF.pas',
  UClassEmprestimo in 'Controller\UClassEmprestimo.pas',
  UClassEstado in 'Controller\UClassEstado.pas',
  UClassExportacaoTekSystem in 'Controller\UClassExportacaoTekSystem.pas',
  UClassExportarCadastro in 'Controller\UClassExportarCadastro.pas',
  UClassFCI in 'Controller\UClassFCI.pas',
  UClassFechamentoCaixa in 'Controller\UClassFechamentoCaixa.pas',
  UClassFechamentoCxFin in 'Controller\UClassFechamentoCxFin.pas',
  UClassFeriado in 'Controller\UClassFeriado.pas',
  UClassFichaProducao in 'Controller\UClassFichaProducao.pas',
  UClassFinanceiroTekSystem in 'Controller\UClassFinanceiroTekSystem.pas',
  UClassFolhaPagamento in 'Controller\UClassFolhaPagamento.pas',
  UClassFormaPagto in 'Controller\UClassFormaPagto.pas',
  UClassFornecedor in 'Controller\UClassFornecedor.pas',
  UClassGerenciamento in 'Controller\UClassGerenciamento.pas',
  UDMGrade in 'Model\UDMGrade.pas' {DMGrade: TDataModule},
  UDMInventarioTekSystem in 'Model\UDMInventarioTekSystem.pas' {DMInventarioTekSystem: TDataModule},
  UDMManifestoEletronico in 'Model\UDMManifestoEletronico.pas' {DMManifestoEletronico: TDataModule},
  UDMMovimentoCaixa in 'Model\UDMMovimentoCaixa.pas' {DMMovimentoCaixa: TDataModule},
  UDMMovimentoConta in 'Model\UDMMovimentoConta.pas' {DMMovimentoConta: TDataModule},
  UDMMovProduto in 'Model\UDMMovProduto.pas' {DMMovProduto: TDataModule},
  UDMMovProdutoTipo in 'Model\UDMMovProdutoTipo.pas' {DMMovProdutoTipo: TDataModule},
  UDMNaturezaOperacao in 'Model\UDMNaturezaOperacao.pas' {DMNaturezaOperacao: TDataModule},
  UDMNotaFiscalEmitida in 'Model\UDMNotaFiscalEmitida.pas' {DMNotaFiscalEmitida: TDataModule},
  UDMNotaFiscalInutilizada in 'Model\UDMNotaFiscalInutilizada.pas' {DMNotaFiscalinutilizada: TDataModule},
  UDMNotaFiscalRecebida in 'Model\UDMNotaFiscalRecebida.pas' {DMNotaFiscalRecebida: TDataModule},
  UDMOcorrencia in 'Model\UDMOcorrencia.pas' {DMOcorrencia: TDataModule},
  UDMOrdemProducao in 'Model\UDMOrdemProducao.pas' {DMOrdemProducao: TDataModule},
  UDMPagamento in 'Model\UDMPagamento.pas' {DMPagamento: TDataModule},
  UDMPecaCliente in 'Model\UDMPecaCliente.pas' {DMPecaCliente: TDataModule},
  UDMPedidoVenda in 'Model\UDMPedidoVenda.pas' {DMPedidoVenda: TDataModule},
  UDMPerca in 'Model\UDMPerca.pas' {DMPerca: TDataModule},
  UDMPerda in 'Model\UDMPerda.pas' {DMPerda: TDataModule},
  UDMPlanoContas in 'Model\UDMPlanoContas.pas' {DmPlanoContas: TDataModule},
  UDMProdCor in 'Model\UDMProdCor.pas' {DMProdCor: TDataModule},
  UDMProdGrupo in 'Model\UDMProdGrupo.pas' {DMProdGrupo: TDataModule},
  UDMProdLigacao in 'Model\UDMProdLigacao.pas' {DMProdLigacao: TDataModule},
  UDMProdMarca in 'Model\UDMProdMarca.pas' {DMProdMarca: TDataModule},
  UDMProdPrecoLigacao in 'Model\UDMProdPrecoLigacao.pas' {DMProdPrecoLicitacao: TDataModule},
  UDMProdSubGrupo in 'Model\UDMProdSubGrupo.pas' {DMProdSubGrupo: TDataModule},
  UDMProduto in 'Model\UDMProduto.pas' {DMProduto: TDataModule},
  UDMRecebimento in 'Model\UDMRecebimento.pas' {DMRecebimento: TDataModule},
  UDMRecepcaoPedido in 'Model\UDMRecepcaoPedido.pas' {DMRecepcaoPedido: TDataModule},
  UDMRecepcaoPedidoCompra in 'Model\UDMRecepcaoPedidoCompra.pas' {DMRecepcaoPedidoCompra: TDataModule},
  UDMReducaoZ in 'Model\UDMReducaoZ.pas' {DMReducaoZ: TDataModule},
  UDMRegiao in 'Model\UDMRegiao.pas' {DMRegiao: TDataModule},
  UDMSenhaLiberacao in 'Model\UDMSenhaLiberacao.pas' {DMSenhaLiberacao: TDataModule},
  UDMSuporteTecnico in 'Model\UDMSuporteTecnico.pas' {DMSuporteTecnico: TDataModule},
  UDMTabelaPreco in 'Model\UDMTabelaPreco.pas' {DMTabelaPreco: TDataModule},
  UDMTecnico in 'Model\UDMTecnico.pas' {DMTecnico: TDataModule},
  UDMTerminalPDV in 'Model\UDMTerminalPDV.pas' {DMTerminalPDV: TDataModule},
  UDMTipoServico in 'Model\UDMTipoServico.pas' {DMTipoServico: TDataModule},
  UDMTransfEstoque in 'Model\UDMTransfEstoque.pas' {DMTransfEstoque: TDataModule},
  UDMTransportador in 'Model\UDMTransportador.pas' {DMTransportador: TDataModule},
  UDMUnidadeMedida in 'Model\UDMUnidadeMedida.pas' {DMUnidadeMedida: TDataModule},
  UDMVales in 'Model\UDMVales.pas' {DMVales: TDataModule},
  UDMVeiculo in 'Model\UDMVeiculo.pas' {DMVeiculo: TDataModule},
  UDMVendedor in 'Model\UDMVendedor.pas' {DMVendedor: TDataModule},
  UClassGrade in 'Controller\UClassGrade.pas',
  UClassInventarioTekSystem in 'Controller\UClassInventarioTekSystem.pas',
  UCadAgencia in 'View\Cad\UCadAgencia.pas' {FrmCadAgencia},
  UCadBanco in 'View\Cad\UCadBanco.pas' {FrmCadBanco},
  UCadCaixa in 'View\Cad\UCadCaixa.pas' {frmCadCaixa},
  UCadCEST in 'View\Cad\UCadCEST.pas' {FrmCadCEST},
  UCadCFOP in 'View\Cad\UCadCFOP.pas' {FrmCadCFOP},
  UCadCliente in 'View\Cad\UCadCliente.pas' {FrmCadCliente},
  UCadClienteGrupo in 'View\Cad\UCadClienteGrupo.pas' {frmCadClienteGrupo},
  UCadColaborador in 'View\Cad\UCadColaborador.pas' {FrmCadColaborador},
  UCadComissionado in 'View\Cad\UCadComissionado.pas' {FrmCadComissionado},
  UCadConsultaConferenciaPedidoTablet in 'View\Cad\UCadConsultaConferenciaPedidoTablet.pas' {frmConsultaConferenciaPedidoTablet},
  UCadContaBancaria in 'View\Cad\UCadContaBancaria.pas' {FrmCadContaBancaria},
  UCadContato in 'View\Cad\UCadContato.pas' {FrmCadContato},
  UCadDevolucaoMotivo in 'View\Cad\UCadDevolucaoMotivo.pas' {frmCadDevolucaoMotivo},
  UCadEstado in 'View\Cad\UCadEstado.pas' {frmCadEstado},
  UCadFeriado in 'View\Cad\UCadFeriado.pas' {frmCadFeriado},
  UCadFormaPagto in 'View\Cad\UCadFormaPagto.pas' {FrmCadFormaPagto},
  UCadFornecedor in 'View\Cad\UCadFornecedor.pas' {FrmCadFornecedor},
  UCadGrade in 'View\Cad\UCadGrade.pas' {FrmCadGrade},
  UCadNaturezaOperacao in 'View\Cad\UCadNaturezaOperacao.pas' {FrmCadNaturezaOperacao},
  UCadOcorrencia in 'View\Cad\UCadOcorrencia.pas' {frmCadOcorrencia},
  UCadPecasCliente in 'View\Cad\UCadPecasCliente.pas' {FrmCadPecasCliente},
  UCadPerda in 'View\Cad\UCadPerda.pas' {FrmCadPerdas},
  UCadPlanoContas in 'View\Cad\UCadPlanoContas.pas' {FrmCadPlanoContas},
  UCadProdCor in 'View\Cad\UCadProdCor.pas' {FrmCadProdCor},
  UCadProdGrupo in 'View\Cad\UCadProdGrupo.pas' {FrmCadProdGrupo},
  UCadProdLigacao in 'View\Cad\UCadProdLigacao.pas' {FrmCadProdLigacao},
  UCadProdMarca in 'View\Cad\UCadProdMarca.pas' {FrmCadProdMarca},
  UCadProdSubGrupo in 'View\Cad\UCadProdSubGrupo.pas' {FrmCadProdSubGrupo},
  UCadProduto in 'View\Cad\UCadProduto.pas' {FrmCadProduto},
  UCadRegiao in 'View\Cad\UCadRegiao.pas' {frmCadRegiao},
  UCadSenhaLiberacao in 'View\Cad\UCadSenhaLiberacao.pas' {frmCadSenhaLiberacao},
  UCadTabelaPreco in 'View\Cad\UCadTabelaPreco.pas' {frmCadTabelaPreco},
  UCadTecnico in 'View\Cad\UCadTecnico.pas' {FrmCadTecnico},
  UCadTerminalPDV in 'View\Cad\UCadTerminalPDV.pas' {FrmCadTerminalPDV},
  UCadTipoServico in 'View\Cad\UCadTipoServico.pas' {FrmCadTipoServico},
  UCadTransportador in 'View\Cad\UCadTransportador.pas' {frmCadTransportador},
  UCadUnidadeMedida in 'View\Cad\UCadUnidadeMedida.pas' {FrmCadUnidadeMedida},
  UCadVeiculo in 'View\Cad\UCadVeiculo.pas' {frmCadVeiculo},
  UCadVendedor in 'View\Cad\UCadVendedor.pas' {FrmCadVendedor},
  UFtrProduto in 'View\Cad\UFtrProduto.pas' {FrmFtrProduto},
  UManAgencia in 'View\Cad\UManAgencia.pas' {FrmManAgencia},
  UManAlteraVendedorCliente in 'View\Cad\UManAlteraVendedorCliente.pas' {frmManAlteraVendedorCliente},
  UManBaixaChequeCMC7 in 'View\Cad\UManBaixaChequeCMC7.pas' {frmManBaixaChequeCMC7},
  UManBanco in 'View\Cad\UManBanco.pas' {FrmManBanco},
  UManCaixa in 'View\Cad\UManCaixa.pas' {frmManCaixa},
  UManCargaConfig in 'View\Cad\UManCargaConfig.pas' {frmManCargaConfig},
  UManCEST in 'View\Cad\UManCEST.pas' {FrmManCest},
  UManCFOP in 'View\Cad\UManCFOP.pas' {FrmManCFOP},
  UManCfopGrupo in 'View\Cad\UManCfopGrupo.pas' {FrmManCfopGrupo},
  UManCliente in 'View\Cad\UManCliente.pas' {FrmManCliente},
  UManClienteAlterar in 'View\Cad\UManClienteAlterar.pas' {frmManClienteAlterar},
  UManClienteAlterarVarios in 'View\Cad\UManClienteAlterarVarios.pas' {frmManClienteAlterarVarios},
  UManClienteConfig in 'View\Cad\UManClienteConfig.pas' {frmManClienteConfig},
  UManClienteExportar in 'View\Cad\UManClienteExportar.pas' {FrmManClienteExportar},
  UManClienteGrupo in 'View\Cad\UManClienteGrupo.pas' {frmManClienteGrupo},
  UManColaborador in 'View\Cad\UManColaborador.pas' {frmManColaborador},
  UManComissionado in 'View\Cad\UManComissionado.pas' {FrmManComissionado},
  UManConsultaChequeCMC7 in 'View\Cad\UManConsultaChequeCMC7.pas' {frmManConsultaChequeCMC7},
  UManContaBancaria in 'View\Cad\UManContaBancaria.pas' {FrmManContaBancaria},
  UManContaBancaria2 in 'View\Cad\UManContaBancaria2.pas' {FrmManContaBancaria2},
  UManContato in 'View\Cad\UManContato.pas' {FrmManContato},
  UManDevolucaoMotivo in 'View\Cad\UManDevolucaoMotivo.pas' {FrmManDevolucaoMotivo},
  UManEstado in 'View\Cad\UManEstado.pas' {frmManEstado},
  UManFastReport in 'View\Cad\UManFastReport.pas' {frmManFastReport},
  UManFechamentoCaixaConfig in 'View\Cad\UManFechamentoCaixaConfig.pas' {frmManFechamentoCaixaConfig},
  UManFeriado in 'View\Cad\UManFeriado.pas' {frmManFeriado},
  UManFormaPagto in 'View\Cad\UManFormaPagto.pas' {FrmManFormaPagto},
  UManFornecedor in 'View\Cad\UManFornecedor.pas' {FrmManFornecedor},
  UManGrade in 'View\Cad\UManGrade.pas' {FrmManGrade},
  UManLiberacaoSenha in 'View\Cad\UManLiberacaoSenha.pas' {FrmManLiberacaoSenha},
  UManLiberaLicenca in 'View\Cad\UManLiberaLicenca.pas' {FrmManLiberaLicenca},
  UManMovimentoContaBancaria in 'View\Cad\UManMovimentoContaBancaria.pas' {FrmManMovimentoContaBancaria},
  UManMovProdutoTipo in 'View\Cad\UManMovProdutoTipo.pas' {FrmManMovProdutoTipo},
  UManNaturezaOperacao in 'View\Cad\UManNaturezaOperacao.pas' {FrmManNaturezaOperacao},
  UManOcorrencia in 'View\Cad\UManOcorrencia.pas' {frmManOcorrencia},
  UManPecaCliente in 'View\Cad\UManPecaCliente.pas' {FrmManPecaCliente},
  UManPlanoContas in 'View\Cad\UManPlanoContas.pas' {FrmManPlanoContas},
  UManProdCor in 'View\Cad\UManProdCor.pas' {FrmManProdCor},
  UManProdGrupo in 'View\Cad\UManProdGrupo.pas' {FrmManProdGrupo},
  UManProdLigacao in 'View\Cad\UManProdLigacao.pas' {FrmManProdLigacao},
  UManProdMarca in 'View\Cad\UManProdMarca.pas' {FrmManProdMarca},
  UManProdPrecoLicitacao in 'View\Cad\UManProdPrecoLicitacao.pas' {FrmManProdPrecoLicitacao},
  UManProdSubGrupo in 'View\Cad\UManProdSubGrupo.pas' {FrmManProdSubGrupo},
  UManProdTabelaServ in 'View\Cad\UManProdTabelaServ.pas' {FrmManProdTabelaServ},
  UManProduto in 'View\Cad\UManProduto.pas' {FrmManProduto},
  UManProdutoAlterar in 'View\Cad\UManProdutoAlterar.pas' {FrmManProdutoAlterar},
  UManProdutoAlterarVarios in 'View\Cad\UManProdutoAlterarVarios.pas' {FrmManPodutoAlterarVarios},
  UManProdutoComposicao in 'View\Cad\UManProdutoComposicao.pas' {FrmManProdutoComposicao},
  UManProdutoGrade in 'View\Cad\UManProdutoGrade.pas' {FrmManProdutoGrade},
  UManProdutoPromocao in 'View\Cad\UManProdutoPromocao.pas' {FrmManProdutoPromocao},
  UManProdutoUnidade in 'View\Cad\UManProdutoUnidade.pas' {FrmManProdutoUnidade},
  UManRegiao in 'View\Cad\UManRegiao.pas' {frmManRegiao},
  UManSenhaLiberacao in 'View\Cad\UManSenhaLiberacao.pas' {FrmManSenhaLiberacao},
  UManTecnico in 'View\Cad\UManTecnico.pas' {FrmManTecnico},
  UManTerminalPDV in 'View\Cad\UManTerminalPDV.pas' {FrmManTerminalPDV},
  UManTipoServico in 'View\Cad\UManTipoServico.pas' {FrmManTipoServico},
  UManTransportador in 'View\Cad\UManTransportador.pas' {frmManTransportador},
  UManUnidadeMedida in 'View\Cad\UManUnidadeMedida.pas' {FrmManUnidadeMedida},
  UManVeiculo in 'View\Cad\UManVeiculo.pas' {frmManVeiculo},
  UManVeiculoManutencao in 'View\Cad\UManVeiculoManutencao.pas' {FrmManVeiculoManutencao},
  UManVendedor in 'View\Cad\UManVendedor.pas' {FrmManVendedor},
  UManVendedorTabelaServ in 'View\Cad\UManVendedorTabelaServ.pas' {frmManVendedorTabelaServ},
  UConsultaGrade in 'View\Mov\UConsultaGrade.pas' {FrmConsultaGrade},
  UFrmManBorderoCobranca in 'View\Mov\UFrmManBorderoCobranca.pas' {frmManBorderoCobranca},
  UFrmManBorderoCobrancaItem in 'View\Mov\UFrmManBorderoCobrancaItem.pas' {frmManBorderoCobrancaItem},
  UFrmManBorderoNegociacao in 'View\Mov\UFrmManBorderoNegociacao.pas' {frmManBorderoNegociacao},
  UFrmManBorderoNegSelecionarRec in 'View\Mov\UFrmManBorderoNegSelecionarRec.pas' {frmManBorderoNegSelecionarRec},
  UFrmManTekSystemConfiguracao in 'View\Mov\UFrmManTekSystemConfiguracao.pas' {frmManTekSystemConfiguracao},
  UFrmMovBorderoCobranca in 'View\Mov\UFrmMovBorderoCobranca.pas' {frmMovBorderoCobranca},
  UFtrAcertoEstoque in 'View\Mov\UFtrAcertoEstoque.pas' {FrmFtrAcertoEstoque},
  UFtrAuditoria in 'View\Mov\UFtrAuditoria.pas' {FrmFtrAuditoria},
  UFtrBoleto in 'View\Mov\UFtrBoleto.pas' {FrmFtrBoleto},
  UFtrBorderoBoleto in 'View\Mov\UFtrBorderoBoleto.pas' {FrmFtrBorderoBoleto},
  UFtrBorderoCobranca in 'View\Mov\UFtrBorderoCobranca.pas' {frmftrBorderoCobranca},
  UFtrBorderoCompensarCartao in 'View\Mov\UFtrBorderoCompensarCartao.pas' {FrmFtrBorderoCompCartao},
  UFtrBorderoDeposito in 'View\Mov\UFtrBorderoDeposito.pas' {FrmFtrBorderoDeposito},
  UFtrBorderoFolhaPagto in 'View\Mov\UFtrBorderoFolhaPagto.pas' {FrmFtrBorderoFolhaPagto},
  UFtrBorderoNegociacao in 'View\Mov\UFtrBorderoNegociacao.pas' {frmFtrBorderoNegociacao},
  UFtrBorderoPagamento in 'View\Mov\UFtrBorderoPagamento.pas' {FrmFtrBorderoPagamento},
  UFtrBorderoRecebimento in 'View\Mov\UFtrBorderoRecebimento.pas' {FrmFtrBorderoRecebimento},
  UFtrBorderoResiduo in 'View\Mov\UFtrBorderoResiduo.pas' {FrmFtrBorderoResiduo},
  UFtrCarga in 'View\Mov\UFtrCarga.pas' {frmFtrCarga},
  UFtrChequeEmitido in 'View\Mov\UFtrChequeEmitido.pas' {FrmFtrChequeEmitido},
  UFtrChequeRecebido in 'View\Mov\UFtrChequeRecebido.pas' {FrmFtrChequeRecebido},
  UFtrCliente in 'View\Mov\UFtrCliente.pas' {frmFtrCliente},
  UFtrColaboradorOcorrencia in 'View\Mov\UFtrColaboradorOcorrencia.pas' {frmFtrColaboradorOcorrencia},
  UFtrConhecimentoTransp in 'View\Mov\UFtrConhecimentoTransp.pas' {FrmFtrConhecimentoTransp},
  UFtrDevolucao in 'View\Mov\UFtrDevolucao.pas' {frmFtrDevolucao},
  UFtrFechamentoCaixa in 'View\Mov\UFtrFechamentoCaixa.pas' {FrmFtrFechamentoCaixa},
  UFtrFechamentoCxFin in 'View\Mov\UFtrFechamentoCxFin.pas' {FrmFtrFechamentoCxFin},
  UFtrFichaProducao in 'View\Mov\UFtrFichaProducao.pas' {FrmFtrFichaProducao},
  UFtrFolhaPagto in 'View\Mov\UFtrFolhaPagto.pas' {FrmFtrFolhaPagto},
  UFtrFornecedor in 'View\Mov\UFtrFornecedor.pas' {frmFtrFornecedor},
  UFtrManifesto in 'View\Mov\UFtrManifesto.pas' {frmFtrManifesto},
  UFtrMovimentoCaixa in 'View\Mov\UFtrMovimentoCaixa.pas' {FrmFtrMovimentoCaixa},
  UFtrMovimentoConta in 'View\Mov\UFtrMovimentoConta.pas' {FrmFtrMovimentoConta},
  UFtrMovimentoProduto in 'View\Mov\UFtrMovimentoProduto.pas' {FrmFtrMovimentoProduto},
  UFtrNotaFiscalEmitida in 'View\Mov\UFtrNotaFiscalEmitida.pas' {FrmFtrNotaFiscalEmitida},
  UFtrNotaFiscalRecebida in 'View\Mov\UFtrNotaFiscalRecebida.pas' {FrmFtrNotaFiscalRecebida},
  UFtrOrdemProducao in 'View\Mov\UFtrOrdemProducao.pas' {FrmFtrOrdemProducao},
  UFtrPagamento in 'View\Mov\UFtrPagamento.pas' {FrmFtrPagamento},
  UFtrPedidoCompra in 'View\Mov\UFtrPedidoCompra.pas' {FrmFtrPedidoCompra},
  UFtrPedidoVenda in 'View\Mov\UFtrPedidoVenda.pas' {FrmFtrPedidoVenda},
  UFtrPerda in 'View\Mov\UFtrPerda.pas' {FrmFtrPerda},
  UFtrRecebimento in 'View\Mov\UFtrRecebimento.pas' {FrmFtrRecebimento},
  UFtrRecepcaoPedido in 'View\Mov\UFtrRecepcaoPedido.pas' {FrmFtrRecepcaoPedido},
  UFtrRecepcaoPedidoCompra in 'View\Mov\UFtrRecepcaoPedidoCompra.pas' {FrmFtrRecepcaoPedidoCompra},
  UFtrReducaoZ in 'View\Mov\UFtrReducaoZ.pas' {frmFtrReducaoZ},
  UFtrSuporteTecnico in 'View\Mov\UFtrSuporteTecnico.pas' {FrmFtrSuporteTecnico},
  UFtrTransfEstoque in 'View\Mov\UFtrTransfEstoque.pas' {FrmFtrTransfEstoque},
  UFtrVale in 'View\Mov\UFtrVale.pas' {frmFtrVale},
  UFtrVendedor in 'View\Mov\UFtrVendedor.pas' {frmFtrVendedor},
  ULoadingNFe in 'View\Mov\ULoadingNFe.pas' {FrmLoadingNFe},
  UManAcertarEstoque in 'View\Mov\UManAcertarEstoque.pas' {FrmManAcertarEstoque},
  UManAcertoEstoque in 'View\Mov\UManAcertoEstoque.pas' {FrmManAcertoEstoque},
  UManAuditoria in 'View\Mov\UManAuditoria.pas' {FrmManAuditoria},
  UManBoletoRemessa in 'View\Mov\UManBoletoRemessa.pas' {FrmManBoletoRemessa},
  UManBoletoRetorno in 'View\Mov\UManBoletoRetorno.pas' {FrmManBoletoRetorno},
  UManBoletoVoltarDesconto in 'View\Mov\UManBoletoVoltarDesconto.pas' {FrmManBoletoVoltarDesconto},
  UManBorderoBoleto in 'View\Mov\UManBorderoBoleto.pas' {FrmManBorderoBoleto},
  UManBorderoBoletoSelecionar in 'View\Mov\UManBorderoBoletoSelecionar.pas' {FrmManBorderoBoletoSelecionar},
  UManBorderoCompensarCartao in 'View\Mov\UManBorderoCompensarCartao.pas' {FrmManBorderoCompCartao},
  UManBorderoCompensarCartaoSelecionarRec in 'View\Mov\UManBorderoCompensarCartaoSelecionarRec.pas' {FrmManBorderoCCSelRec},
  UManBorderoDeposito in 'View\Mov\UManBorderoDeposito.pas' {FrmManBorderoDeposito},
  UManBorderoFolhaPagSelColaborador in 'View\Mov\UManBorderoFolhaPagSelColaborador.pas' {FrmManBorderoFolhaPagSelColaborador},
  UManBorderoFolhaPagto in 'View\Mov\UManBorderoFolhaPagto.pas' {FrmManBorderoFolhaPagto},
  UManBorderoPagamento in 'View\Mov\UManBorderoPagamento.pas' {FrmManBorderoPagamento},
  UManBorderoPagSelecionarPag in 'View\Mov\UManBorderoPagSelecionarPag.pas' {FrmManBorderoPagSelecionarPag},
  UManBorderoRecebimento in 'View\Mov\UManBorderoRecebimento.pas' {FrmManBorderoRecebimento},
  UManBorderoRecebimentoConf in 'View\Mov\UManBorderoRecebimentoConf.pas' {frmManBorderoRecebimentoConf},
  UManBorderoRecSelecionarRec in 'View\Mov\UManBorderoRecSelecionarRec.pas' {FrmManBorderoRecSelecionarRec},
  UManBorderoResiduo in 'View\Mov\UManBorderoResiduo.pas' {FrmManBorderoResiduo},
  UManBorderoResiduoSelecionarPag in 'View\Mov\UManBorderoResiduoSelecionarPag.pas' {frmManBorderoResiduoSelecionarPag},
  UManBorderoResiduoSelecionarRec in 'View\Mov\UManBorderoResiduoSelecionarRec.pas' {FrmManBorderoResiduoSelecionarRec},
  UManBuscaPreco in 'View\Mov\UManBuscaPreco.pas' {frmManBuscaPreco},
  UManCarga in 'View\Mov\UManCarga.pas' {frmManCarga},
  UManCargaBalanca in 'View\Mov\UManCargaBalanca.pas' {FrmManCargaBalanca},
  UManCargaFaturar in 'View\Mov\UManCargaFaturar.pas' {FrmManCargaFaturar},
  UManCargaImprimir in 'View\Mov\UManCargaImprimir.pas' {FrmManCargaImprimir},
  UManCargaItem in 'View\Mov\UManCargaItem.pas' {FrmManCargaItem},
  UManCargaMontagem in 'View\Mov\UManCargaMontagem.pas' {FrmManCargaMotagem},
  UManCargaProduto in 'View\Mov\UManCargaProduto.pas' {FrmManCargaProduto},
  UManChequeEmitido in 'View\Mov\UManChequeEmitido.pas' {FrmManChequeEmitido},
  UManChequeRecebido in 'View\Mov\UManChequeRecebido.pas' {FrmManChequeRecebido},
  UManChequeRecebidoSelecionar in 'View\Mov\UManChequeRecebidoSelecionar.pas' {FrmManChequeRecebidoSelecionar},
  UManColaboradorOcorrencia in 'View\Mov\UManColaboradorOcorrencia.pas' {frmManColaboradorOcorrencia},
  UManComunicaPDV in 'View\Mov\UManComunicaPDV.pas' {frmManComunicaPDV},
  UManConhecimentoTransp in 'View\Mov\UManConhecimentoTransp.pas' {FrmManConhecimentoTransp},
  UManConhecimentoTranspDoc in 'View\Mov\UManConhecimentoTranspDoc.pas' {FrmManConhecimentoTranspDoc},
  UManConhecimentoTranspImpNFe in 'View\Mov\UManConhecimentoTranspImpNFe.pas' {FrmManConhecimentoTranspImpNF},
  UManConhecimentoTranspInutilizado in 'View\Mov\UManConhecimentoTranspInutilizado.pas' {FrmManConhecimentoTranspInutilizado},
  UManConhecimentoTranspPessoa in 'View\Mov\UManConhecimentoTranspPessoa.pas' {FrmManConhecimentoTranspPessoas},
  UManConhecTranspEmail in 'View\Mov\UManConhecTranspEmail.pas' {FrmManConhecTranspEmail},
  UManContaExtrato in 'View\Mov\UManContaExtrato.pas' {FrmManContaExtrato},
  UManDevoluacaoItem in 'View\Mov\UManDevoluacaoItem.pas' {frmManDevolucaoItem},
  UManDevolucao in 'View\Mov\UManDevolucao.pas' {frmManDevolucao},
  UManDRE in 'View\Mov\UManDRE.pas' {FrmManDRE},
  UManEmprestimo in 'View\Mov\UManEmprestimo.pas' {FrmManEmprestimo},
  UManExportacaoTekSystem in 'View\Mov\UManExportacaoTekSystem.pas' {frmManExportacaoTekSystem},
  UManFCI in 'View\Mov\UManFCI.pas' {FrmManFCI},
  UManFCIProduto in 'View\Mov\UManFCIProduto.pas' {FrmManFCIProduto},
  UManFechamentoCaixa in 'View\Mov\UManFechamentoCaixa.pas' {FrmManFechamentoCaixa},
  UManFechamentoCxFin in 'View\Mov\UManFechamentoCxFin.pas' {FrmManFechamentoCxFin},
  UManFichaProducao in 'View\Mov\UManFichaProducao.pas' {FrmManFichaProducao},
  UManFichaProducaoItem in 'View\Mov\UManFichaProducaoItem.pas' {FrmManFichaProducaoItem},
  UManFinanceiroTekSystem in 'View\Mov\UManFinanceiroTekSystem.pas' {frmManFinanceiroTekSystem},
  UManFolhaPagto in 'View\Mov\UManFolhaPagto.pas' {FrmManFolhaPagto},
  UManFolhaPagtoConf in 'View\Mov\UManFolhaPagtoConf.pas' {FrmManFolhaPagtoConf},
  UManGerenciamento in 'View\Mov\UManGerenciamento.pas' {FrmManGerenciamento},
  UManImpressaoEtiquetaPedidoVenda in 'View\Mov\UManImpressaoEtiquetaPedidoVenda.pas' {frmManImpressaoEtiquetaPedidoVenda},
  UManInventarioTekSystem in 'View\Mov\UManInventarioTekSystem.pas' {frmManInventarioTekSystem},
  UManManifestoEletronico in 'View\Mov\UManManifestoEletronico.pas' {frmManManifestoEletronico},
  UManManifestoEletronicoDescarga in 'View\Mov\UManManifestoEletronicoDescarga.pas' {FrmManManifestoEletronicoDescarga},
  UManManifestoEletronicoImpDoc in 'View\Mov\UManManifestoEletronicoImpDoc.pas' {FrmManManifestoEletronicoImpDoc},
  UManMovimentoCaixa in 'View\Mov\UManMovimentoCaixa.pas' {FrmManMovimentoCaixa},
  UManMovimentoConta in 'View\Mov\UManMovimentoConta.pas' {FrmManMovimentoConta},
  UManMovimentoProduto in 'View\Mov\UManMovimentoProduto.pas' {FrmManMovimentoProduto},
  UManMovimentoProdutoItem in 'View\Mov\UManMovimentoProdutoItem.pas' {FrmManMovimentoProdutoItem},
  UManNotaFiscalConfig in 'View\Mov\UManNotaFiscalConfig.pas' {FrmManNotaFiscalConfig},
  UManNotaFiscalEmitida in 'View\Mov\UManNotaFiscalEmitida.pas' {FrmManNotaFiscalEmitida},
  UManNotaFiscalEmitidaEmail in 'View\Mov\UManNotaFiscalEmitidaEmail.pas' {FrmManNotaFiscalEmitidaEmail},
  UManNotaFiscalEmitidaItem in 'View\Mov\UManNotaFiscalEmitidaItem.pas' {FrmManNotaFiscalEmitidaItem},
  UManNotaFiscalInutilizada in 'View\Mov\UManNotaFiscalInutilizada.pas' {FrmManNotaFiscalInutilizada},
  UManNotaFiscalRecebida in 'View\Mov\UManNotaFiscalRecebida.pas' {FrmManNotaFiscalRecebida},
  UManNotaFiscalRecebidaCusto in 'View\Mov\UManNotaFiscalRecebidaCusto.pas' {FrmManNotaFiscalRecebidaCusto},
  UManNotaFiscalRecebidaImpCTe in 'View\Mov\UManNotaFiscalRecebidaImpCTe.pas' {FrmManNotaFiscalRecebidaImpCTe},
  UManNotaFiscalRecebidaImportarXML in 'View\Mov\UManNotaFiscalRecebidaImportarXML.pas' {FrmManNotaFiscalRecebidaImportarXML},
  UManNotaFiscalRecebidaItem in 'View\Mov\UManNotaFiscalRecebidaItem.pas' {FrmManNotaFiscalRecebidaItem},
  UManNotaFiscalRecebidaListarXMLs in 'View\Mov\UManNotaFiscalRecebidaListarXMLs.pas' {FrmManNotaRecebidaListaXMLs},
  UManOrdemProducao in 'View\Mov\UManOrdemProducao.pas' {FrmManOrdemProducao},
  UManOrdemProducaoItem in 'View\Mov\UManOrdemProducaoItem.pas' {FrmManOrdemProducaoItem},
  UManPagamento in 'View\Mov\UManPagamento.pas' {FrmManPagamento},
  UManPedidoCompra in 'View\Mov\UManPedidoCompra.pas' {FrmManPedidoCompra},
  UManPedidoCompraConf in 'View\Mov\UManPedidoCompraConf.pas' {FrmManPedidoCompraConf},
  UManPedidoCompraCusto in 'View\Mov\UManPedidoCompraCusto.pas' {frmManPedidoCompraCusto},
  UManPedidoCompraEnviar in 'View\Mov\UManPedidoCompraEnviar.pas' {FrmManPedidoCompraEnviar},
  UManPedidoCompraImportarProdutos in 'View\Mov\UManPedidoCompraImportarProdutos.pas' {FrmManPedidoCompraImportarProdutos},
  UManPedidoCompraItem in 'View\Mov\UManPedidoCompraItem.pas' {FrmManPedidoCompraItem},
  UManPedidoItemEntregue in 'View\Mov\UManPedidoItemEntregue.pas' {frmManPedidoItemEntregue},
  UManPedidoVenda in 'View\Mov\UManPedidoVenda.pas' {FrmManPedidoVenda},
  UManPedidoVendaConfig in 'View\Mov\UManPedidoVendaConfig.pas' {FrmManPedidoVendaConfig},
  UManPedidoVendaDesAcre in 'View\Mov\UManPedidoVendaDesAcre.pas' {frmManPedidoVendaDesAcre},
  UManPedidoVendaFat in 'View\Mov\UManPedidoVendaFat.pas' {FrmManPedidoVendaFat},
  UManPedidoVendaImportarCompra in 'View\Mov\UManPedidoVendaImportarCompra.pas' {FrmManPedidoVendaImportarCompra},
  UManPedidoVendaImprimir in 'View\Mov\UManPedidoVendaImprimir.pas' {FrmManPedidoVendaImprimir},
  UManPedidoVendaItem in 'View\Mov\UManPedidoVendaItem.pas' {FrmManPedidoVendaItem},
  UManPedidoVendaItemGrade in 'View\Mov\UManPedidoVendaItemGrade.pas' {FrmManPedidoVendaItemGrade},
  UManPedidoVendaSelItens in 'View\Mov\UManPedidoVendaSelItens.pas' {frmManPedidoVendaSelItens},
  UManPerda in 'View\Mov\UManPerda.pas' {FrmManPerda},
  UManRecebimento in 'View\Mov\UManRecebimento.pas' {FrmManRecebimento},
  UManRecepcaoPedido in 'View\Mov\UManRecepcaoPedido.pas' {FrmManRecepcaoPedido},
  UManRecepcaoPedidoCompra in 'View\Mov\UManRecepcaoPedidoCompra.pas' {FrmManRecepcaoPedidoCompra},
  UManRecepcaoPedidoCompraGrade in 'View\Mov\UManRecepcaoPedidoCompraGrade.pas' {FrmManRecepcaoPedidoCompraGrade},
  UManRecepcaoPedidoCompraLocalizarItem in 'View\Mov\UManRecepcaoPedidoCompraLocalizarItem.pas' {FrmManRecepcaoPedidoCompraLocalizarItem},
  UManRecepcaoPedidoExportar in 'View\Mov\UManRecepcaoPedidoExportar.pas' {FrmManRecepcaoPedidoExportar},
  UManRecepcaoPedidoItem in 'View\Mov\UManRecepcaoPedidoItem.pas' {FrmManRecepcaoPedidoItem},
  UManReducaoZ in 'View\Mov\UManReducaoZ.pas' {frmManReducaoZ},
  UManReducaoZItem in 'View\Mov\UManReducaoZItem.pas' {frmManReducaoZItem},
  UManSaldoPlanoContas in 'View\Mov\UManSaldoPlanoContas.pas' {FrmManSaldoPlanoContas},
  UManSuporteTecnico in 'View\Mov\UManSuporteTecnico.pas' {FrmManSuporteTecnico},
  UManTabelaPreco in 'View\Mov\UManTabelaPreco.pas' {frmManTabelaPreco},
  UManTabelaPrecoItem in 'View\Mov\UManTabelaPrecoItem.pas' {FrmManTabelaPrecoItem},
  UManTransfEstoque in 'View\Mov\UManTransfEstoque.pas' {FrmManTransfEstoque},
  UManTransfEstoqueImportarProdutos in 'View\Mov\UManTransfEstoqueImportarProdutos.pas' {FrmManTransfEstoqueImportarProdutos},
  UManTransfEstoqueItem in 'View\Mov\UManTransfEstoqueItem.pas' {FrmManTransfEstoqueItem},
  UManVales in 'View\Mov\UManVales.pas' {frmManVales},
  UMovAcertoEstoque in 'View\Mov\UMovAcertoEstoque.pas' {FrmMovAcertoEstoque},
  UMovAuditoria in 'View\Mov\UMovAuditoria.pas' {FrmMovAuditoria},
  UMovAuditoriaTablet in 'View\Mov\UMovAuditoriaTablet.pas' {FrmMovAuditoriaTablet},
  UMovBorderoBoleto in 'View\Mov\UMovBorderoBoleto.pas' {FrmMovBorderoBoleto},
  UMovBorderoCompensarCartao in 'View\Mov\UMovBorderoCompensarCartao.pas' {FrmMovBorderoCompensarCartao},
  UMovBorderoDeposito in 'View\Mov\UMovBorderoDeposito.pas' {FrmMovBorderoDeposito},
  UMovBorderoFolhaPagto in 'View\Mov\UMovBorderoFolhaPagto.pas' {FrmMovBorderoFolhaPgto},
  UMovBorderoNegociacao in 'View\Mov\UMovBorderoNegociacao.pas' {frmMovBorderoNegociacao},
  UMovBorderoPagamento in 'View\Mov\UMovBorderoPagamento.pas' {FrmMovBorderoPagamento},
  UMovBorderoRecebimento in 'View\Mov\UMovBorderoRecebimento.pas' {FrmMovBorderoRecebimento},
  UMovBorderoResiduo in 'View\Mov\UMovBorderoResiduo.pas' {FrmMovBorderoResiduo},
  UMovBuscaPreco in 'View\Mov\UMovBuscaPreco.pas' {frmMovBuscaPreco},
  UMovCarga in 'View\Mov\UMovCarga.pas' {frmMovCarga},
  UMovCargaBalanca in 'View\Mov\UMovCargaBalanca.pas' {FrmMovCargaBalanca},
  UMovChequeEmitido in 'View\Mov\UMovChequeEmitido.pas' {FrmMovChequeEmitido},
  UMovChequeRecebido in 'View\Mov\UMovChequeRecebido.pas' {FrmMovChequeRecebido},
  UMovColaboradorOcorrencia in 'View\Mov\UMovColaboradorOcorrencia.pas' {frmMovColaboradorOcorrencia},
  UMovConhecimentoTransporte in 'View\Mov\UMovConhecimentoTransporte.pas' {FrmMovConhecimentoTransporte},
  UMovDevolucao in 'View\Mov\UMovDevolucao.pas' {frmMovDevolucao},
  UMovDRE in 'View\Mov\UMovDRE.pas' {FrmMovDRE},
  UMovEmprestimo in 'View\Mov\UMovEmprestimo.pas' {FrmMovEmprestimo},
  UMovExportacaoTekSystem in 'View\Mov\UMovExportacaoTekSystem.pas' {frmMovExportacaoTekSystem},
  UMovFCI in 'View\Mov\UMovFCI.pas' {FrmMovFCI},
  UMovFechamentoCaixa in 'View\Mov\UMovFechamentoCaixa.pas' {FrmMovFechamentoCaixa},
  UMovFechamentoCxFin in 'View\Mov\UMovFechamentoCxFin.pas' {FrmMovFechamentoCxFin},
  UMovFichaProducao in 'View\Mov\UMovFichaProducao.pas' {FrmMovFichaProducao},
  UMovFinanceiroTekSystem in 'View\Mov\UMovFinanceiroTekSystem.pas' {frmMovFinanceiroTekSystem},
  UMovFolhaPagto in 'View\Mov\UMovFolhaPagto.pas' {FrmMovFolhaPagto},
  UMovFolhaPagtoConf in 'View\Mov\UMovFolhaPagtoConf.pas' {FrmMovFolhaPagtoConf},
  UMovInventarioTekSystem in 'View\Mov\UMovInventarioTekSystem.pas' {frmMovInventarioTekSystem},
  UMovManifestoEletronico in 'View\Mov\UMovManifestoEletronico.pas' {frmMovManifestoEletronico},
  UMovMovimentoCaixa in 'View\Mov\UMovMovimentoCaixa.pas' {FrmMovMovimentoCaixa},
  UMovMovimentoConta in 'View\Mov\UMovMovimentoConta.pas' {FrmMovMovimentoConta},
  UMovMovimentoProduto in 'View\Mov\UMovMovimentoProduto.pas' {FrmMovMovimentoProduto},
  UMovNotaFiscalEmitida in 'View\Mov\UMovNotaFiscalEmitida.pas' {FrmMovNotaFiscalEmitida},
  UMovNotaFiscalRecebida in 'View\Mov\UMovNotaFiscalRecebida.pas' {FrmMovNotaFiscalRecebida},
  URelAcertoEstoque in 'View\Rel\URelAcertoEstoque.pas' {frmRelAcertoEstoque},
  URelBoletosImportados in 'View\Rel\URelBoletosImportados.pas' {FrmRelBoletosImportados},
  URelBorderoResiduo in 'View\Rel\URelBorderoResiduo.pas' {frmRelBorderoResiduo},
  URelChequeEmitido in 'View\Rel\URelChequeEmitido.pas' {frmRelChequeEmitido},
  URelChequeRecebido in 'View\Rel\URelChequeRecebido.pas' {FrmRelChequeRecebido},
  URelClienteEndereco in 'View\Rel\URelClienteEndereco.pas' {frmRelClienteEndereco},
  URelClientePositivacao in 'View\Rel\URelClientePositivacao.pas' {frmRelClientePositivacao},
  URelComissaoMensalista in 'View\Rel\URelComissaoMensalista.pas' {frmRelComissaoMensalista},
  URelComissaoNayna in 'View\Rel\URelComissaoNayna.pas' {frmRelComissaoNayna},
  URelComissaoPorRecebimento in 'View\Rel\URelComissaoPorRecebimento.pas' {frmRelComissaoPorRecebimento},
  URelComissaoRecebimento in 'View\Rel\URelComissaoRecebimento.pas' {FrmRelComissaoRecebimento},
  URelComissaoTecnico in 'View\Rel\URelComissaoTecnico.pas' {FrmRelComissaoTecnico},
  URelComissaoVendedor in 'View\Rel\URelComissaoVendedor.pas' {frmRelComissaoVendedor},
  URelComissaoVendedorVariasEmpresas in 'View\Rel\URelComissaoVendedorVariasEmpresas.pas' {frmRelComissaoVendedorVariasEmpresas},
  URelComissionado in 'View\Rel\URelComissionado.pas' {FrmRelComissionado},
  URelContasPagar in 'View\Rel\URelContasPagar.pas' {frmRelContasPagar},
  URelContasReceber in 'View\Rel\URelContasReceber.pas' {FrmRelContasReceber},
  URelContrato in 'View\Rel\URelContrato.pas' {frmContratoCompraVenda},
  URelDevolucao in 'View\Rel\URelDevolucao.pas' {frmRelDevolucao},
  URelEstoqueVeiculo in 'View\Rel\URelEstoqueVeiculo.pas' {frmRelEstoqueVeiculo},
  URelFaturamentoCFOPCST in 'View\Rel\URelFaturamentoCFOPCST.pas' {FrmRelFaturamentoCFOPCST},
  URelFaturamentoPisCofins in 'View\Rel\URelFaturamentoPisCofins.pas' {frmRelFaturamentoPisCofins},
  URelFechamentoCaixa in 'View\Rel\URelFechamentoCaixa.pas' {FrmRelFechamentoCaixa},
  URelFrotaVeiculo in 'View\Rel\URelFrotaVeiculo.pas' {FrmRelVeiculo},
  URelGeolocalizacaoPedido in 'View\Rel\URelGeolocalizacaoPedido.pas' {FrmRelGeolocalizacaoPedido},
  URelImpostoCFOPCST in 'View\Rel\URelImpostoCFOPCST.pas' {FrmRelImpostoCFOPCST},
  URelItensComprados in 'View\Rel\URelItensComprados.pas' {FrmRelItensComprados},
  URelItensComprasCliente in 'View\Rel\URelItensComprasCliente.pas' {FrmRelItensComprasCliente},
  URelNotaFiscal in 'View\Rel\URelNotaFiscal.pas' {FrmRelNotaFiscal},
  URelOrdemProducaoSintetico in 'View\Rel\URelOrdemProducaoSintetico.pas' {frmRelOrdemProducaoSintetico},
  URelPedidoVenda in 'View\Rel\URelPedidoVenda.pas' {FrmRelPedidoVenda},
  URelPedidoVendaEtiquetas in 'View\Rel\URelPedidoVendaEtiquetas.pas' {frmRelPedidoVendaEtiquetas},
  URelPedidoVendaEtq in 'View\Rel\URelPedidoVendaEtq.pas' {FrmRelPedidoVendaEtq},
  URelPerda in 'View\Rel\URelPerda.pas' {FrmRelPerda},
  URelPlanoContas in 'View\Rel\URelPlanoContas.pas' {FrmRelPlanoContas},
  URelProdutoEstoque in 'View\Rel\URelProdutoEstoque.pas' {frmRelProdutoEstoque},
  URelProdutoEstoqueValor in 'View\Rel\URelProdutoEstoqueValor.pas' {FrmRelProdutoEstoqueValor},
  URelSeparacaoPedidoVenda in 'View\Rel\URelSeparacaoPedidoVenda.pas' {FrmRelSeparacaoPedidoVenda},
  URelTabelaPreco in 'View\Rel\URelTabelaPreco.pas' {frmRelTabelaPreco},
  URelValoresRecebidos in 'View\Rel\URelValoresRecebidos.pas' {FrmRelValoresRecebidos},
  URelVendaCaixa in 'View\Rel\URelVendaCaixa.pas' {FrmRelVendaCaixa},
  URelVendasGrupoClientes in 'View\Rel\URelVendasGrupoClientes.pas' {frmRelVendasGrupoClientes},
  UBemVindo in 'View\UBemVindo.pas' {FrmBemVindo},
  UPrincipal in 'View\UPrincipal.pas' {FrmPrincipal},
  UClassManifestoEletronico in 'Controller\UClassManifestoEletronico.pas',
  UClassMovimentoCaixa in 'Controller\UClassMovimentoCaixa.pas',
  UClassMovimentoConta in 'Controller\UClassMovimentoConta.pas',
  UClassMovimentoProduto in 'Controller\UClassMovimentoProduto.pas',
  UClassMovProdutoTipo in 'Controller\UClassMovProdutoTipo.pas',
  UClassNaturezaOperacao in 'Controller\UClassNaturezaOperacao.pas',
  UClassNotaFiscalEmitida in 'Controller\UClassNotaFiscalEmitida.pas',
  UClassNotaFiscalRecebida in 'Controller\UClassNotaFiscalRecebida.pas',
  UClassOcorrencia in 'Controller\UClassOcorrencia.pas',
  UClassOrdemProducao in 'Controller\UClassOrdemProducao.pas',
  UClassPagamento in 'Controller\UClassPagamento.pas',
  UClassPecaCliente in 'Controller\UClassPecaCliente.pas',
  UClassPedidoCompra in 'Controller\UClassPedidoCompra.pas',
  UClassPedidoVenda in 'Controller\UClassPedidoVenda.pas',
  UClassPerda in 'Controller\UClassPerda.pas',
  UClassPlanoContas in 'Controller\UClassPlanoContas.pas',
  UClassProdCor in 'Controller\UClassProdCor.pas',
  UClassProdGrupo in 'Controller\UClassProdGrupo.pas',
  UClassProdLigacao in 'Controller\UClassProdLigacao.pas',
  UClassProdMarca in 'Controller\UClassProdMarca.pas',
  UClassProdPrecoLicitacao in 'Controller\UClassProdPrecoLicitacao.pas',
  UClassProdSubGrupo in 'Controller\UClassProdSubGrupo.pas',
  UClassProduto in 'Controller\UClassProduto.pas',
  UClassRecebimento in 'Controller\UClassRecebimento.pas',
  UClassRecepcaoPedido in 'Controller\UClassRecepcaoPedido.pas',
  UClassRecepcaoPedidoCompra in 'Controller\UClassRecepcaoPedidoCompra.pas',
  UClassReducaoZ in 'Controller\UClassReducaoZ.pas',
  UClassRegiao in 'Controller\UClassRegiao.pas',
  UClassSenhaLiberacao in 'Controller\UClassSenhaLiberacao.pas',
  UClassSuporteTecnico in 'Controller\UClassSuporteTecnico.pas',
  UClassTabelaPreco in 'Controller\UClassTabelaPreco.pas',
  UClassTecnico in 'Controller\UClassTecnico.pas',
  UClassTipoServico in 'Controller\UClassTipoServico.pas',
  UClassTransfEstoque in 'Controller\UClassTransfEstoque.pas',
  UClassTransportador in 'Controller\UClassTransportador.pas',
  UClassUnidadeMedida in 'Controller\UClassUnidadeMedida.pas',
  UClassVales in 'Controller\UClassVales.pas',
  UClassVeiculo in 'Controller\UClassVeiculo.pas',
  UClassVendedor in 'Controller\UClassVendedor.pas',
  UMovPagamento in 'View\Mov\UMovPagamento.pas' {FrmMovPagamento},
  UMovPedidoCompra in 'View\Mov\UMovPedidoCompra.pas' {FrmMovPedidoCompra},
  UMovPedidoVenda in 'View\Mov\UMovPedidoVenda.pas' {FrmMovPedidoVenda},
  UMovRecebimento in 'View\Mov\UMovRecebimento.pas' {FrmMovRecebimento},
  UMovRecepcaoPedido in 'View\Mov\UMovRecepcaoPedido.pas' {FrmMovRecepcaoPedido},
  UMovRecepcaoPedidoCompra in 'View\Mov\UMovRecepcaoPedidoCompra.pas' {FrmMovRecepcaoPedidoCompra},
  UMovSintegra in '..\..\..\..\Global\Source\View\Mov\UMovSintegra.pas' {FrmMovSintegra},
  UMovSpedFiscal in '..\..\..\..\Global\Source\View\Mov\UMovSpedFiscal.pas' {FrmMovSpedFiscal},
  UMovSpedPisCofins in '..\..\..\..\Global\Source\View\Mov\UMovSpedPisCofins.pas' {FrmMovSpedPisCofins},
  UMovOrdemProducao in 'View\Mov\UMovOrdemProducao.pas' {FrmMovOrdemProducao},
  UMovReducaoZ in 'View\Mov\UMovReducaoZ.pas' {frmMovReducaoZ},
  UMovTransfEstoque in 'View\Mov\UMovTransfEstoque.pas' {FrmMovTransfEstoque},
  UFrmPesquisarProduto in 'View\Cad\UFrmPesquisarProduto.pas' {FrmPesquisarProdutos},
  UDMCupomFiscal in 'Model\UDMCupomFiscal.pas' {DMCupomFiscal: TDataModule},
  UManSelecionarCupons in 'View\Mov\UManSelecionarCupons.pas' {frmManSelecionarCupons},
  UClassSelecionarCupons in 'Controller\UClassSelecionarCupons.pas',
  UManSelecionarCuponsFiltrar in 'View\Mov\UManSelecionarCuponsFiltrar.pas' {frmManSelecionarCuponsFiltrar},
  UManCupomFiscal in 'View\Mov\UManCupomFiscal.pas' {FrmManCupomFiscal},
  UManCupomFiscalItem in 'View\Mov\UManCupomFiscalItem.pas' {frmManCupomFiscalItem},
  UMovCupomFiscal in 'View\Mov\UMovCupomFiscal.pas' {FrmMovCupomFiscal},
  UFtrCupomFiscal in 'View\Mov\UFtrCupomFiscal.pas' {FrmFtrCupomFiscal},
  URelCupomFiscal in 'View\Rel\URelCupomFiscal.pas' {frmRelCupomFiscal},
  UClassSeguradora in 'Controller\UClassSeguradora.pas',
  UDMSeguradora in 'Model\UDMSeguradora.pas' {DMSeguradora: TDataModule},
  UCadSeguradora in 'View\Cad\UCadSeguradora.pas' {frmCadSeguradora},
  UManSeguradora in 'View\Cad\UManSeguradora.pas' {frmManSeguradora},
  UDMOrdemServico in 'Model\UDMOrdemServico.pas' {DMOrdemServico: TDataModule},
  UMovOrdemServico in 'View\Mov\UMovOrdemServico.pas' {FrmMovOrdemServico},
  UManOrdemServico in 'View\Mov\UManOrdemServico.pas' {FrmManOrdemServico},
  UFtrOrdemServico in 'View\Mov\UFtrOrdemServico.pas' {FrmFtrOrdemServico},
  UManOrdemServicoConf in 'View\Mov\UManOrdemServicoConf.pas' {FrmManOrdemServicoConf},
  UManOrdemServicoFat in 'View\Mov\UManOrdemServicoFat.pas' {FrmManOrdemServicoFat},
  UManOrdemServicoItem in 'View\Mov\UManOrdemServicoItem.pas' {FrmManOrdemServicoItem},
  URelOS in 'View\Rel\URelOS.pas' {frmRelOS},
  UDMManifestacaoDestinario in '..\..\..\..\Global\Source\Model\UDMManifestacaoDestinario.pas' {DMManifestacaoDestinatario: TDataModule},
  UClassManifestacaoDestinatario in '..\..\..\..\Global\Source\Controller\UClassManifestacaoDestinatario.pas',
  UManManifestacaoDestinatario in '..\..\..\..\Global\Source\View\Mov\UManManifestacaoDestinatario.pas' {FrmManManifestacaoDestinatario},
  UManManifestacaoDestinatarioConfirmacao in '..\..\..\..\Global\Source\View\Mov\UManManifestacaoDestinatarioConfirmacao.pas' {FrmManManifestacaoDestinatarioConfirmacao},
  UManManifestacaoDestinatarioConsNFe in '..\..\..\..\Global\Source\View\Mov\UManManifestacaoDestinatarioConsNFe.pas' {FrmManManifestacaoDestinatarioConsNFe},
  UClassSpedPisCofinsPlanoContas in '..\..\..\..\Global\Source\Controller\UClassSpedPisCofinsPlanoContas.pas',
  UDMSpedPisCofinsPlanoContas in '..\..\..\..\Global\Source\Model\UDMSpedPisCofinsPlanoContas.pas' {DMSpedPisCofinsPlanoContas: TDataModule},
  UCadSpedPisCofinsPlanoContas in '..\..\..\..\Global\Source\View\Mov\UCadSpedPisCofinsPlanoContas.pas' {frmCadSpedPisCofinsPlanoContas},
  UManSpedPISCOFINSPlanoContas in '..\..\..\..\Global\Source\View\Mov\UManSpedPISCOFINSPlanoContas.pas' {frmManSpedPisCofinsPlanoContas},
  UManConfiguraSpedPisCofins in '..\..\..\..\Global\Source\View\Mov\UManConfiguraSpedPisCofins.pas' {frmManConfiguraSpedPisCofins},
  UDMEndereco in 'Model\UDMEndereco.pas' {DMEndereco: TDataModule},
  UClassEndereco in 'Controller\UClassEndereco.pas',
  UManEndereco in 'View\Cad\UManEndereco.pas' {FrmManEndereco},
  UManAlterarPrecoTabelaCliente in 'View\Mov\UManAlterarPrecoTabelaCliente.pas' {frmManAlterarPrecoTabelaCliente},
  UClassBorderoComissao in 'Controller\UClassBorderoComissao.pas',
  UDMBorderoComissao in 'Model\UDMBorderoComissao.pas' {DMBorderoComissao: TDataModule},
  UFtrBorderoComissao in 'View\Mov\UFtrBorderoComissao.pas' {FrmFtrBorderoComissao},
  UMovBorderoComissao in 'View\Mov\UMovBorderoComissao.pas' {FrmMovBorderoComissao},
  UManBorderoComissao in 'View\Mov\UManBorderoComissao.pas' {FrmManBorderoComissao},
  URelSaldoContas in 'View\Rel\URelSaldoContas.pas' {frmRelSaldoContas},
  URelSaldoContasDiario in 'View\Rel\URelSaldoContasDiario.pas' {frmRelSaldoContasDiario},
  UManPedidoCompraSelProdutos in 'View\Mov\UManPedidoCompraSelProdutos.pas' {FrmManPedidoCompraSelProdutos},
  UClassOrcamento in '..\..\Comercial\Source\Controller\UClassOrcamento.pas',
  UDMOrcamento in '..\..\Comercial\Source\Model\UDMOrcamento.pas' {DMOrcamento: TDataModule},
  UFrmOrcamentoLiberaAcao in '..\..\Comercial\Source\View\Mov\UFrmOrcamentoLiberaAcao.pas' {FrmOrcamentoLiberaAcao},
  UFrmProdutoNaoCadastrado in '..\..\Comercial\Source\View\Mov\UFrmProdutoNaoCadastrado.pas' {FrmProdutoNaoCadastrado},
  UManBorderoRecebimentoTroco in 'View\Mov\UManBorderoRecebimentoTroco.pas' {FrmManBorderoRecTroco},
  UDMNotaFiscalImportarXML in 'Model\UDMNotaFiscalImportarXML.pas' {DMNotaFiscalImportarXML: TDataModule},
  UClassNotaFiscalImportarXML in 'Controller\UClassNotaFiscalImportarXML.pas',
  UManNotaFiscalImportarXML in 'View\Mov\UManNotaFiscalImportarXML.pas' {FrmManNotaFiscalImportarXML},
  UManOrcamento in '..\..\Comercial\Source\View\Mov\UManOrcamento.pas' {FrmManOrcamento},
  UDMTaxaEntrega in '..\..\Comercial\Source\Model\UDMTaxaEntrega.pas' {DMTaxaEntrega: TDataModule},
  UFrmOrcamentoPesquisaProduto in '..\..\Comercial\Source\View\Mov\UFrmOrcamentoPesquisaProduto.pas' {FrmOrcamentoPesquisaProduto},
  UFrmOrcamentoPesquisaConvUnidade in '..\..\Comercial\Source\View\Mov\UFrmOrcamentoPesquisaConvUnidade.pas' {FrmOrcamentoPesquisaConvUnidade},
  UManOrcamentoDescontoAcrescimo in '..\..\Comercial\Source\View\Cad\UManOrcamentoDescontoAcrescimo.pas' {frmManOrcamentoDescontoAcrescimo},
  UClassNotaSerieD in '..\..\Comercial\Source\Controller\UClassNotaSerieD.pas',
  UManClienteDelivery in '..\..\Comercial\Source\View\Cad\UManClienteDelivery.pas' {frmManClienteDelivery},
  UManTaxaEntrega in '..\..\Comercial\Source\View\Cad\UManTaxaEntrega.pas' {frmManTaxaEntrega},
  UClassTaxaEntrega in '..\..\Comercial\Source\Controller\UClassTaxaEntrega.pas',
  UFrmOrcamentoPesquisaCliente in '..\..\Comercial\Source\View\Mov\UFrmOrcamentoPesquisaCliente.pas' {FrmOrcamentoPesquisaCliente},
  UFrmFinalizaOrcamentoPrazo in '..\..\Comercial\Source\View\Mov\UFrmFinalizaOrcamentoPrazo.pas' {FrmFinalizaOrcamentoPrazo},
  UFrmManClienteAvulso in '..\..\Comercial\Source\View\Cad\UFrmManClienteAvulso.pas' {frmManClienteAvulso},
  UManOrcamentoChequeRecebido in '..\..\Comercial\Source\View\Mov\UManOrcamentoChequeRecebido.pas' {FrmManOrcamentoChequeRecebido},
  UManOrcamentoInformarVendedor in '..\..\Comercial\Source\View\Mov\UManOrcamentoInformarVendedor.pas' {FrmManOrcamentoInformarVendedor},
  UManOrcamentoInformarComissionario in '..\..\Comercial\Source\View\Mov\UManOrcamentoInformarComissionario.pas' {FrmManOrcamentoInformarComissionario},
  UFrmFiltrarItensOrcamento in '..\..\Comercial\Source\View\Mov\UFrmFiltrarItensOrcamento.pas' {FrmFiltrarItensOrcamento},
  UFrmOrcamentoSuprimentoSangria in '..\..\Comercial\Source\View\Mov\UFrmOrcamentoSuprimentoSangria.pas' {FrmOrcamentoSuprimentoSangria},
  UfrmOrcamentoObservacaoItem in '..\..\Comercial\Source\View\Mov\UfrmOrcamentoObservacaoItem.pas' {FrmManOrcamentoObservacaoItem},
  UfrmOrcamentoAjustaPrecoVendaItem in '..\..\Comercial\Source\View\Mov\UfrmOrcamentoAjustaPrecoVendaItem.pas' {FrmManOrcamentoAjustaPrecoVendaItem},
  UManOrcamentoTipoMovimento in '..\..\Comercial\Source\View\Mov\UManOrcamentoTipoMovimento.pas' {FrmManOrcamentoTipoMovimento},
  UManNotaSerieD in '..\..\Comercial\Source\View\Mov\UManNotaSerieD.pas' {frmManNotaSerieD},
  UDMNotaSerieD in '..\..\Comercial\Source\Model\UDMNotaSerieD.pas' {DMNotaSerieD: TDataModule},
  UMovOrcamento in '..\..\Comercial\Source\View\Mov\UMovOrcamento.pas' {FrmMovOrcamento},
  UManConsultaProduto in '..\..\Comercial\Source\View\Cad\UManConsultaProduto.pas' {FrmManConsultaProduto},
  UCadOrcamentoConfig in '..\..\Comercial\Source\View\Cad\UCadOrcamentoConfig.pas' {frmCadOrcamentoConfig},
  UDMOrcamentoConfig in '..\..\Comercial\Source\Model\UDMOrcamentoConfig.pas' {DMOrcamentoConfig: TDataModule},
  UClassOrcamentoConfig in '..\..\Comercial\Source\Controller\UClassOrcamentoConfig.pas',
  UFtrOrcamento in '..\..\Comercial\Source\View\Mov\UFtrOrcamento.pas' {FrmFtrOrcamento},
  UManOrcamentoExportar in '..\..\Comercial\Source\View\Mov\UManOrcamentoExportar.pas' {FrmManOrcamentoExportar},
  UManOrcamentoConfig in '..\..\Comercial\Source\View\Cad\UManOrcamentoConfig.pas' {frmManOrcamentoConfig},
  UFrmManMapaMesaTouch in '..\..\Comercial\Source\View\Mov\UFrmManMapaMesaTouch.pas' {frmManMapaMesaTouch},
  UfrmManTecladoVendedorTouch in '..\..\Comercial\Source\View\Mov\UfrmManTecladoVendedorTouch.pas' {frmManTecladoVendedorTouch},
  UFrmManBalcaoTouch in '..\..\Comercial\Source\View\Mov\UFrmManBalcaoTouch.pas' {frmManBalcaoTouch},
  UFrmManBalcaoQtdeTouch in '..\..\Comercial\Source\View\Mov\UFrmManBalcaoQtdeTouch.pas' {frmManBalcaoQtdeTouch},
  UFrmManComplementoTouch in '..\..\Comercial\Source\View\Mov\UFrmManComplementoTouch.pas' {frmManComplementoTouch},
  UManProdutosDiversosTouch in '..\..\Comercial\Source\View\Mov\UManProdutosDiversosTouch.pas' {frmManProdutosDiversosTouch},
  UManLocalVendaTouch in '..\..\Comercial\Source\View\Mov\UManLocalVendaTouch.pas' {frmManLocalVendaTouch},
  UfrmManPesoTouch in '..\..\Comercial\Source\View\Mov\UfrmManPesoTouch.pas' {frmManPesoTouch},
  UFrmManGradeTouch in '..\..\Comercial\Source\View\Mov\UFrmManGradeTouch.pas' {frmManGradeTouch},
  UFrmManBalcaoModoPreparoTouch in '..\..\Comercial\Source\View\Mov\UFrmManBalcaoModoPreparoTouch.pas' {frmManBalcaoModoPreparoTouch},
  UFrmManVendaOrcamento in '..\..\Comercial\Source\View\Mov\UFrmManVendaOrcamento.pas' {frmManVendaOrcamento},
  UManTransferenciaMesa in '..\..\Comercial\Source\View\Mov\UManTransferenciaMesa.pas' {frmManTransferenciaMesa},
  URelGraficoVendasGeral in '..\..\Comercial\Source\View\Rel\URelGraficoVendasGeral.pas' {frmRelGraficoVendasGeral},
  UFrmManAlteraStatusDelivery in '..\..\Comercial\Source\View\Mov\UFrmManAlteraStatusDelivery.pas' {frmManAlteraStatusDelivery},
  UManClienteRede in 'View\Cad\UManClienteRede.pas' {FrmManClienteRede},
  UCadClienteRede in 'View\Cad\UCadClienteRede.pas' {FrmCadClienteRede},
  UClassClienteRede in 'Controller\UClassClienteRede.pas',
  UDMClienteRede in 'Model\UDMClienteRede.pas' {DMClienteRede: TDataModule},
  UDMTelemarketing in 'Model\UDMTelemarketing.pas' {DMTelemarketing: TDataModule},
  UClassTelemarketing in 'Controller\UClassTelemarketing.pas',
  UMovTelemarketing in 'View\Mov\UMovTelemarketing.pas' {FrmMovTelemarketing},
  UManTelemarketing in 'View\Mov\UManTelemarketing.pas' {FrmManTelemarketing},
  UfrmManTecladoMesaTouch in '..\..\Comercial\Source\View\Mov\UfrmManTecladoMesaTouch.pas' {frmManTecladoMesaTouch},
  UClassMesa in '..\..\Comercial\Source\Controller\UClassMesa.pas',
  UDMMesa in '..\..\Comercial\Source\Model\UDMMesa.pas' {DMMesa: TDataModule},
  UfrmManTecladoLiberacaoTouch in '..\..\Comercial\Source\View\Mov\UfrmManTecladoLiberacaoTouch.pas' {frmManTecladoLiberacaoTouch},
  UClassExportaClienteTXT in 'Controller\UClassExportaClienteTXT.pas',
  UManExportaClienteTXT in 'View\Mov\UManExportaClienteTXT.pas' {FrmManExportaClienteTXT},
  UDMExportaClienteTXT in 'Model\UDMExportaClienteTXT.pas' {DMExportaClienteTXT: TDataModule},
  UMovExportaClienteTXT in 'View\Mov\UMovExportaClienteTXT.pas' {FrmMovExportaClienteTXT},
  UManUsuarioMsgSistema in '..\..\..\..\Global\Source\View\UManUsuarioMsgSistema.pas' {frmManUsuarioMsgSistema},
  UCadRevenda in '..\..\..\..\Global\Source\View\UCadRevenda.pas' {frmCadRevenda},
  UManRevenda in '..\..\..\..\Global\Source\View\UManRevenda.pas' {frmManRevenda},
  UCadMsgSistema in '..\..\..\..\Global\Source\View\Cad\UCadMsgSistema.pas' {frmCadMsgSistema},
  UManMsgSistema in '..\..\..\..\Global\Source\View\UManMsgSistema.pas' {frmManMsgSistema},
  UClassExportaProdutoTXT in 'Controller\UClassExportaProdutoTXT.pas',
  UDMExportaProdutoTXT in 'Model\UDMExportaProdutoTXT.pas' {DMExportaProdutoTXT: TDataModule},
  UManExportaProdutoTXT in 'View\Mov\UManExportaProdutoTXT.pas' {FrmManExportaProdutoTXT},
  UMovExportaProdutoTXT in 'View\Mov\UMovExportaProdutoTXT.pas' {FrmMovExportaProdutoTXT},
  UConfFormulario in '..\..\..\..\Global\Source\View\UConfFormulario.pas' {frmConfFormulario},
  UManVendaOrcamentoTouch in '..\..\Comercial\Source\View\Mov\UManVendaOrcamentoTouch.pas' {frmManVendaOrcamentoTouch},
  UManDescartaValorRecebimento in 'View\Mov\UManDescartaValorRecebimento.pas' {frmManDescartaValorRecebimento},
  UMovNCMUsados in '..\..\Comercial\Source\View\Mov\UMovNCMUsados.pas' {frmMovNCMUsados},
  UManAlteracaoNCM in '..\..\Comercial\Source\View\Mov\UManAlteracaoNCM.pas' {frmManAlteracaoNCM},
  URelVendasProdutosUsuario in 'View\Rel\URelVendasProdutosUsuario.pas' {frmRelVendasProdutosUsuario},
  UDMClienteBairro in 'Model\UDMClienteBairro.pas' {DMClienteBairro: TDataModule},
  UClassClienteBairro in 'Controller\UClassClienteBairro.pas',
  URelClienteResumo in '..\..\Comercial\Source\View\Rel\URelClienteResumo.pas' {frmRelClienteResumo},
  Vcl.Themes,
  Vcl.Styles,
  UFrmManTecladoComandaTouch in '..\..\Comercial\Source\View\Mov\UFrmManTecladoComandaTouch.pas' {frmManTecladoComandaTouch},
  UMovDelivery in '..\..\Comercial\Source\View\Mov\UMovDelivery.pas' {FrmMovDelivery},
  URelTaxaEntrega in '..\..\Comercial\Source\View\Rel\URelTaxaEntrega.pas' {frmRelTaxaEntrega},
  UManTouchEscolhaProduto in '..\..\Comercial\Source\View\Mov\UManTouchEscolhaProduto.pas' {frmManTouchEscolhaProduto},
  UManExcluindoDadosOrcamento in 'View\Mov\UManExcluindoDadosOrcamento.pas' {frmManExcluirDadosOrcamento},
  UManAlteraPrecoVenda in 'View\Mov\UManAlteraPrecoVenda.pas' {frmManAlteraPrecoVenda},
  UManFxCaixaItem in 'View\Mov\UManFxCaixaItem.pas' {frmManFxCaixaItem},
  UDMOsBalanca in '..\..\Comercial\Source\Model\UDMOsBalanca.pas' {DMOSBalanca: TDataModule},
  UClassOSBalanca in '..\..\Comercial\Source\Controller\UClassOSBalanca.pas',
  UManOSBalanca in '..\..\Comercial\Source\View\Mov\UManOSBalanca.pas' {FrmManOSBalanca},
  UManOSBalancaPeca in '..\..\Comercial\Source\View\Mov\UManOSBalancaPeca.pas' {FrmManOSBalancaPeca},
  UFtrOSBalanca in '..\..\Comercial\Source\View\Mov\UFtrOSBalanca.pas' {FrmFtrOsBalanca},
  UMovOSBalanca in '..\..\Comercial\Source\View\Mov\UMovOSBalanca.pas' {FrmMovOSBalanca},
  UManNCMCalcMVA in 'View\Mov\UManNCMCalcMVA.pas' {FrmManNCMCalcMVA},
  UManProdutoChassi in '..\..\Comercial\Source\View\Cad\UManProdutoChassi.pas' {FrmManProdutoChassi},
  UManNFCe in '..\..\..\..\Global\Source\View\Mov\UManNFCe.pas' {frmManNFCe},
  UMovConferePedidoTablet in 'View\Mov\UMovConferePedidoTablet.pas' {frmMovConferePedidoTablet},
  UManConferePedidoTabletFinalizar in 'View\Mov\UManConferePedidoTabletFinalizar.pas' {frmManConferePedidoTabletFinalizar},
  UMovConfPedTabletCancelaItem in 'View\Mov\UMovConfPedTabletCancelaItem.pas' {frmConfPedTabletEstornaItem},
  UManConferePedidoTablet in 'View\Mov\UManConferePedidoTablet.pas' {FrmManConferePedidoTablet},
  UManQtdeConferencia in 'View\Mov\UManQtdeConferencia.pas' {frmManQtdeConferencia},
  UMovNFCe in 'View\Mov\UMovNFCe.pas' {FrmMovNFCe},
  UDMPermissoesECF in '..\..\Configura\Source\Model\UDMPermissoesECF.pas' {DMPermissoesECF: TDataModule},
  UClassPermissoesECF in '..\..\Configura\Source\Controller\UClassPermissoesECF.pas',
  UCadPermissoesECF in '..\..\Configura\Source\View\Cad\UCadPermissoesECF.pas' {frmCadPermissoesECF},
  UManPermissoesECF in '..\..\Configura\Source\View\Cad\UManPermissoesECF.pas' {frmManPermissoesECF},
  UCadECF in 'View\Cad\UCadECF.pas' {frmCadECF},
  UDMECF in 'Model\UDMECF.pas' {DMECF: TDataModule},
  UManECF in 'View\Cad\UManECF.pas' {frmManECF},
  URelHistoricoPreco in 'View\Rel\URelHistoricoPreco.pas' {frmRelHistoricoPreco},
  UManNotaFiscalImpressaoConf in 'View\Mov\UManNotaFiscalImpressaoConf.pas' {frmManNotaFiscalImpressaoConf},
  URelNotasInutilizadas in 'View\Rel\URelNotasInutilizadas.pas' {frmRelNotasInutilizadas},
  UFrmFinalizaOrcamento in 'View\Mov\UFrmFinalizaOrcamento.pas' {FrmFinalizarOrcamento},
  UClassControleVersao in '..\..\..\..\Global\Source\Controller\UClassControleVersao.pas',
  UControleVersao in '..\..\..\..\Global\Source\View\Mov\UControleVersao.pas' {FrmControleVersao},
  UManEnviarXMLContador in 'View\Mov\UManEnviarXMLContador.pas' {frmManEnviarXMLContador},
  UClassApto in 'Controller\UClassApto.pas',
  UDMApto in 'Model\UDMApto.pas' {DMApto: TDataModule},
  UClassTipoApto in 'Controller\UClassTipoApto.pas',
  UDMTipoApto in 'Model\UDMTipoApto.pas' {DMTipoApto: TDataModule},
  UClassHospedagem in 'Controller\UClassHospedagem.pas',
  UDMHospedagem in 'Model\UDMHospedagem.pas' {DMHospedagem: TDataModule},
  URelOpcaoHospedagem in 'View\Rel\URelOpcaoHospedagem.pas' {frmRelOpcaoHospedagem},
  UCadApto in 'View\Cad\UCadApto.pas' {frmCadApto},
  UManApto in 'View\Cad\UManApto.pas' {frmManApto},
  UCadTipoApto in 'View\Cad\UCadTipoApto.pas' {frmCadTipoApto},
  UManTrocaApto in 'View\Cad\UManTrocaApto.pas' {frmManTrocaApto},
  UManTipoApto in 'View\Cad\UManTipoApto.pas' {frmManTipoApto},
  UMovHospedagem in 'View\Mov\UMovHospedagem.pas' {FrmMovHospedagem},
  URelListagemReserva in 'View\Rel\URelListagemReserva.pas' {frmRelListagemReserva},
  URelFichaHospedagem in 'View\Rel\URelFichaHospedagem.pas' {frmRelFichaHospedagem},
  UManHospedagem in 'View\Mov\UManHospedagem.pas' {FrmManHospedagem},
  UManHospedes in 'View\Mov\UManHospedes.pas' {FrmManHospedes},
  UManHospedagemProduto in 'View\Mov\UManHospedagemProduto.pas' {FrmManHospedagemProduto},
  UManHospedagemPrazo in 'View\Mov\UManHospedagemPrazo.pas' {FrmManHospedagemPrazo},
  UManHospedagemValores in 'View\Mov\UManHospedagemValores.pas' {frmManHospedagemValores},
  UFtrHospedagem in 'View\Mov\UFtrHospedagem.pas' {frmFtrHospedagem},
  UManHospedagemConf in 'View\Mov\UManHospedagemConf.pas' {FrmManHospedagemConf},
  UMovHospedagemPeriodo in 'View\Mov\UMovHospedagemPeriodo.pas' {FrmMovHospedagemPeriodo},
  URelEstoque in 'View\Rel\URelEstoque.pas' {frmRelEstoque},
  URelEstoqueHotel in 'View\Rel\URelEstoqueHotel.pas' {frmRelEstoqueHotel},
  URelListagemProdutosVendidosHotel in 'View\Rel\URelListagemProdutosVendidosHotel.pas' {frmRelListagemProdutosVendidosHotel},
  URelListagemContasReceberHotel in 'View\Rel\URelListagemContasReceberHotel.pas' {frmRelListagemContasReceberHotel},
  UManImpressorasSistema in '..\..\..\..\Global\Source\View\Mov\UManImpressorasSistema.pas' {frmManImpressorasSistema},
  UFrmFinalizaNFCe in 'View\Mov\UFrmFinalizaNFCe.pas' {FrmFinalizarNFCe},
  UFrmFinalizaNFCePrazo in 'View\Mov\UFrmFinalizaNFCePrazo.pas' {FrmFinalizaNFCePrazo},
  UManNFCeInformarVendedor in 'View\Mov\UManNFCeInformarVendedor.pas' {FrmManNFCeInformarVendedor},
  UDMNFCe in '..\..\..\..\Global\Source\Model\UDMNFCe.pas' {DMNFCe: TDataModule},
  UFrmNFCeLiberaAcao in 'View\Mov\UFrmNFCeLiberaAcao.pas' {FrmNFCeLiberaAcao},
  UCadMesa in '..\..\Comercial\Source\View\Cad\UCadMesa.pas' {FrmCadMesa},
  UManMesa in '..\..\Comercial\Source\View\Cad\UManMesa.pas' {FrmManMesa},
  UManProdutoComplemento in '..\..\Comercial\Source\View\Cad\UManProdutoComplemento.pas' {FrmManProdutoComplemento},
  UClassComplemento in '..\..\Comercial\Source\Controller\UClassComplemento.pas',
  UDMComplemento in '..\..\Comercial\Source\Model\UDMComplemento.pas' {DMComplemento: TDataModule},
  UManComplemento in '..\..\Comercial\Source\View\Cad\UManComplemento.pas' {FrmManComplemento},
  UCadComplemento in '..\..\Comercial\Source\View\Cad\UCadComplemento.pas' {FrmCadComplemento},
  UCadLocalPreparo in '..\..\Comercial\Source\View\Cad\UCadLocalPreparo.pas' {FrmCadLocalPreparo},
  UDMLocalPreparo in '..\..\Comercial\Source\Model\UDMLocalPreparo.pas' {DMLocalPrepraro: TDataModule},
  UClassLocalPreparo in '..\..\Comercial\Source\Controller\UClassLocalPreparo.pas',
  UManLocalPreparo in '..\..\Comercial\Source\View\Cad\UManLocalPreparo.pas' {FrmManLocalPreparo},
  UCadComanda in '..\..\Comercial\Source\View\Cad\UCadComanda.pas' {FrmCadComanda},
  UManComanda in '..\..\Comercial\Source\View\Cad\UManComanda.pas' {FrmManComanda},
  UCadNumeracaoControleComanda in '..\..\Comercial\Source\View\Cad\UCadNumeracaoControleComanda.pas' {FrmCadNumeracaoControleComanda},
  UDMComanda in '..\..\Comercial\Source\Model\UDMComanda.pas' {DMComanda: TDataModule},
  UDMNumeracaoControleComanda in '..\..\Comercial\Source\Model\UDMNumeracaoControleComanda.pas' {DMNumeracaoControleComanda: TDataModule},
  UClassNumeracaoControleComanda in '..\..\Comercial\Source\Controller\UClassNumeracaoControleComanda.pas',
  UClassComanda in '..\..\Comercial\Source\Controller\UClassComanda.pas',
  UFrmManNumeracaoControleComanda in '..\..\Comercial\Source\View\Mov\UFrmManNumeracaoControleComanda.pas' {FrmManNumeracaoControleComanda},
  UFrmNFCePesquisaCliente in 'View\Mov\UFrmNFCePesquisaCliente.pas' {FrmNFCePesquisaCliente},
  UFrmNFCePesquisaProduto in 'View\Mov\UFrmNFCePesquisaProduto.pas' {FrmNFCePesquisaProduto},
  UManNFCeDescontoAcrescimo in 'View\Mov\UManNFCeDescontoAcrescimo.pas' {frmManNFCeDescontoAcrescimo},
  UManNFCeChequeRecebido in 'View\Mov\UManNFCeChequeRecebido.pas' {FrmManNFCeChequeRecebido},
  UFrmPesquisaNFCeItem in 'View\Mov\UFrmPesquisaNFCeItem.pas' {frmPesquisaNFCeItem},
  UManNFCeCancelaItem in 'View\Mov\UManNFCeCancelaItem.pas' {frmManNFCeCancelaItem},
  UMovFechamentoCxHotel in 'View\Mov\UMovFechamentoCxHotel.pas' {FrmMovFechamentoCxHotel},
  UManFechamentoCxHotel in 'View\Mov\UManFechamentoCxHotel.pas' {FrmManFechamentoCxHotel},
  UFrmManImportarPreVenda in 'View\Mov\UFrmManImportarPreVenda.pas' {frmManImportarPreVenda},
  UManNFCeEmail in 'View\Mov\UManNFCeEmail.pas' {FrmManNFCeEmail},
  UFtrNFCe in 'View\Mov\UFtrNFCe.pas' {FrmFtrNFCe},
  UFrmManNFCeClienteAvulso in 'View\Mov\UFrmManNFCeClienteAvulso.pas' {frmManNFCeClienteAvulso},
  UFrmNFCeSuprimentoSangria in 'View\Mov\UFrmNFCeSuprimentoSangria.pas' {FrmNFCeSuprimentoSangria},
  UDMCaixaEmail in 'Model\UDMCaixaEmail.pas' {DMCaixaEmail: TDataModule},
  UMovCaixaEmail in 'View\Mov\UMovCaixaEmail.pas' {frmMovCaixaEmail},
  UClassCaixaEmail in 'Controller\UClassCaixaEmail.pas',
  UFrmManCaixaEmail in 'View\Mov\UFrmManCaixaEmail.pas' {frmManCaixaEmail},
  UManCaixaEmailConf in 'View\Mov\UManCaixaEmailConf.pas' {FrmManCaixaEmailConf},
  UCadAdmCartao in '..\..\..\..\Global\Source\View\Cad\UCadAdmCartao.pas' {frmCadAdmCartao},
  UManAdmCartao in '..\..\..\..\Global\Source\View\Cad\UManAdmCartao.pas' {frmManAdmCartao},
  UDMAdmCartao in '..\..\..\..\Global\Source\Model\UDMAdmCartao.pas' {DMAdmCartao: TDataModule},
  UManSkins in '..\..\..\..\Global\Source\View\UManSkins.pas' {frmManSkins},
  UClassAdmCartao in '..\..\..\..\Global\Source\Controller\UClassAdmCartao.pas',
  UManInutilizacaoAutomarica in 'View\Mov\UManInutilizacaoAutomarica.pas' {frmManInutilizacaoAutomatica},
  UFrmManImportarPreVendaMapa in 'View\Mov\UFrmManImportarPreVendaMapa.pas' {frmManImportarPreVendaMapa},
  URelMovimentacaoProduto in 'View\Rel\URelMovimentacaoProduto.pas',
  UMovNotaSerieD in 'View\Mov\UMovNotaSerieD.pas' {frmMovNotaSerieD},
  UFtrNotaSerieD in 'View\Mov\UFtrNotaSerieD.pas' {frmFtrNotaSerieD},
  UFrmManNotaFiscalSerieD in 'View\Mov\UFrmManNotaFiscalSerieD.pas' {frmManNotaFiscalSerieD},
  UFrmManNotaFiscalSerieDItem in 'View\Mov\UFrmManNotaFiscalSerieDItem.pas' {FrmManNotaFiscalSerieDItem},
  URelItensSerieDVendidos in 'View\Rel\URelItensSerieDVendidos.pas' {frmRelItensSerieDVendidos},
  UManAtualizarDadosProduto in '..\..\..\..\Global\Source\View\Mov\UManAtualizarDadosProduto.pas' {frmManAtualizarDadosProduto},
  UDmAtualizarDadosProdutos in '..\..\..\..\Global\Source\Model\UDmAtualizarDadosProdutos.pas' {DMAtualizarDadosProdutos: TDataModule},
  URelOSDetalhada in '..\..\Comercial\Source\View\Rel\URelOSDetalhada.pas' {frmRelOSDetalhada},
  UManFechamentoCaixaNFCe in 'View\Mov\UManFechamentoCaixaNFCe.pas' {FrmManFechamentoCaixaNFCe},
  UManCompactarArquivos in '..\..\..\..\Global\Source\View\UManCompactarArquivos.pas' {frmManCompactarArquivos},
  UManGerarBoletosAvulso in 'View\Mov\UManGerarBoletosAvulso.pas' {FrmManGerarBoletosAvulso},
  UFrmNFCePesquisaConvUnidade in 'View\Mov\UFrmNFCePesquisaConvUnidade.pas' {FrmNFCePesquisaConvUnidade},
  UManHerancaEmpresa in '..\..\..\..\Global\Source\View\Mov\UManHerancaEmpresa.pas' {frmManHerancaEmpresa},
  UMovGerenciadorPreVenda in '..\..\..\..\Global\Source\View\UMovGerenciadorPreVenda.pas' {frmMovGerenciadorPreVenda},
  UClassOrdemServico in 'Controller\UClassOrdemServico.pas',
  UClassHerancaEmpresa in '..\..\..\..\Global\Source\Controller\UClassHerancaEmpresa.pas',
  UManConfigBoletoPadrao in '..\..\..\..\Global\Source\View\Mov\UManConfigBoletoPadrao.pas' {frmManConfigBoletoPadrao},
  UManNFCeAjustaPrecoVendaItem in 'View\Mov\UManNFCeAjustaPrecoVendaItem.pas' {frmManNFCeAjustaPrecoVendaItem},
  UDMTabelaPrecoApto in 'Model\UDMTabelaPrecoApto.pas' {DMTabelaPrecoApto: TDataModule},
  UClassTabelaPrecoApto in 'Controller\UClassTabelaPrecoApto.pas',
  UManTabelaPrecoApto in 'View\Mov\UManTabelaPrecoApto.pas' {frmManTabelaPrecoApto},
  URelResumoVendas in 'View\Rel\URelResumoVendas.pas' {frmRelResumoVendas},
  UCadTabelaPrecoApto in 'View\Cad\UCadTabelaPrecoApto.pas' {frmCadTabelaPrecoApto},
  ULoadingNFCe in 'View\Mov\ULoadingNFCe.pas' {FrmLoadingNFCe},
  UManPedidoVendaImprimirOS in 'View\Mov\UManPedidoVendaImprimirOS.pas' {FrmManPedidoVendaImprimirOS},
  UManBorderoNegociacaoAlterar in 'View\Mov\UManBorderoNegociacaoAlterar.pas' {frmManBorderoNegociacaoAlterar},
  UManBorderoPagamentoConf in 'View\Mov\UManBorderoPagamentoConf.pas' {frmManBorderoPagamentoConf},
  UManRecebimentoConf in 'View\Mov\UManRecebimentoConf.pas' {frmManRecebimentoConf},
  UManProdutoSelecionar in '..\..\Comercial\Source\View\Cad\UManProdutoSelecionar.pas' {FrmManProdutoSelecionar},
  UDMProdModoPreparo in '..\..\Comercial\Source\Model\UDMProdModoPreparo.pas' {DMProdModoPreparo: TDataModule},
  UClassProdModoPreparo in '..\..\Comercial\Source\Controller\UClassProdModoPreparo.pas',
  UDMModoPreparo in '..\..\Comercial\Source\Model\UDMModoPreparo.pas' {DMModoPreparo: TDataModule},
  UClassModoPreparo in '..\..\Comercial\Source\Controller\UClassModoPreparo.pas',
  UManProdModoPreparo in '..\..\Comercial\Source\View\Cad\UManProdModoPreparo.pas' {frmManProdModoPreparo},
  UManModoPreparo in '..\..\Comercial\Source\View\Cad\UManModoPreparo.pas' {frmManModoPreparo},
  UCadGondolaNut in 'View\Cad\UCadGondolaNut.pas' {FrmCadGondolaNut},
  UManGondolaNutImprimir in 'View\Cad\UManGondolaNutImprimir.pas' {FrmManGondolaNutImprimir},
  UDMPedidoCompra in 'Model\UDMPedidoCompra.pas' {DMPedidoCompra: TDataModule},
  UDMSetorMov in 'Model\UDMSetorMov.pas' {DMSetorMov: TDataModule},
  UClassSetorMov in 'Controller\UClassSetorMov.pas',
  UCadSetorMov in 'View\Mov\UCadSetorMov.pas' {frmCadSetorMov},
  UManSetorMov in 'View\Mov\UManSetorMov.pas' {frmManSetorMov},
  UManIntermediador in 'View\Mov\UManIntermediador.pas' {frmManIntermediador},
  UDMIntermediador in 'Model\UDMIntermediador.pas' {DMIntermediador: TDataModule},
  UClassIntermediador in 'Controller\UClassIntermediador.pas',
  ufrmStatus in '..\..\..\..\Global\Source\View\ufrmStatus.pas' {frmStatus},
  UClassLocalEmbarqueExterior in 'Controller\UClassLocalEmbarqueExterior.pas',
  UDMLocalEmbarqueExterior in 'Model\UDMLocalEmbarqueExterior.pas' {DMLocalEmbarqueExterior: TDataModule},
  UManProdXMLImportacao in 'View\Mov\UManProdXMLImportacao.pas' {frmManProdXMLImportacao},
  URelEscolhaOS in 'View\Rel\URelEscolhaOS.pas' {frmRelEscolhaOS},
  URelConcilicacaoBancaria in 'View\Rel\URelConcilicacaoBancaria.pas' {frmRelConcilicacaoBancaria},
  UManOrcamentoAlterarParcela in 'View\Mov\UManOrcamentoAlterarParcela.pas' {frmManOrcamentoAlterarParcela},
  UFrmManBalcaoTouch15 in '..\..\Comercial\Source\View\Mov\UFrmManBalcaoTouch15.pas' {frmManBalcaoTouch15},
  UManConfiguraTelaTouch in 'View\Mov\UManConfiguraTelaTouch.pas' {frmManConfiguraTelaTouch},
  UManVendaPrecoLicitacao in 'View\Mov\UManVendaPrecoLicitacao.pas' {frmManVendaPrecoLicitacao},
  UManDevolucaoProduto in 'View\Mov\UManDevolucaoProduto.pas' {frmManDevolucaoProduto},
  UManOrcamentoDadosFiscais in 'View\Mov\UManOrcamentoDadosFiscais.pas' {frmManOrcamentoDadosFiscais},
  UManInicioDia in 'View\Mov\UManInicioDia.pas' {frmManInicioDia},
  UManLocalEmbarqueExterior in 'View\Mov\UManLocalEmbarqueExterior.pas' {frmManLocalEmbarqueExterior},
  UManOrcamentoSel in 'View\Mov\UManOrcamentoSel.pas' {frmManOrcamentoSel},
  UClassNotaFiscalEmitidaXML in 'Controller\UClassNotaFiscalEmitidaXML.pas',
  UManRecepcaoPedidoConfig in 'View\Mov\UManRecepcaoPedidoConfig.pas' {frmManRecepcaoPedidoConfig},
  UManDevolucaoSelecionarPedido in 'View\Mov\UManDevolucaoSelecionarPedido.pas' {FrmManDevolucaoSelecionarPedido},
  UFrmManOrdemProducaoConf in 'View\Mov\UFrmManOrdemProducaoConf.pas' {frmManOrdemProducaoConf},
  UMovPadrao in '..\..\..\..\Global\Source\View\UMovPadrao.pas' {FrmMovPadrao},
  UManSpedFiscal1601 in 'View\Mov\UManSpedFiscal1601.pas' {frmManSpedFiscal1601},
  UDMSpedFiscal in '..\..\..\..\Global\Source\Model\UDMSpedFiscal.pas' {DMSpedFiscal: TDataModule},
  URelEtiquetaRoupas in 'View\Rel\URelEtiquetaRoupas.pas' {frmRelEtiquetaRoupas},
  UManPadrao in '..\..\..\..\Global\Source\View\UManPadrao.pas' {FrmManPadrao},
  UManCadProdutoRapido in 'View\Cad\UManCadProdutoRapido.pas' {frmManCadProdutoRapido},
  UFrmConexoes in '..\..\..\..\Global\Source\View\UFrmConexoes.pas' {FrmConexoes},
  UManRecebimentoHotel in 'View\Mov\UManRecebimentoHotel.pas' {frmManRecebimentoHotel},
  UCadDelivery in '..\..\..\..\Global\Source\View\Cad\UCadDelivery.pas' {frmCadDelivery},
  URelComissaoParmasoft in 'View\Rel\URelComissaoParmasoft.pas' {frmRelComissaoParmasoft},
  UFrmAbertura in '..\..\..\..\Global\Source\View\UFrmAbertura.pas' {frmAberturaSistema},
  URelListagemFrigobarVendidosHotel in 'View\Rel\URelListagemFrigobarVendidosHotel.pas' {frmRelListagemFrigobarVendidosHotel},
  URelContasReceberME in 'View\Rel\URelContasReceberME.pas' {FrmRelContasReceberME},
  URelMovimentacaoVendasPowerBi in 'View\Rel\URelMovimentacaoVendasPowerBi.pas' {frmRelMovimentacaoVendaPowerBi},
  URelContasPagarME in 'View\Rel\URelContasPagarME.pas' {frmRelContasPagarME},
  URelCancelPreVenda in 'View\Rel\URelCancelPreVenda.pas' {frmRelCancelPreVenda},
  UManNotaFiscalImportarXMLFornecedor in 'View\Mov\UManNotaFiscalImportarXMLFornecedor.pas' {FrmManNotaFiscalImportarXMLFornecedor},
  UMovConsignado in 'View\Mov\UMovConsignado.pas' {FrmMovConsignado},
  RelListagemCTe in 'View\Rel\RelListagemCTe.pas' {frmRelListagemCTe},
  UDMDelivery in '..\..\..\..\Global\Source\Model\UDMDelivery.pas' {DMDelivery: TDataModule},
  UClassDelivery in '..\..\..\..\Global\Source\Controller\UClassDelivery.pas',
  UManDelivery in '..\..\..\..\Global\Source\View\Cad\UManDelivery.pas' {frmManDelivery},
  UManPlataformaItem in '..\..\..\..\Global\Source\View\Cad\UManPlataformaItem.pas' {frmManPlataformaItem},
  UFtrConsignado in 'View\Mov\UFtrConsignado.pas' {FrmFtrConsignado},
  VisualizaImagensDasGuiasAbertas in '..\..\..\..\Global\Source\Controller\VisualizaImagensDasGuiasAbertas.pas',
  UDMNotaFiscalEmitida115 in 'Model\UDMNotaFiscalEmitida115.pas' {DMNotaFiscalEmitida115: TDataModule},
  UManEMailXmlContador in 'View\Mov\UManEMailXmlContador.pas' {FrmManEMailXmlContador},
  UClassNotaFiscalEmitida115 in 'Controller\UClassNotaFiscalEmitida115.pas',
  UClassCupomFiscal in 'Controller\UClassCupomFiscal.pas',
  UDMBorderoDeposito in 'Model\UDMBorderoDeposito.pas' {DMBorderoDeposito: TDataModule},
  URelProdutoSemVenda in 'View\Rel\URelProdutoSemVenda.pas',
  TDI in '..\..\..\..\Global\Source\Controller\TDI.pas',
  UClassTraducao in '..\..\..\trunk_Hospitalar\Global\Source\Controller\UClassTraducao.pas',
  UClassRepresentada in 'Controller\UClassRepresentada.pas',
  UDMRepresentada in 'Model\UDMRepresentada.pas' {DMRepresentada: TDataModule},
  UCadRepresentada in 'View\Cad\UCadRepresentada.pas' {FrmCadRepresentada},
  UManRepresentada in 'View\Cad\UManRepresentada.pas' {FrmManRepresentada},
  UFtrRepresentada in 'View\Mov\UFtrRepresentada.pas' {frmFtrRepresentada},
  UManImportarDados in 'View\Mov\UManImportarDados.pas' {frmManImportarDados},
  UfrmManTecladoCNPJTouch in '..\..\Comercial\Source\View\Mov\UfrmManTecladoCNPJTouch.pas' {frmManTecladoCNPJTouch},
  UFrmSplashAbertura in '..\..\..\..\Global\Source\View\UFrmSplashAbertura.pas' {FrmSplashAbertura},
  USplash in '..\..\..\..\Global\Source\View\USplash.pas' {FrmSplash},
  UClassBoleto in 'Controller\UClassBoleto.pas',
  UDMBoleto in 'Model\UDMBoleto.pas' {DMBoleto: TDataModule},
  UMovBoleto in 'View\Mov\UMovBoleto.pas' {FrmMovBoleto},
  UCadBoletoConf in 'View\Mov\UCadBoletoConf.pas' {FrmCadBoletoConf},
  UManBoletoConf in 'View\Mov\UManBoletoConf.pas' {FrmManBoletoConf},
  UClassBorderoCobranca in 'Controller\UClassBorderoCobranca.pas',
  UManBoletoBaixa in 'View\Mov\UManBoletoBaixa.pas' {FrmManBoletoBaixa},
  URelBoletos in 'View\Rel\URelBoletos.pas' {frmRelBoletos},
  UDMPedidoVendaImpressao in 'Model\UDMPedidoVendaImpressao.pas' {DMPedidoVendaImpressao: TDataModule},
  UnitfrmGeradorRelatorio in '..\..\..\..\geradorRELATORIOS\UnitfrmGeradorRelatorio.pas' {frmGeradorRelatorio},
  UnitfrmGeradorRelatorioDesigner in '..\..\..\..\geradorRELATORIOS\UnitfrmGeradorRelatorioDesigner.pas' {frmGeradorRelatorioDesigner},
  UClassImpressoras in '..\..\..\..\Global\Source\Controller\UClassImpressoras.pas',
  UDMImpressora in '..\..\..\..\Global\Source\Model\UDMImpressora.pas' {DMImpressora: TDataModule},
  UCadImpressora in '..\..\..\..\Global\Source\View\Cad\UCadImpressora.pas' {FrmCadImpressora},
  UManImpressora in '..\..\..\..\Global\Source\View\Cad\UManImpressora.pas' {FrmManImpressora},
  UManPesquisaImpressora in '..\..\..\..\Global\Source\View\Cad\UManPesquisaImpressora.pas' {FrmManPesquisaImpressora},
  UnitfrmNovaPastaRel in '..\..\..\..\geradorRELATORIOS\UnitfrmNovaPastaRel.pas' {frmNovaPastaRel},
  UnitfrmNovoRelatorio in '..\..\..\..\geradorRELATORIOS\UnitfrmNovoRelatorio.pas' {frmNovoRelatorio},
  TDBXtreerelatorio in '..\..\..\..\geradorRELATORIOS\TDBXtreerelatorio.pas',
  UnitfrmReconcileError in '..\..\..\..\geradorRELATORIOS\UnitfrmReconcileError.pas' {frmReconcileError},
  UnitfrmAlteraPastaSQL in '..\..\..\..\GeradorGRIDS\UnitfrmAlteraPastaSQL.pas' {frmAlteraPastaSQL},
  TDBXtreeSQL in '..\..\..\..\GeradorGRIDS\TDBXtreeSQL.pas',
  UnitfrmAlteraPasta in '..\..\..\..\geradorRELATORIOS\UnitfrmAlteraPasta.pas' {frmAlteraPasta},
  UGeradorRelatorio in '..\..\..\..\geradorRELATORIOS\Class\UGeradorRelatorio.pas',
  ClientClassesUnit1 in '..\..\..\..\geradorRELATORIOS\ClientClassesUnit1.pas',
  Wpp.Manager in '..\..\..\..\geradorRELATORIOS\WhatsAppNode\Wpp.Manager.pas',
  Wpp.Utils in '..\..\..\..\geradorRELATORIOS\WhatsAppNode\Wpp.Utils.pas',
  Wpp.Types in '..\..\..\..\geradorRELATORIOS\WhatsAppNode\Wpp.Types.pas',
  Wpp.THttpWrapper in '..\..\..\..\geradorRELATORIOS\WhatsAppNode\Wpp.THttpWrapper.pas',
  UClassAssuntoEmail in '..\..\..\..\Global\Source\Controller\UClassAssuntoEmail.pas',
  UDMAssuntoEmail in '..\..\..\..\Global\Source\Model\UDMAssuntoEmail.pas' {DMAssuntoEmail: TDataModule},
  UManEnviarEmail in '..\..\..\..\Global\Source\View\UManEnviarEmail.pas' {FrmManEnviaEmail},
  UManAssuntoEmail in '..\..\..\..\Global\Source\View\UManAssuntoEmail.pas' {FrmManAssuntoEmail},
  UDMGeradorSQL in '..\..\..\..\GeradorGRIDS\Model\UDMGeradorSQL.pas' {DMGeradorSQL: TDataModule},
  UnitfrmNovaPastaRelSQL in '..\..\..\..\GeradorGRIDS\UnitfrmNovaPastaRelSQL.pas' {frmNovaPastaSQL},
  UnitfrmNovoSQL in '..\..\..\..\GeradorGRIDS\UnitfrmNovoSQL.pas' {frmNovoSQL},
  UFrmConsultaSQL in '..\..\..\..\GeradorGRIDS\UFrmConsultaSQL.pas' {FrmConsultaSQL},
  UGeradorSQL in '..\..\..\..\GeradorGRIDS\Class\UGeradorSQL.pas',
  UMsgAlerta in '..\..\..\..\Global\Source\View\UMsgAlerta.pas' {FrmMsgAlerta},
  UnitfrmGeradorSQL in '..\..\..\..\GeradorGRIDS\UnitfrmGeradorSQL.pas',
  UFrmHome in '..\..\..\..\geradorRELATORIOS\UFrmHome.pas' {FrmHome},
  UDMGeradorRelatorios in '..\..\..\..\geradorRELATORIOS\Model\UDMGeradorRelatorios.pas' {DMGeradorRelatorios: TDataModule},
  UCadImpressoes in '..\..\..\..\geradorRELATORIOS\UCadImpressoes.pas' {FrmCadImpressoes},
  UDMImpressoes in '..\..\..\..\geradorRELATORIOS\Model\UDMImpressoes.pas' {DMImpressoes: TDataModule},
  UManImpressoes in '..\..\..\..\geradorRELATORIOS\UManImpressoes.pas' {FrmManImpressoes},
  UClassImpressoes in '..\..\..\..\geradorRELATORIOS\Class\UClassImpressoes.pas',
  UManPesquisaRelatorio in '..\..\..\..\geradorRELATORIOS\UManPesquisaRelatorio.pas' {FrmManPesquisaRelatorio},
  UManImpressoesTela in '..\..\..\..\geradorRELATORIOS\UManImpressoesTela.pas' {FrmManImpressoesTela},
  UManTransportadorConfig in 'View\Cad\UManTransportadorConfig.pas' {frmManTransportadorConfig},
  UDMBase in '..\..\Global\Source\Model\UDMBase.pas' {DMBase: TDataModule},
  UClassGlobal in '..\..\..\..\Global\Source\Controller\UClassGlobal.pas',
  UDmControleVersao in '..\..\Global\Source\Model\UDmControleVersao.pas' {DMControleVersao: TDataModule};

{$R *.res}

var
  Handle: HWND;
  ArquivoINI : TIniFile;
  vPodeAbrirEXE: string;
  i: integer;

begin


  Handle := FindWindow('TFrmPrincipal', nil);

  ArquivoINI := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Conf.INI');
  try
    vPodeAbrirEXE := ArquivoINI.ReadString('CONFIGURACAO', 'VariosEXE', 'S');
  finally
    ArquivoINI.Free;
  end;

  if (vPodeAbrirEXE = 'N') then
  begin
    if (Handle <> 0) then
    begin
      MessageDlg('Sistema, já esta em execução.', mtWarning, [mbOK], 0);
      if not ISWindowVisible(Handle) then
        showWindow (Handle, sw_restore);
      setForegroundWindow(Handle);
      application.Terminate;
    end;
  end;

//  MsgDlgIcons[TMsgDlgType.mtInformation] := TMsgDlgIcon.mdiInformation;
//  MsgDlgIcons[TMsgDlgType.mtConfirmation] := TMsgDlgIcon.mdiInformation;
//  MsgDlgIcons[TMsgDlgType.mtWarning] := TMsgDlgIcon.mdiWarning;
//  MsgDlgIcons[TMsgDlgType.mtError] := TMsgDlgIcon.mdiError;

  FrmSplashAbertura := TFrmSplashAbertura.Create(nil);
  FrmSplashAbertura.pbProgresso.Visible := True;

  FrmSplashAbertura.pbProgresso.Position := 1;
  FrmSplashAbertura.pbProgresso.Properties.Min := 1;
  FrmSplashAbertura.pbProgresso.Properties.Max := 166;

  FrmSplashAbertura.show;
  FrmSplashAbertura.Refresh;
  try

    Application.MainFormOnTaskbar := True;
    TTraducao.ChangeValues;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      TStyleManager.TrySetStyle('Cyan Dusk');
      Application.CreateForm(TDMBase, DMBase);
  except
      on E : Exception do
      begin
        MessageDlg('DMBase', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCidade, DMCidade);
    except
      on E : Exception do
      begin
        MessageDlg('DMCidade', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMEmpresa, DMEmpresa);
    except
      on E : Exception do
      begin
        MessageDlg('DMEmpresa', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFormulario, DMFormulario);
    except
      on E : Exception do
      begin
        MessageDlg('DMFormulário', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMGondola, DMGondola);
    except
      on E : Exception do
      begin
        MessageDlg('DMGondola', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMGrafico, DMGrafico);
    except
      on E : Exception do
      begin
        MessageDlg('DMGrafico', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMInventario, DMInventario);
    except
      on E : Exception do
      begin
        MessageDlg('DMInventario', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMLicencas, DMLicencas);
    except
      on E : Exception do
      begin
        MessageDlg('DMLicencas', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNCM, DMNCM);
    except
      on E : Exception do
      begin
        MessageDlg('DMNCM', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNCMGrupo, DMNCMGrupo);
    except
      on E : Exception do
      begin
        MessageDlg('DMNCMGrupo', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNCMTributoMsg, DMNCMTributoMsg);
    except
      on E : Exception do
      begin
        MessageDlg('DMTributoMsg', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPais, DMPais);
    except
      on E : Exception do
      begin
        MessageDlg('DMPais', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMRegistroUtilizado, DMRegistroUtilizado);
    except
      on E : Exception do
      begin
        MessageDlg('DMRegistroUtilizado', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSintegra, DMSintegra);
    except
      on E : Exception do
      begin
        MessageDlg('DMSintegra', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSpedPisCofins, DMSpedPisCofins);
    except
      on E : Exception do
      begin
        MessageDlg('DMPisCofins', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMUsuario, DMUsuario);
    except
      on E : Exception do
      begin
        MessageDlg('DMUsuario', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
    except
      on E : Exception do
      begin
        MessageDlg('DMPerfil', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMAcertoEstoque, DMAcertoEstoque);
    except
      on E : Exception do
      begin
        MessageDlg('DMAcerto', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMAgencia, DMAgencia);
    except
      on E : Exception do
      begin
        MessageDlg('DMAgencia', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMAuditoria, DMAuditoria);
    except
      on E : Exception do
      begin
        MessageDlg('DMAuditoria', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMAuditoriaTablet, DMAuditoriaTablet);
    except
      on E : Exception do
      begin
         MessageDlg('DMAuditoriaTablet', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBalcao, DMBalcao);
    except
      on E : Exception do
      begin
        MessageDlg('DMBalcao', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBanco, DMBanco);
    except
      on E : Exception do
      begin
        MessageDlg('DMBanco', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBoleto, DMBoleto);
    except
      on E : Exception do
      begin
        MessageDlg('DMBoleto', mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoBoleto, DMBorderoBoleto);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoCobranca, DMBorderoCobranca);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoCompCartao, DMBorderoCompCartao);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoDeposito, DMBorderoDeposito);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoFolhaPagto, DMBorderoFolhaPagto);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoNegociacao, DMBorderoNegociacao);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoPagamento, DMBorderoPagamento);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoRecebimento, DMBorderoRecebimento);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoResiduo, DMBorderoResiduo);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBuscaPreco, DMBuscaPreco);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCaixa, DMCaixa);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCarga, DMCarga);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCargaBalanca, DMCargaBalanca);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCatalogo, DMCatalogo);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCEST, DMCEST);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCFOP, DMCFOP);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCfopGrupo, DMCfopGrupo);
    except
      on E : Exception do
      begin
        MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
      end;
    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMChequeEmitido, DMChequeEmitido);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMChequeRecebido, DMChequeRecebido);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCliente, DMCliente);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMClienteGrupo, DMClienteGrupo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMColaborador, DMColaborador);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMColaboradorOcorrencia, DMColaboradorOcorrencia);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMComissionado, DMComissionado);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMConexaoTerminalPDV, DMConexaoTerminalPDV);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMConferePedidoTablet, DMConferePedidoTablet);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMConhecimentoTransp, DMConhecimentoTransp);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMConhecimentoTranspPessoa, DMConhecimentoTranspPessoa);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMContaBancaria, DMContaBancaria);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMContato, DMContato);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMContrato, DMContrato);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCTe, DMCTe);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMDemonstrativo, DMDemonstrativo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMDevolucao, DMDevolucao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMDevolucaoMotivo, DMDevolucaoMotivo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMDRE, DMDRE);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMEmprestimo, DMEmprestimo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMEstado, DMEstado);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMExportacaoTekSystem, DMExportacaoTekSystem);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFCI, DMFCI);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFechamentoCaixa, DMFechamentoCaixa);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFechamentoCxFin, DMFechamentoCxFin);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFeriado, DMFeriado);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFichaProducao, DMFichaProducao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFinanceiroTekSystem, DMFinanceiroTekSystem);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFolhaPagamento, DMFolhaPagamento);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFolhaPgto, DMFolhaPgto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFormaPagto, DMFormaPagto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMFornecedor, DMFornecedor);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMGerenciamento, DMGerenciamento);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMGrade, DMGrade);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMInventarioTekSystem, DMInventarioTekSystem);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMManifestoEletronico, DMManifestoEletronico);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMMovimentoCaixa, DMMovimentoCaixa);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMMovimentoConta, DMMovimentoConta);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMMovProduto, DMMovProduto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMMovProdutoTipo, DMMovProdutoTipo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNaturezaOperacao, DMNaturezaOperacao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNotaFiscalEmitida, DMNotaFiscalEmitida);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNotaFiscalinutilizada, DMNotaFiscalinutilizada);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNotaFiscalRecebida, DMNotaFiscalRecebida);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMOcorrencia, DMOcorrencia);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMOrdemProducao, DMOrdemProducao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPagamento, DMPagamento);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPecaCliente, DMPecaCliente);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPedidoCompra, DMPedidoCompra);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPedidoVenda, DMPedidoVenda);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPerca, DMPerca);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPerda, DMPerda);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDmPlanoContas, DmPlanoContas);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdCor, DMProdCor);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdGrupo, DMProdGrupo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdLigacao, DMProdLigacao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdMarca, DMProdMarca);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdPrecoLicitacao, DMProdPrecoLicitacao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdSubGrupo, DMProdSubGrupo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProduto, DMProduto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMRecebimento, DMRecebimento);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMRecepcaoPedido, DMRecepcaoPedido);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMRecepcaoPedidoCompra, DMRecepcaoPedidoCompra);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMReducaoZ, DMReducaoZ);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMRegiao, DMRegiao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSenhaLiberacao, DMSenhaLiberacao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSuporteTecnico, DMSuporteTecnico);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTabelaPreco, DMTabelaPreco);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTecnico, DMTecnico);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTerminalPDV, DMTerminalPDV);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTipoServico, DMTipoServico);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTransfEstoque, DMTransfEstoque);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTransportador, DMTransportador);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMUnidadeMedida, DMUnidadeMedida);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMVales, DMVales);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMVeiculo, DMVeiculo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMOrdemServico, DMOrdemServico);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMVendedor, DMVendedor);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSeguradora, DMSeguradora);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMManifestacaoDestinatario, DMManifestacaoDestinatario);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSpedPisCofinsPlanoContas, DMSpedPisCofinsPlanoContas);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMEndereco, DMEndereco);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCupomFiscal, DMCupomFiscal);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTaxaEntrega, DMTaxaEntrega);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMOrcamento, DMOrcamento);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMMesa, DMMesa);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNotaSerieD, DMNotaSerieD);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMOrcamentoConfig, DMOrcamentoConfig);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMComanda, DMComanda);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNotaFiscalImportarXML, DMNotaFiscalImportarXML);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMClienteBairro, DMClienteBairro);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMExportaClienteTXT, DMExportaClienteTXT);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoComissao, DMBorderoComissao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTelemarketing, DMTelemarketing);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMExportaProdutoTXT, DMExportaProdutoTXT);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMControleVersao, DMControleVersao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMOSBalanca, DMOSBalanca);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMApto, DMApto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNFCe, DMNFCe);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPermissoesECF, DMPermissoesECF);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMHospedagem, DMHospedagem);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMComplemento, DMComplemento);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNumeracaoControleComanda, DMNumeracaoControleComanda);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTipoApto, DMTipoApto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMCaixaEmail, DMCaixaEmail);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMAdmCartao, DMAdmCartao);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMECF, DMECF);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMComanda, DMComanda);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMLocalPrepraro, DMLocalPrepraro);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMTabelaPrecoApto, DMTabelaPrecoApto);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMIntermediador, DMIntermediador);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMAtualizarDadosProdutos, DMAtualizarDadosProdutos);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMDelivery, DMDelivery);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMProdModoPreparo, DMProdModoPreparo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSpedFiscal, DMSpedFiscal);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMSetorMov, DMSetorMov);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMLocalEmbarqueExterior, DMLocalEmbarqueExterior);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMIntermediador, DMIntermediador);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMPedidoCompra, DMPedidoCompra);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMClienteRede, DMClienteRede);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMModoPreparo, DMModoPreparo);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMRepresentada, DMRepresentada);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMBorderoDeposito, DMBorderoDeposito);
    except

    end;

    try
      FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
      FrmSplashAbertura.Refresh;
      Application.CreateForm(TDMNotaFiscalEmitida115, DMNotaFiscalEmitida115);
    except

    end;

    Application.CreateForm(TDMImpressora, DMImpressora);
    Application.CreateForm(TDMImpressoes, DMImpressoes);
    Application.CreateForm(TDMGeradorRelatorios, DMGeradorRelatorios);
    Application.CreateForm(TDMGeradorSQL, DMGeradorSQL);
    Application.CreateForm(TDMAssuntoEmail, DMAssuntoEmail);

  finally
    if (FrmSplashAbertura.active) then
    begin
      FrmSplashAbertura.Hide;
      FrmSplashAbertura.Close;
      FrmSplashAbertura.Release;
    end;
    FreeAndNil(FrmSplashAbertura);
  end;

  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
