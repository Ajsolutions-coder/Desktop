program ZyonSync;

uses
  Vcl.Forms,
  UMovPadrao in '..\..\Global\Source\View\UMovPadrao.pas' {FrmMovPadrao},
  UManPadrao in '..\..\Global\Source\View\UManPadrao.pas' {FrmManPadrao},
  URelPadrao in '..\..\Global\Source\View\URelPadrao.pas' {FrmRelPadrao},
  UClassGlobal in '..\..\..\Global\Source\Controller\UClassGlobal.pas',
  UPrincipal in 'View\UPrincipal.pas' {frmPrincipal},
  UClassCidade in '..\..\..\Global\Source\Controller\UClassCidade.pas',
  UDMCidade in '..\..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  UConfFormulario in '..\..\Global\Source\View\UConfFormulario.pas' {frmConfFormulario},
  UDMFormulario in '..\..\Global\Source\Model\UDMFormulario.pas' {DMFormulario: TDataModule},
  UDMRegistroUtilizado in '..\..\Global\Source\Model\UDMRegistroUtilizado.pas' {DMRegistroUtilizado: TDataModule},
  UntPesquisar in '..\..\Global\Source\View\UntPesquisar.pas' {FrmPesquisar},
  UClassUsuPerfil in '..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UDMUsuPerfil in '..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  UManUsuPerfil in '..\..\Global\Source\View\UManUsuPerfil.pas' {FrmManUsuPerfil},
  UManUsuPermissoes in '..\..\Global\Source\View\UManUsuPermissoes.pas' {FrmManUsuPermissoes},
  UManUsuPerfilEscolherForm in '..\..\Global\Source\View\UManUsuPerfilEscolherForm.pas' {FrmManUsuPerfilEscolherForm},
  UManUsuEscolherForm in '..\..\Global\Source\View\UManUsuEscolherForm.pas' {FrmManUsuEscolherForm},
  UDMLicencas in '..\..\Global\Source\Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UClassLicencas in '..\..\Global\Source\Controller\UClassLicencas.pas',
  UPesquisarImpressoras in '..\..\Global\Source\View\UPesquisarImpressoras.pas' {FrmPesquisarImpressoras},
  UDMAuditoria in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMAuditoria.pas' {DMAuditoria: TDataModule},
  UClassAuditoria in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassAuditoria.pas',
  UManAuditoria in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManAuditoria.pas' {FrmManAuditoria},
  UConfEstacao in '..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  UClassPais in '..\..\Global\Source\Controller\UClassPais.pas',
  UDMPais in '..\..\Global\Source\Model\UDMPais.pas' {DMPais: TDataModule},
  UDMProdMarca in 'Model\UDMProdMarca.pas' {DMProdMarca: TDataModule},
  UClassControleVersao in '..\..\Global\Source\Controller\UClassControleVersao.pas',
  UDmControleVersao in '..\..\Global\Source\Model\UDmControleVersao.pas' {DMControleVersao: TDataModule},
  UControleVersao in '..\..\Global\Source\View\UControleVersao.pas' {FrmControleVersao},
  UManAtualizacao in 'View\Mov\UManAtualizacao.pas' {frmManAtualizacao},
  UClassProdMarca in 'Controller\UClassProdMarca.pas',
  UManProdMarca in 'View\Cad\UManProdMarca.pas' {FrmManProdMarca},
  UDMBase in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMBase.pas' {DMBase: TDataModule},
  ULogin in '..\..\..\Global\Source\View\ULogin.pas' {FrmLogin},
  UClassLogin in '..\..\..\Global\Source\Controller\UClassLogin.pas',
  UClassIMendesApiNovo in '..\..\..\Global\Source\iMendes\UClassIMendesApiNovo.pas',
  UDMImendesNovo in '..\..\..\Global\Source\iMendes\UDMImendesNovo.pas' {DMImendesNovo: TDataModule},
  ULoadingiMendes in '..\..\..\Global\Source\iMendes\ULoadingiMendes.pas' {FrmLoadingiMendes},
  UManiMendesSelItens in '..\..\..\Global\Source\iMendes\UManiMendesSelItens.pas' {frmManiMendesSelItens},
  UManPainelIMendesNovo in '..\..\..\Global\Source\iMendes\UManPainelIMendesNovo.pas' {FrmManPainelIMendesNovo},
  ClientClassesUnit1 in '..\..\..\geradorRELATORIOS\ClientClassesUnit1.pas',
  USplash in '..\..\Global\Source\View\USplash.pas' {FrmSplash},
  UClassImpressoras in '..\..\..\Global\Source\Controller\UClassImpressoras.pas',
  Wpp.Manager in '..\..\..\WhatsAppNode\Wpp.Manager.pas',
  Wpp.Types in '..\..\..\WhatsAppNode\Wpp.Types.pas',
  UDMImpressora in '..\..\..\Global\Source\Model\UDMImpressora.pas' {DMImpressora: TDataModule},
  UManImpressora in '..\..\..\Global\Source\View\Cad\UManImpressora.pas' {FrmManImpressora},
  UManPesquisaImpressora in '..\..\..\Global\Source\View\Cad\UManPesquisaImpressora.pas' {FrmManPesquisaImpressora},
  Wpp.Utils in '..\..\..\WhatsAppNode\Wpp.Utils.pas',
  Wpp.THttpWrapper in '..\..\..\WhatsAppNode\Wpp.THttpWrapper.pas',
  UClassEmpresa in '..\..\..\Global\Source\Controller\UClassEmpresa.pas',
  UDMEmpresa in '..\..\..\Global\Source\Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UDMUsuario in '..\..\..\Global\Source\Model\UDMUsuario.pas' {DMUsuario: TDataModule},
  UClassUsuario in '..\..\..\Global\Source\Controller\UClassUsuario.pas',
  UCadImpressoes in '..\..\..\geradorRELATORIOS\UCadImpressoes.pas' {FrmCadImpressoes},
  UGeradorSQL in '..\..\..\GeradorGRIDS\Class\UGeradorSQL.pas',
  UManEnviarEmail in '..\..\..\RepositoryAJ\trunk\Global\Source\View\UManEnviarEmail.pas' {FrmManEnviaEmail},
  ULoadingNFe in '..\..\..\Repository_I7\trunk_Industrial\Distribuidora\Source\View\Mov\ULoadingNFe.pas' {FrmLoadingNFe},
  UDMImpressoes in '..\..\..\geradorRELATORIOS\Model\UDMImpressoes.pas' {DMImpressoes: TDataModule},
  UManImpressoes in '..\..\..\geradorRELATORIOS\UManImpressoes.pas' {FrmManImpressoes},
  UManPesquisaRelatorio in '..\..\..\geradorRELATORIOS\UManPesquisaRelatorio.pas' {FrmManPesquisaRelatorio},
  UGeradorRelatorio in '..\..\..\geradorRELATORIOS\Class\UGeradorRelatorio.pas',
  UDMGeradorRelatorios in '..\..\..\geradorRELATORIOS\Model\UDMGeradorRelatorios.pas' {DMGeradorRelatorios: TDataModule},
  UClassFormulario in '..\..\..\Global\Source\Controller\UClassFormulario.pas',
  TDBXtreerelatorio in '..\..\..\geradorRELATORIOS\TDBXtreerelatorio.pas',
  UDMGeradorSQL in '..\..\..\GeradorGRIDS\Model\UDMGeradorSQL.pas' {DMGeradorSQL: TDataModule},
  UFrmConsultaSQL in '..\..\..\GeradorGRIDS\UFrmConsultaSQL.pas' {FrmConsultaSQL},
  UMsgAlerta in '..\..\..\RepositoryAJ\trunk\Global\Source\View\UMsgAlerta.pas' {FrmMsgAlerta},
  VisualizaImagensDasGuiasAbertas in '..\..\..\UpRepository\UpRepository\UpSystem\NOVO PROJETO\Global\Source\Controller\VisualizaImagensDasGuiasAbertas.pas',
  UnitfrmGeradorRelatorio in '..\..\..\geradorRELATORIOS\UnitfrmGeradorRelatorio.pas' {frmGeradorRelatorio},
  UnitfrmNovaPastaRel in '..\..\..\geradorRELATORIOS\UnitfrmNovaPastaRel.pas' {frmNovaPastaRel},
  UnitfrmNovoRelatorio in '..\..\..\geradorRELATORIOS\UnitfrmNovoRelatorio.pas' {frmNovoRelatorio},
  UClassGerenciamento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassGerenciamento.pas',
  UDMGerenciamento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMGerenciamento.pas' {DMGerenciamento: TDataModule},
  UnitfrmReconcileError in '..\..\..\geradorRELATORIOS\UnitfrmReconcileError.pas' {frmReconcileError},
  UnitfrmGeradorRelatorioDesigner in '..\..\..\geradorRELATORIOS\UnitfrmGeradorRelatorioDesigner.pas' {frmGeradorRelatorioDesigner},
  UnitfrmAlteraPasta in '..\..\..\geradorRELATORIOS\UnitfrmAlteraPasta.pas' {frmAlteraPasta},
  UFrmHome in '..\..\..\geradorRELATORIOS\UFrmHome.pas' {FrmHome},
  TDI in '..\..\..\Global\Source\Controller\TDI.pas',
  UClassAssuntoEmail in '..\..\..\Global\Source\Controller\UClassAssuntoEmail.pas',
  UDMAssuntoEmail in '..\..\..\Global\Source\Model\UDMAssuntoEmail.pas' {DMAssuntoEmail: TDataModule},
  UManAssuntoEmail in '..\..\..\Global\Source\View\UManAssuntoEmail.pas' {FrmManAssuntoEmail},
  UClassImpressoes in '..\..\..\geradorRELATORIOS\Class\UClassImpressoes.pas',
  UCadPadrao in '..\..\..\Global\Source\View\UCadPadrao.pas' {FrmCadPadrao},
  UManImpressoesTela in '..\..\..\geradorRELATORIOS\UManImpressoesTela.pas' {FrmManImpressoesTela},
  UClassProduto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassProduto.pas',
  UFrmPesquisarProduto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UFrmPesquisarProduto.pas' {FrmPesquisarProdutos},
  UDMProduto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMProduto.pas' {DMProduto: TDataModule},
  UClassProdLigacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassProdLigacao.pas',
  UClassProdCor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassProdCor.pas',
  UClassProdSubGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassProdSubGrupo.pas',
  UDMProdGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMProdGrupo.pas' {DMProdGrupo: TDataModule},
  UDMProdSubGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMProdSubGrupo.pas' {DMProdSubGrupo: TDataModule},
  UClassProdGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassProdGrupo.pas',
  UDMProdLigacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMProdLigacao.pas' {DMProdLigacao: TDataModule},
  UDMProdCor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMProdCor.pas' {DMProdCor: TDataModule},
  UClassUnidadeMedida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassUnidadeMedida.pas',
  UDMUnidadeMedida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMUnidadeMedida.pas' {DMUnidadeMedida: TDataModule},
  UClassGrade in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassGrade.pas',
  UDMGrade in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMGrade.pas' {DMGrade: TDataModule},
  UClassExportarCadastro in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassExportarCadastro.pas',
  UClassCliente in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassCliente.pas',
  UDMCliente in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCliente.pas' {DMCliente: TDataModule},
  UClassCaixa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassCaixa.pas',
  UDMCaixa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCaixa.pas' {DMCaixa: TDataModule},
  UDMBorderoRecebimento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMBorderoRecebimento.pas' {DMBorderoRecebimento: TDataModule},
  UClassBorderoRecebimento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassBorderoRecebimento.pas',
  UClassRecebimento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassRecebimento.pas',
  UDMRecebimento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMRecebimento.pas' {DMRecebimento: TDataModule},
  UClassBoleto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassBoleto.pas',
  UDMBoleto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMBoleto.pas' {UDMBoleto: TDataModule},
  UClassContaBancaria in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassContaBancaria.pas',
  UDMContaBancaria in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMContaBancaria.pas' {DMContaBancaria: TDataModule},
  UClassMovimentoConta in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassMovimentoConta.pas',
  UDMMovimentoConta in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMMovimentoConta.pas' {DMMovimentoConta: TDataModule},
  UClassAgencia in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassAgencia.pas',
  UDMAgencia in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMAgencia.pas' {DMAgencia: TDataModule},
  UClassBanco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassBanco.pas',
  UDMBanco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMBanco.pas' {DMBanco: TDataModule},
  UClassFornecedor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassFornecedor.pas',
  UDMFornecedor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMFornecedor.pas' {DMFornecedor: TDataModule},
  UClassMovimentoCaixa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassMovimentoCaixa.pas',
  UDMMovimentoCaixa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMMovimentoCaixa.pas' {DMMovimentoCaixa: TDataModule},
  UClassFormaPagto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassFormaPagto.pas',
  UDMFormaPagto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMFormaPagto.pas' {DMFormaPagto: TDataModule},
  UClassChequeRecebido in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassChequeRecebido.pas',
  UDMChequeRecebido in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMChequeRecebido.pas' {DMChequeRecebido: TDataModule},
  UClassFechamentoCaixa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassFechamentoCaixa.pas',
  UDMFechamentoCaixa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMFechamentoCaixa.pas' {DMFechamentoCaixa: TDataModule},
  UClassECF in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Controller\UClassECF.pas',
  UDMECF in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Model\UDMECF.pas' {DMECF: TDataModule},
  UDMOrcamento in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Model\UDMOrcamento.pas' {DMOrcamento: TDataModule},
  UClassSetorMov in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassSetorMov.pas',
  UDMAcertoEstoque in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMAcertoEstoque.pas' {DMAcertoEstoque: TDataModule},
  UClassAcertoEstoque in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassAcertoEstoque.pas',
  UManBoletoRetorno in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManBoletoRetorno.pas' {FrmManBoletoRetorno},
  URelBoletosImportados in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Rel\URelBoletosImportados.pas' {FrmRelBoletosImportados},
  UCadBoletoConf in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UCadBoletoConf.pas' {FrmCadBoletoConf},
  UManBoletoConf in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManBoletoConf.pas' {FrmManBoletoConf},
  UClassGondola in '..\..\..\Global\Source\Controller\UClassGondola.pas',
  UDMGondola in '..\..\..\Global\Source\Model\UDMGondola.pas' {DMGondola: TDataModule},
  UDMSetorMov in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMSetorMov.pas' {DMSetorMov: TDataModule},
  UClassSequencia in '..\..\..\Global\Source\Controller\UClassSequencia.pas',
  UDMSequencia in '..\..\..\Global\Source\Model\UDMSequencia.pas' {DMSequencia: TDataModule},
  UManProduto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProduto.pas' {FrmManProduto},
  UManFornecedor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManFornecedor.pas' {FrmManFornecedor},
  UManProdSubGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdSubGrupo.pas' {FrmManProdSubGrupo},
  UManProdLigacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdLigacao.pas' {FrmManProdLigacao},
  UManContato in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManContato.pas' {FrmManContato},
  UDMContato in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMContato.pas' {DMContato: TDataModule},
  UClassContato in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassContato.pas',
  UManCliente in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManCliente.pas' {FrmManCliente},
  UDMEndereco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMEndereco.pas' {DMEndereco: TDataModule},
  UClassEndereco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassEndereco.pas',
  UManEndereco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManEndereco.pas' {FrmManEndereco},
  UClassTransportador in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassTransportador.pas',
  UDMTransportador in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMTransportador.pas' {DMTransportador: TDataModule},
  UClassVendedor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassVendedor.pas',
  UDMVendedor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMVendedor.pas' {DMVendedor: TDataModule},
  UManClienteExportar in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManClienteExportar.pas' {FrmManClienteExportar},
  UManLiberacaoSenha in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManLiberacaoSenha.pas' {FrmManLiberacaoSenha},
  UClassSenhaLiberacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassSenhaLiberacao.pas',
  UDMSenhaLiberacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMSenhaLiberacao.pas' {DMSenhaLiberacao: TDataModule},
  UClassNCMGrupo in '..\..\..\Global\Source\Controller\UClassNCMGrupo.pas',
  UClassNCMTributoMsg in '..\..\..\Global\Source\Controller\UClassNCMTributoMsg.pas',
  UClassNCM in '..\..\..\Global\Source\Controller\UClassNCM.pas',
  UManConsultaCNPJ in '..\..\..\Global\Source\View\UManConsultaCNPJ.pas' {FrmManConsultaCNPJ},
  UManConsultaCPF in '..\..\..\Global\Source\View\UManConsultaCPF.pas' {FrmManConsultaCPF},
  UClassTabelaPreco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassTabelaPreco.pas',
  UDMTabelaPreco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMTabelaPreco.pas' {DMTabelaPreco: TDataModule},
  UClassClienteGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassClienteGrupo.pas',
  UDMClienteGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMClienteGrupo.pas' {DMClienteGrupo: TDataModule},
  UManClienteGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManClienteGrupo.pas' {frmManClienteGrupo},
  UDMRegiao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMRegiao.pas' {DMRegiao: TDataModule},
  UClassRegiao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassRegiao.pas',
  UManRegiao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManRegiao.pas' {frmManRegiao},
  UManAlterarPrecoTabelaCliente in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManAlterarPrecoTabelaCliente.pas' {frmManAlterarPrecoTabelaCliente},
  UDMClienteRede in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMClienteRede.pas' {DMClienteRede: TDataModule},
  UClassClienteRede in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassClienteRede.pas',
  UManClienteRede in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManClienteRede.pas' {FrmManClienteRede},
  UClassExportaClienteTXT in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassExportaClienteTXT.pas',
  UManBorderoRecebimento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManBorderoRecebimento.pas' {FrmManBorderoRecebimento},
  UManImpressorasSistema in '..\..\..\Global\Source\View\Mov\UManImpressorasSistema.pas' {frmManImpressorasSistema},
  UManExportaClienteTXT in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManExportaClienteTXT.pas' {FrmManExportaClienteTXT},
  UDMExportaClienteTXT in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMExportaClienteTXT.pas' {DMExportaClienteTXT: TDataModule},
  UManBorderoRecebimentoTroco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManBorderoRecebimentoTroco.pas' {FrmManBorderoRecTroco},
  UManBorderoRecSelecionarRec in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManBorderoRecSelecionarRec.pas' {FrmManBorderoRecSelecionarRec},
  UManRecebimento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManRecebimento.pas' {FrmManRecebimento},
  UManFormaPagto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManFormaPagto.pas' {FrmManFormaPagto},
  UDMPlanoContas in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMPlanoContas.pas' {DmPlanoContas: TDataModule},
  UClassPlanoContas in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassPlanoContas.pas',
  UManPlanoContas in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManPlanoContas.pas' {FrmManPlanoContas},
  UManChequeRecebido in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManChequeRecebido.pas' {FrmManChequeRecebido},
  UManBanco in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManBanco.pas' {FrmManBanco},
  UManMovimentoContaBancaria in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManMovimentoContaBancaria.pas' {FrmManMovimentoContaBancaria},
  UClassPedidoVenda in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassPedidoVenda.pas',
  UDMPedidoVenda in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMPedidoVenda.pas' {DMPedidoVenda: TDataModule},
  UClassNaturezaOperacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassNaturezaOperacao.pas',
  UDMNaturezaOperacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMNaturezaOperacao.pas' {DMNaturezaOperacao: TDataModule},
  UClassNotaFiscalEmitida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassNotaFiscalEmitida.pas',
  UDMNotaFiscalEmitida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMNotaFiscalEmitida.pas' {DMNotaFiscalEmitida: TDataModule},
  UDMNFCe in '..\..\..\Global\Source\Model\UDMNFCe.pas' {DMNFCe: TDataModule},
  ufrmStatus in '..\..\..\Global\Source\View\ufrmStatus.pas' {frmStatus},
  UDMNCMTributoMsg in '..\..\..\Global\Source\Model\UDMNCMTributoMsg.pas' {DMNCMTributoMsg: TDataModule},
  UDMNCMGrupo in '..\..\..\Global\Source\Model\UDMNCMGrupo.pas' {DMNCMGrupo: TDataModule},
  UAvisoCertificado in '..\..\..\Global\Source\View\UAvisoCertificado.pas' {FrmAvisoCertificado},
  UDMNcm in '..\..\..\Global\Source\Model\UDMNcm.pas' {DMNCM: TDataModule},
  UCadNCM in '..\..\..\Global\Source\View\Cad\UCadNCM.pas' {FrmCadNCM},
  UManNCM in '..\..\..\Global\Source\View\Cad\UManNCM.pas' {FrmManNCM},
  UManImportarTabIBPT in '..\..\..\Global\Source\View\Cad\UManImportarTabIBPT.pas' {frmManImportarTabIBPT},
  UMovNCMUsados in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Mov\UMovNCMUsados.pas' {frmMovNCMUsados},
  UManAlteracaoNCM in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Mov\UManAlteracaoNCM.pas' {frmManAlteracaoNCM},
  UFrmNFCeLiberaAcao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UFrmNFCeLiberaAcao.pas' {FrmNFCeLiberaAcao},
  UClassOrcamento in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Controller\UClassOrcamento.pas',
  UTecladoTouch in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Mov\UTecladoTouch.pas' {FrmTecladoTouch},
  UFrmManAlteraStatusDelivery in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Mov\UFrmManAlteraStatusDelivery.pas' {frmManAlteraStatusDelivery},
  UFrmOrcamentoLiberaAcao in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Mov\UFrmOrcamentoLiberaAcao.pas' {FrmOrcamentoLiberaAcao},
  UFrmProdutoNaoCadastrado in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Mov\UFrmProdutoNaoCadastrado.pas' {FrmProdutoNaoCadastrado},
  UDMConferePedidoTablet in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMConferePedidoTablet.pas' {DMConferePedidoTablet: TDataModule},
  UManNotaFiscalEmitida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalEmitida.pas' {FrmManNotaFiscalEmitida},
  UManNotaFiscalEmitidaEmail in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalEmitidaEmail.pas' {FrmManNotaFiscalEmitidaEmail},
  UManNotaFiscalEmitidaItem in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalEmitidaItem.pas' {FrmManNotaFiscalEmitidaItem},
  UManNotaFiscalInutilizada in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalInutilizada.pas' {FrmManNotaFiscalInutilizada},
  UManTransportador in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManTransportador.pas' {frmManTransportador},
  UManProdGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdGrupo.pas' {FrmManProdGrupo},
  UClassCFOP in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassCFOP.pas',
  UDMCfop in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCfop.pas' {DMCFOP: TDataModule},
  UManProdutoChassi in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManProdutoChassi.pas' {FrmManProdutoChassi},
  UManProdutoSelecionar in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManProdutoSelecionar.pas' {FrmManProdutoSelecionar},
  UDMProdModoPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Model\UDMProdModoPreparo.pas' {DMProdModoPreparo: TDataModule},
  UClassProdModoPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Controller\UClassProdModoPreparo.pas',
  UDMModoPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Model\UDMModoPreparo.pas' {DMModoPreparo: TDataModule},
  UClassModoPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Controller\UClassModoPreparo.pas',
  UManProdModoPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManProdModoPreparo.pas' {frmManProdModoPreparo},
  UManModoPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManModoPreparo.pas' {frmManModoPreparo},
  UManProdCor in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdCor.pas' {FrmManProdCor},
  UManProdutoUnidade in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdutoUnidade.pas' {FrmManProdutoUnidade},
  UManProdutoComposicao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdutoComposicao.pas' {FrmManProdutoComposicao},
  UManProdutoGrade in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdutoGrade.pas' {FrmManProdutoGrade},
  UManGrade in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManGrade.pas' {FrmManGrade},
  UManProdutoPromocao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdutoPromocao.pas' {FrmManProdutoPromocao},
  UDMProdutoComb in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMProdutoComb.pas' {DMProdutoComb: TDataModule},
  UManNCMGrupo in '..\..\..\Global\Source\View\Cad\UManNCMGrupo.pas' {FrmManNCMGrupo},
  UClassCEST in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassCEST.pas',
  UManCEST in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManCEST.pas' {FrmManCest},
  UClassExportaProdutoTXT in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassExportaProdutoTXT.pas',
  UDMExportaProdutoTXT in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMExportaProdutoTXT.pas' {DMExportaProdutoTXT: TDataModule},
  UManExportaProdutoTXT in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManExportaProdutoTXT.pas' {FrmManExportaProdutoTXT},
  UManNCMTributos in '..\..\..\Global\Source\View\Cad\UManNCMTributos.pas' {FrmManNCMTributo},
  UClassCFOPGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassCFOPGrupo.pas',
  UDMCfopGrupo in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCfopGrupo.pas' {DMCfopGrupo: TDataModule},
  UManNCMTributoMsg in '..\..\..\Global\Source\View\Cad\UManNCMTributoMsg.pas' {FrmManNCMTributoMsg},
  UManNCMCalcMVA in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNCMCalcMVA.pas' {FrmManNCMCalcMVA},
  UClassEstado in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassEstado.pas',
  UDMEstado in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMEstado.pas' {DMEstado: TDataModule},
  UManEstado in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManEstado.pas' {frmManEstado},
  UDMCest in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCest.pas' {DMCEST: TDataModule},
  UDMCST in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCST.pas' {DMCST: TDataModule},
  UDMGrupoTributacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMGrupoTributacao.pas' {DMGrupoTributacao: TDataModule},
  UClassGrupoTributacao in '..\..\..\Global\Source\Controller\UClassGrupoTributacao.pas',
  UClassNotaFiscalRecebida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassNotaFiscalRecebida.pas',
  UDMNotaFiscalRecebida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMNotaFiscalRecebida.pas' {DMNotaFiscalRecebida: TDataModule},
  UClassPagamento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassPagamento.pas',
  UDMPagamento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMPagamento.pas' {DMPagamento: TDataModule},
  UClassSeguradora in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassSeguradora.pas',
  UDMSeguradora in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMSeguradora.pas' {DMSeguradora: TDataModule},
  UClassConhecimentoTransp in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassConhecimentoTransp.pas',
  UDMConhecimentoTransporte in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMConhecimentoTransporte.pas' {DMConhecimentoTransp: TDataModule},
  UClassConhecimentoTranspPessoa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassConhecimentoTranspPessoa.pas',
  UDMConhecimentoTranspPessoa in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMConhecimentoTranspPessoa.pas' {DMConhecimentoTranspPessoa: TDataModule},
  UClassIntermediador in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassIntermediador.pas',
  UDMIntermediador in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMIntermediador.pas' {DMIntermediador: TDataModule},
  UDMCTe in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMCTe.pas' {DMCTe: TDataModule},
  UClassCTE in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassCTE.pas',
  UManNotaFiscalRecebida in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalRecebida.pas' {FrmManNotaFiscalRecebida},
  UManNotaFiscalRecebidaCusto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalRecebidaCusto.pas' {FrmManNotaFiscalRecebidaCusto},
  UManNotaFiscalRecebidaImpCTe in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalRecebidaImpCTe.pas' {FrmManNotaFiscalRecebidaImpCTe},
  UManNotaFiscalRecebidaImportarXML in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalRecebidaImportarXML.pas' {FrmManNotaFiscalRecebidaImportarXML},
  UManNotaFiscalRecebidaItem in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalRecebidaItem.pas' {FrmManNotaFiscalRecebidaItem},
  UManNotaFiscalRecebidaListarXMLs in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManNotaFiscalRecebidaListarXMLs.pas' {FrmManNotaRecebidaListaXMLs},
  UCadProduto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UCadProduto.pas' {FrmCadProduto},
  UFtrProduto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UFtrProduto.pas' {FrmFtrProduto},
  UManProdutoAlterarVarios in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdutoAlterarVarios.pas' {FrmManPodutoAlterarVarios},
  UManProdutoAlterar in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdutoAlterar.pas' {FrmManProdutoAlterar},
  UClassProdutoTributacao in '..\..\..\Global\Source\Controller\UClassProdutoTributacao.pas',
  UClassMsgFiscal in '..\..\..\Global\Source\Controller\UClassMsgFiscal.pas',
  UDMMsgFiscal in '..\..\..\Global\Source\Model\UDMMsgFiscal.pas' {DMMsgFiscal: TDataModule},
  UClassProdutoComb in '..\..\..\Global\Source\Controller\UClassProdutoComb.pas',
  UClassProdutoMed in '..\..\..\Global\Source\Controller\UClassProdutoMed.pas',
  UDMProdutoMed in '..\..\..\Global\Source\Model\UDMProdutoMed.pas' {DMProdutoMed: TDataModule},
  UClassProdutoServico in '..\..\..\Global\Source\Controller\UClassProdutoServico.pas',
  UDMGTIN in '..\..\..\Global\Source\Model\UDMGTIN.pas' {DMGTIN: TDataModule},
  UClassGTIN in '..\..\..\Global\Source\Controller\UClassGTIN.pas',
  UManAcertarEstoque in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManAcertarEstoque.pas' {FrmManAcertarEstoque},
  UManAcertoEstoque in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManAcertoEstoque.pas' {FrmManAcertoEstoque},
  UClassNotaFiscalImportarXML in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassNotaFiscalImportarXML.pas',
  UDMNotaFiscalImportarXML in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMNotaFiscalImportarXML.pas' {DMNotaFiscalImportarXML: TDataModule},
  UManProdXMLImportacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManProdXMLImportacao.pas' {frmManProdXMLImportacao},
  UManPagamento in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManPagamento.pas' {FrmManPagamento},
  UManPedidoCompra in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManPedidoCompra.pas' {FrmManPedidoCompra},
  UDMPedidoCompra in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Model\UDMPedidoCompra.pas' {DMPedidoCompra: TDataModule},
  UClassPedidoCompra in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\Controller\UClassPedidoCompra.pas',
  UManPedidoCompraSelProdutos in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManPedidoCompraSelProdutos.pas' {FrmManPedidoCompraSelProdutos},
  UManPedidoCompraItem in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManPedidoCompraItem.pas' {FrmManPedidoCompraItem},
  UManPedidoCompraImportarProdutos in 'View\Mov\UManPedidoCompraImportarProdutos.pas' {FrmManPedidoCompraImportarProdutos},
  UManProdPrecoLicitacao in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Cad\UManProdPrecoLicitacao.pas' {FrmManProdPrecoLicitacao},
  UManPedidoCompraImportarProdutos in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManPedidoCompraImportarProdutos.pas' {FrmManPedidoCompraImportarProdutos},
  UManPedidoCompraCusto in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManPedidoCompraCusto.pas' {frmManPedidoCompraCusto},
  UManSetorMov in '..\..\..\RepositoryAJ\trunk\Distribuidora\Source\View\Mov\UManSetorMov.pas' {frmManSetorMov},
  UDMLocalPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Model\UDMLocalPreparo.pas' {DMLocalPrepraro: TDataModule},
  UClassLocalPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Controller\UClassLocalPreparo.pas',
  UManLocalPreparo in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManLocalPreparo.pas' {FrmManLocalPreparo},
  UBuscarFotosWeb in '..\..\..\Global\Source\View\UBuscarFotosWeb.pas' {FrmBuscarFotosWeb},
  UManProdutoComplemento in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManProdutoComplemento.pas' {FrmManProdutoComplemento},
  UClassComplemento in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Controller\UClassComplemento.pas',
  UDMComplemento in '..\..\..\RepositoryAJ\trunk\Comercial\Source\Model\UDMComplemento.pas' {DMComplemento: TDataModule},
  UManComplemento in '..\..\..\RepositoryAJ\trunk\Comercial\Source\View\Cad\UManComplemento.pas' {FrmManComplemento},
  UManNFCe in '..\..\..\Global\Source\View\Mov\UManNFCe.pas' {frmManNFCe},


  UClassRegistroUtilizado in '..\..\..\Global\Source\Controller\UClassRegistroUtilizado.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMFormulario, DMFormulario);
  Application.CreateForm(TDMRegistroUtilizado, DMRegistroUtilizado);
  Application.CreateForm(TDMAuditoria, DMAuditoria);
  Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
  Application.CreateForm(TDMAuditoria, DMAuditoria);
  Application.CreateForm(TDMLicencas, DMLicencas);
  Application.CreateForm(TDMPais, DMPais);
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMControleVersao, DMControleVersao);
  Application.CreateForm(TDMImendesNovo, DMImendesNovo);
  Application.CreateForm(TDMUsuario, DMUsuario);
  Application.CreateForm(TDMEmpresa, DMEmpresa);
  Application.CreateForm(TDMGeradorRelatorios, DMGeradorRelatorios);
  Application.CreateForm(TDMGeradorSQL, DMGeradorSQL);
  Application.CreateForm(TDMImpressora, DMImpressora);
  Application.CreateForm(TDMImpressoes, DMImpressoes);
  Application.CreateForm(TDMProdMarca, DMProdMarca);
  Application.CreateForm(TDMAssuntoEmail, DMAssuntoEmail);
  Application.CreateForm(TDMProduto, DMProduto);
  Application.CreateForm(TDMProdGrupo, DMProdGrupo);
  Application.CreateForm(TDMProdSubGrupo, DMProdSubGrupo);
  Application.CreateForm(TDMProdLigacao, DMProdLigacao);
  Application.CreateForm(TDMProdCor, DMProdCor);
  Application.CreateForm(TDMUnidadeMedida, DMUnidadeMedida);
  Application.CreateForm(TDMGrade, DMGrade);
  Application.CreateForm(TDMCliente, DMCliente);
  Application.CreateForm(TDMCaixa, DMCaixa);
  Application.CreateForm(TDMBorderoRecebimento, DMBorderoRecebimento);
  Application.CreateForm(TDMRecebimento, DMRecebimento);
  Application.CreateForm(TDMContaBancaria, DMContaBancaria);
  Application.CreateForm(TDMMovimentoConta, DMMovimentoConta);
  Application.CreateForm(TUDMBoleto, UDMBoleto);
  Application.CreateForm(TDMAgencia, DMAgencia);
  Application.CreateForm(TDMBanco, DMBanco);
  Application.CreateForm(TDMFornecedor, DMFornecedor);
  Application.CreateForm(TDMMovimentoCaixa, DMMovimentoCaixa);
  Application.CreateForm(TDMFormaPagto, DMFormaPagto);
  Application.CreateForm(TDMGerenciamento, DMGerenciamento);
  Application.CreateForm(TDMChequeRecebido, DMChequeRecebido);
  Application.CreateForm(TDMFechamentoCaixa, DMFechamentoCaixa);
  Application.CreateForm(TDMECF, DMECF);
  Application.CreateForm(TDMOrcamento, DMOrcamento);
  Application.CreateForm(TDMAcertoEstoque, DMAcertoEstoque);
  Application.CreateForm(TUDMGondola, UDMGondola);
  Application.CreateForm(TDMGondola, DMGondola);
  Application.CreateForm(TDMSetorMov, DMSetorMov);
  Application.CreateForm(TDMSequencia, DMSequencia);
  Application.CreateForm(TDMSenhaLiberacao, DMSenhaLiberacao);
  Application.CreateForm(TDMVendedor, DMVendedor);
  Application.CreateForm(TDMTransportador, DMTransportador);
  Application.CreateForm(TDMEndereco, DMEndereco);
  Application.CreateForm(TDMContato, DMContato);
  Application.CreateForm(TDMCFOP, DMCFOP);
  Application.CreateForm(TDMConferePedidoTablet, DMConferePedidoTablet);
  Application.CreateForm(TDMNCM, DMNCM);
  Application.CreateForm(TDMNCMGrupo, DMNCMGrupo);
  Application.CreateForm(TDMNCMTributoMsg, DMNCMTributoMsg);
  Application.CreateForm(TDMNFCe, DMNFCe);
  Application.CreateForm(TDMNotaFiscalEmitida, DMNotaFiscalEmitida);
  Application.CreateForm(TDMNaturezaOperacao, DMNaturezaOperacao);
  Application.CreateForm(TDMPedidoVenda, DMPedidoVenda);
  Application.CreateForm(TDMExportaClienteTXT, DMExportaClienteTXT);
  Application.CreateForm(TDmPlanoContas, DmPlanoContas);
  Application.CreateForm(TDMRegiao, DMRegiao);
  Application.CreateForm(TDMTabelaPreco, DMTabelaPreco);
  Application.CreateForm(TDMClienteGrupo, DMClienteGrupo);
  Application.CreateForm(TDMClienteRede, DMClienteRede);
  Application.CreateForm(TDMNotaFiscalRecebida, DMNotaFiscalRecebida);
  Application.CreateForm(TDMGrupoTributacao, DMGrupoTributacao);
  Application.CreateForm(TDMCST, DMCST);
  Application.CreateForm(TDMCEST, DMCEST);
  Application.CreateForm(TDMEstado, DMEstado);
  Application.CreateForm(TDMCfopGrupo, DMCfopGrupo);
  Application.CreateForm(TDMExportaProdutoTXT, DMExportaProdutoTXT);
  Application.CreateForm(TDMProdutoComb, DMProdutoComb);
  Application.CreateForm(TDMModoPreparo, DMModoPreparo);
  Application.CreateForm(TDMProdModoPreparo, DMProdModoPreparo);
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.Run;
end.
