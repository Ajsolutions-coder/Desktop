program ParmaHotel;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  Windows,
  UManPadrao in '..\..\Global\Source\View\UManPadrao.pas' {FrmManPadrao},
  UMovPadrao in '..\..\Global\Source\View\UMovPadrao.pas' {FrmMovPadrao},
  UDMCidade in '..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  UDMEmpresa in '..\..\Global\Source\Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UDMFormulario in '..\..\Global\Source\Model\UDMFormulario.pas' {DMFormulario: TDataModule},
  UDMUsuario in '..\..\Global\Source\Model\UDMUsuario.pas' {DMUsuario: TDataModule},
  UDMUsuPerfil in '..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  UClassEmpresa in '..\..\Global\Source\Controller\UClassEmpresa.pas',
  UClassFormulario in '..\..\Global\Source\Controller\UClassFormulario.pas',
  UClassLogin in '..\..\Global\Source\Controller\UClassLogin.pas',
  UClassUsuario in '..\..\Global\Source\Controller\UClassUsuario.pas',
  UClassUsuPerfil in '..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UCadCidade in '..\..\Global\Source\View\UCadCidade.pas' {FrmCadCidade},
  UCadEmpresa in '..\..\Global\Source\View\UCadEmpresa.pas' {FrmCadEmpresa},
  UCadUsuario in '..\..\Global\Source\View\UCadUsuario.pas' {FrmCadUsuario},
  UCadUsuPerfil in '..\..\Global\Source\View\UCadUsuPerfil.pas' {FrmCadUsuPerfil},
  UConfFormulario in '..\..\Global\Source\View\UConfFormulario.pas' {FrmConfFormulario},
  UManEmpresa in '..\..\Global\Source\View\UManEmpresa.pas' {FrmManEmpresa},
  UManUsuario in '..\..\Global\Source\View\UManUsuario.pas' {FrmManUsuario},
  UManUsuEscolherForm in '..\..\Global\Source\View\UManUsuEscolherForm.pas' {FrmManUsuEscolherForm},
  UManUsuPerfil in '..\..\Global\Source\View\UManUsuPerfil.pas' {FrmManUsuPerfil},
  UManUsuPerfilEscolherForm in '..\..\Global\Source\View\UManUsuPerfilEscolherForm.pas' {FrmManUsuPerfilEscolherForm},
  UManUsuPermissoes in '..\..\Global\Source\View\UManUsuPermissoes.pas' {FrmManUsuPermissoes},
  UntPesquisar in '..\..\Global\Source\View\UntPesquisar.pas' {FrmPesquisar},
  UPrincipal in 'View\UPrincipal.pas' {FrmPrincipal},
  GifImage in '..\..\Global\Source\Controller\GifImage.pas',
  Vcl.Themes,
  Vcl.Styles,
  UClassRegistroUtilizado in '..\..\Global\Source\Controller\UClassRegistroUtilizado.pas',
  UDMRegistroUtilizado in '..\..\Global\Source\Model\UDMRegistroUtilizado.pas' {DMRegistroUtilizado: TDataModule},
  UDMGrafico in '..\..\Global\Source\Model\UDMGrafico.pas' {DMGrafico: TDataModule},
  UClassGrafico in '..\..\Global\Source\Controller\UClassGrafico.pas',
  UManGrafico in '..\..\Global\Source\View\UManGrafico.pas' {frmManGrafico},
  UBemVindo in 'View\UBemVindo.pas' {FrmBemVindo},
  UConfEstacao in '..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  ULogin in 'View\ULogin.pas' {FrmLogin},
  UClassPais in '..\..\Global\Source\Controller\UClassPais.pas',
  UDMPais in '..\..\Global\Source\Model\UDMPais.pas' {DMPais: TDataModule},
  UDMLicencas in '..\..\Global\Source\Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UClassLicencas in '..\..\Global\Source\Controller\UClassLicencas.pas',
  UCadLicencas in '..\..\Global\Source\View\UCadLicencas.pas' {FrmCadLicencas},
  UManLicenca in '..\..\Global\Source\View\UManLicenca.pas' {FrmManLicenca},
  UManLicencaAlterar in '..\..\Global\Source\View\UManLicencaAlterar.pas' {FrmManLicencaAlterar},
  UPesquisarImpressoras in '..\..\Global\Source\View\UPesquisarImpressoras.pas' {FrmPesquisarImpressoras},
  UClassGlobal in '..\..\Global\Source\Controller\UClassGlobal.pas',
  UClassCidade in '..\..\Global\Source\Controller\UClassCidade.pas',
  UCadPadrao in '..\..\Global\Source\View\UCadPadrao.pas' {FrmCadPadrao},
  UManCidade in '..\..\Global\Source\View\UManCidade.pas' {FrmManCidade},
  UManRegiao in '..\..\Global\Source\View\UManRegiao.pas' {frmManRegiao},
  UManRegistroUtilizado in '..\..\Global\Source\View\UManRegistroUtilizado.pas' {FrmManRegistroUtilizado},
  UCadRegiao in '..\..\Global\Source\View\UCadRegiao.pas' {frmCadRegiao},
  UCadEstado in '..\..\Global\Source\View\UCadEstado.pas' {frmCadEstado},
  UDMEstado in '..\..\Global\Source\Model\UDMEstado.pas' {DMEstado: TDataModule},
  UManEstado in '..\..\Global\Source\View\UManEstado.pas' {frmManEstado},
  UManSolicitaLicenca in '..\..\Global\Source\View\UManSolicitaLicenca.pas' {FrmManSolicitaLicenca},
  UClassAtivacao in '..\..\Global\Source\Controller\UClassAtivacao.pas',
  UClassAuditoria in '..\..\Global\Source\Controller\UClassAuditoria.pas',
  UDMAuditoria in '..\..\Global\Source\Model\UDMAuditoria.pas' {DMAuditoria: TDataModule},
  UMovAuditoria in '..\..\Global\Source\View\UMovAuditoria.pas' {FrmMovAuditoria},
  UFtrAuditoria in '..\..\Global\Source\View\UFtrAuditoria.pas' {FrmFtrAuditoria},
  UManAuditoria in '..\..\Global\Source\View\UManAuditoria.pas' {FrmManAuditoria},
  UClassEstado in '..\..\Global\Source\Controller\UClassEstado.pas',
  UDMTipoApto in 'Model\UDMTipoApto.pas' {DMTipoApto: TDataModule},
  UClassTipoApto in 'Controller\UClassTipoApto.pas',
  UManTipoApto in 'View\Cad\UManTipoApto.pas' {frmManTipoApto},
  UClassApto in 'Controller\UClassApto.pas',
  UDMApto in 'Model\UDMApto.pas' {DMApto: TDataModule},
  UCadApto in 'View\Cad\UCadApto.pas' {frmCadApto},
  UManApto in 'View\Cad\UManApto.pas' {frmManApto},
  UCadCliente in 'View\Cad\UCadCliente.pas' {FrmCadCliente},
  UManCliente in 'View\Cad\UManCliente.pas' {FrmManCliente},
  UManConsultaCNPJ in '..\..\Global\Source\View\UManConsultaCNPJ.pas' {FrmManConsultaCNPJ},
  UManConsultaCPF in '..\..\Global\Source\View\UManConsultaCPF.pas' {FrmManConsultaCPF},
  UFtrCliente in 'View\Cad\UFtrCliente.pas' {frmFtrCliente},
  UClassProdGrupo in 'Controller\UClassProdGrupo.pas',
  UClassProdSubGrupo in 'Controller\UClassProdSubGrupo.pas',
  UClassProduto in 'Controller\UClassProduto.pas',
  UDMProdGrupo in 'Model\UDMProdGrupo.pas' {DMProdGrupo: TDataModule},
  UDMProdSubGrupo in 'Model\UDMProdSubGrupo.pas' {DMProdSubGrupo: TDataModule},
  UDMProduto in 'Model\UDMProduto.pas' {DMProduto: TDataModule},
  UCadProdGrupo in 'View\Cad\UCadProdGrupo.pas' {FrmCadProdGrupo},
  UCadProdSubGrupo in 'View\Cad\UCadProdSubGrupo.pas' {FrmCadProdSubGrupo},
  UCadProduto in 'View\Cad\UCadProduto.pas' {FrmCadProduto},
  UManProdGrupo in 'View\Cad\UManProdGrupo.pas' {FrmManProdGrupo},
  UManProdSubGrupo in 'View\Cad\UManProdSubGrupo.pas',
  UManProduto in 'View\Cad\UManProduto.pas' {FrmManProduto},
  UFtrProduto in 'View\Cad\UFtrProduto.pas' {FrmFtrProduto},
  UDMProdLigacao in 'Model\UDMProdLigacao.pas' {DMProdLigacao: TDataModule},
  UCadProdLigacao in 'View\Cad\UCadProdLigacao.pas' {FrmCadProdLigacao},
  UManProdLigacao in 'View\Cad\UManProdLigacao.pas' {FrmManProdLigacao},
  UClassProdLigacao in 'Controller\UClassProdLigacao.pas',
  UMovHospedagem in 'View\Mov\UMovHospedagem.pas' {FrmMovHospedagem},
  UManHospedagem in 'View\Mov\UManHospedagem.pas' {FrmManHospedagem},
  UClassHospedagem in 'Controller\UClassHospedagem.pas',
  UManHospedes in 'View\Mov\UManHospedes.pas' {FrmManHospedes},
  UManHospedagemProduto in 'View\Mov\UManHospedagemProduto.pas' {FrmManHospedagemProduto},
  UFrmPesquisarProduto in 'View\Cad\UFrmPesquisarProduto.pas' {FrmPesquisarProdutos},
  UDMConvenio in 'Model\UDMConvenio.pas' {DMConvenio: TDataModule},
  UClassConvenio in 'Controller\UClassConvenio.pas',
  UCadConvenio in 'View\Cad\UCadConvenio.pas' {frmCadConvenio},
  UManConvenio in 'View\Cad\UManConvenio.pas' {frmManConvenio},
  UFtrHospedagem in 'View\Cad\UFtrHospedagem.pas' {frmFtrHospedagem},
  UFtrBorderoRecebimento in 'View\Mov\UFtrBorderoRecebimento.pas' {FrmFtrBorderoRecebimento},
  UFtrRecebimento in 'View\Mov\UFtrRecebimento.pas' {FrmFtrRecebimento},
  UManBorderoRecebimento in 'View\Mov\UManBorderoRecebimento.pas' {FrmManBorderoRecebimento},
  UManBorderoRecebimentoConf in 'View\Mov\UManBorderoRecebimentoConf.pas' {frmManBorderoRecebimentoConf},
  UManBorderoRecSelecionarRec in 'View\Mov\UManBorderoRecSelecionarRec.pas' {FrmManBorderoRecSelecionarRec},
  UManChequeRecebido in 'View\Mov\UManChequeRecebido.pas' {FrmManChequeRecebido},
  UManChequeRecebidoSelecionar in 'View\Mov\UManChequeRecebidoSelecionar.pas' {FrmManChequeRecebidoSelecionar},
  UManMovimentoConta in 'View\Mov\UManMovimentoConta.pas' {FrmManMovimentoConta},
  UManRecebimento in 'View\Mov\UManRecebimento.pas' {FrmManRecebimento},
  UMovBorderoRecebimento in 'View\Mov\UMovBorderoRecebimento.pas' {FrmMovBorderoRecebimento},
  UMovRecebimento in 'View\Mov\UMovRecebimento.pas' {FrmMovRecebimento},
  UDMBorderoNegociacao in 'Model\UDMBorderoNegociacao.pas' {DMBorderoNegociacao: TDataModule},
  UDMBorderoPagamento in 'Model\UDMBorderoPagamento.pas' {DMBorderoPagamento: TDataModule},
  UDMBorderoRecebimento in 'Model\UDMBorderoRecebimento.pas' {DMBorderoRecebimento: TDataModule},
  UDMCaixa in 'Model\UDMCaixa.pas' {DMCaixa: TDataModule},
  UDMChequeEmitido in 'Model\UDMChequeEmitido.pas' {DMChequeEmitido: TDataModule},
  UDMChequeRecebido in 'Model\UDMChequeRecebido.pas' {DMChequeRecebido: TDataModule},
  UDMContaBancaria in 'Model\UDMContaBancaria.pas' {DMContaBancaria: TDataModule},
  UDMFormaPagto in 'Model\UDMFormaPagto.pas' {DMFormaPagto: TDataModule},
  UDMMovimentoCaixa in 'Model\UDMMovimentoCaixa.pas' {DMMovimentoCaixa: TDataModule},
  UDMMovimentoConta in 'Model\UDMMovimentoConta.pas' {DMMovimentoConta: TDataModule},
  UDMPlanoContas in 'Model\UDMPlanoContas.pas' {DmPlanoContas: TDataModule},
  UDMRecebimento in 'Model\UDMRecebimento.pas' {DMRecebimento: TDataModule},
  UCadFormaPagto in 'View\Cad\UCadFormaPagto.pas' {FrmCadFormaPagto},
  UManFormaPagto in 'View\Cad\UManFormaPagto.pas' {FrmManFormaPagto},
  UManMovimentoContaBancaria in 'View\Cad\UManMovimentoContaBancaria.pas' {FrmManMovimentoContaBancaria},
  UManPlanoContas in 'View\Cad\UManPlanoContas.pas' {FrmManPlanoContas},
  UClassAgencia in 'Controller\UClassAgencia.pas',
  UClassBanco in 'Controller\UClassBanco.pas',
  UClassBorderoNegociacao in 'Controller\UClassBorderoNegociacao.pas',
  UClassBorderoRecebimento in 'Controller\UClassBorderoRecebimento.pas',
  UClassCaixa in 'Controller\UClassCaixa.pas',
  UClassChequeEmitido in 'Controller\UClassChequeEmitido.pas',
  UClassChequeRecebido in 'Controller\UClassChequeRecebido.pas',
  UClassContaBancaria in 'Controller\UClassContaBancaria.pas',
  UClassMovimentoCaixa in 'Controller\UClassMovimentoCaixa.pas',
  UClassMovimentoConta in 'Controller\UClassMovimentoConta.pas',
  UClassPlanoContas in 'Controller\UClassPlanoContas.pas',
  UDMBanco in 'Model\UDMBanco.pas' {DMBanco: TDataModule},
  UDMAgencia in 'Model\UDMAgencia.pas' {DMAgencia: TDataModule},
  UCadTipoApto in 'View\Cad\UCadTipoApto.pas' {frmCadTipoApto},
  UManBanco in 'View\Cad\UManBanco.pas' {FrmManBanco},
  UMovFechamentoCxFin in 'View\Mov\UMovFechamentoCxFin.pas' {FrmMovFechamentoCxFin},
  UManTrocaApto in 'View\Cad\UManTrocaApto.pas' {frmManTrocaApto},
  UMovMovimentoCaixa in 'View\Mov\UMovMovimentoCaixa.pas' {FrmMovMovimentoCaixa},
  UCadCaixa in 'View\Cad\UCadCaixa.pas' {frmCadCaixa},
  UFtrMovimentoCaixa in 'View\Mov\UFtrMovimentoCaixa.pas' {FrmFtrMovimentoCaixa},
  UManMovimentoCaixa in 'View\Mov\UManMovimentoCaixa.pas' {FrmManMovimentoCaixa},
  UManFechamentoCxFin in 'View\Mov\UManFechamentoCxFin.pas' {FrmManFechamentoCxFin},
  UDMFechamentoCxFin in 'Model\UDMFechamentoCxFin.pas' {DMFechamentoCxFin: TDataModule},
  UClassFechamentoCxFin in 'Controller\UClassFechamentoCxFin.pas',
  UFtrFechamentoCxFin in 'View\Mov\UFtrFechamentoCxFin.pas' {FrmFtrFechamentoCxFin},
  UManCaixa in 'View\Cad\UManCaixa.pas' {frmManCaixa},
  UDMBorderoDeposito in 'Model\UDMBorderoDeposito.pas' {DMBorderoDeposito: TDataModule},
  UDMBorderoCompCartao in 'Model\UDMBorderoCompCartao.pas' {DMBorderoCompCartao: TDataModule},
  UClassBorderoCompensarCartao in 'Controller\UClassBorderoCompensarCartao.pas',
  UClassBorderoDeposito in 'Controller\UClassBorderoDeposito.pas',
  UFtrBorderoCompensarCartao in 'View\Mov\UFtrBorderoCompensarCartao.pas' {FrmFtrBorderoCompCartao},
  UFtrBorderoDeposito in 'View\Mov\UFtrBorderoDeposito.pas' {FrmFtrBorderoDeposito},
  UManBorderoCompensarCartao in 'View\Mov\UManBorderoCompensarCartao.pas' {FrmManBorderoCompCartao},
  UManBorderoCompensarCartaoSelecionarRec in 'View\Mov\UManBorderoCompensarCartaoSelecionarRec.pas' {FrmManBorderoCCSelRec},
  UManBorderoDeposito in 'View\Mov\UManBorderoDeposito.pas' {FrmManBorderoDeposito},
  UMovBorderoCompensarCartao in 'View\Mov\UMovBorderoCompensarCartao.pas' {FrmMovBorderoCompensarCartao},
  UMovBorderoDeposito in 'View\Mov\UMovBorderoDeposito.pas' {FrmMovBorderoDeposito},
  UManConsultaChequeCMC7 in 'View\Mov\UManConsultaChequeCMC7.pas' {frmManConsultaChequeCMC7},
  UCadContaBancaria in 'View\Cad\UCadContaBancaria.pas' {FrmCadContaBancaria},
  UManContaBancaria in 'View\Cad\UManContaBancaria.pas' {FrmManContaBancaria},
  UManAgencia in 'View\Cad\UManAgencia.pas' {FrmManAgencia},
  UCadAgencia in 'View\Cad\UCadAgencia.pas' {FrmCadAgencia},
  UCadBanco in 'View\Cad\UCadBanco.pas' {FrmCadBanco},
  UManHospedagemPrazo in 'View\Cad\UManHospedagemPrazo.pas' {FrmManHospedagemPrazo},
  UManHospedagemConf in 'View\Mov\UManHospedagemConf.pas' {FrmManHospedagemConf},
  UMovHospedagemPeriodo in 'View\Mov\UMovHospedagemPeriodo.pas' {FrmMovHospedagemPeriodo},
  URelPadrao in '..\..\Global\Source\View\URelPadrao.pas' {FrmRelPadrao},
  URelListagemReserva in 'View\Rel\URelListagemReserva.pas' {frmRelListagemReserva},
  UFtrChequeRecebido in 'View\Mov\UFtrChequeRecebido.pas' {FrmFtrChequeRecebido},
  UMovChequeRecebido in 'View\Mov\UMovChequeRecebido.pas' {FrmMovChequeRecebido},
  UCadPlanoContas in 'View\Cad\UCadPlanoContas.pas' {FrmCadPlanoContas},
  UDMFornecedor in 'Model\UDMFornecedor.pas' {DMFornecedor: TDataModule},
  UCadFornecedor in 'View\Cad\UCadFornecedor.pas' {FrmCadFornecedor},
  UManFornecedor in 'View\Cad\UManFornecedor.pas' {FrmManFornecedor},
  UDMPagamento in 'Model\UDMPagamento.pas' {DMPagamento: TDataModule},
  UClassPagamento in 'Controller\UClassPagamento.pas',
  UFtrPagamento in 'View\Mov\UFtrPagamento.pas' {FrmFtrPagamento},
  UMovPagamento in 'View\Mov\UMovPagamento.pas' {FrmMovPagamento},
  UManPagamento in 'View\Mov\UManPagamento.pas' {FrmManPagamento},
  UClassBorderoPagamento in 'Controller\UClassBorderoPagamento.pas',
  UManBorderoPagSelecionarPag in 'View\Mov\UManBorderoPagSelecionarPag.pas' {FrmManBorderoPagSelecionarPag},
  UFtrBorderoPagamento in 'View\Mov\UFtrBorderoPagamento.pas' {FrmFtrBorderoPagamento},
  UMovBorderoPagamento in 'View\Mov\UMovBorderoPagamento.pas' {FrmMovBorderoPagamento},
  UFtrFornecedor in 'View\Cad\UFtrFornecedor.pas' {frmFtrFornecedor},
  UFtrChequeEmitido in 'View\Mov\UFtrChequeEmitido.pas' {FrmFtrChequeEmitido},
  UManChequeEmitido in 'View\Mov\UManChequeEmitido.pas' {FrmManChequeEmitido},
  UMovChequeEmitido in 'View\Mov\UMovChequeEmitido.pas' {FrmMovChequeEmitido},
  UDMContato in 'Model\UDMContato.pas' {DMContato: TDataModule},
  UClassContato in 'Controller\UClassContato.pas',
  UCadContato in 'View\Cad\UCadContato.pas' {FrmCadContato},
  UManContato in 'View\Cad\UManContato.pas' {FrmManContato},
  UManBorderoPagamento in 'View\Mov\UManBorderoPagamento.pas' {FrmManBorderoPagamento},
  URelChequeEmitido in 'View\Rel\URelChequeEmitido.pas' {frmRelChequeEmitido},
  UDMBase in 'Model\UDMBase.pas' {DMBase: TDataModule},
  UClassRegiao in '..\..\Global\Source\Controller\UClassRegiao.pas',
  UDMRegiao in '..\..\Global\Source\Model\UDMRegiao.pas' {DMRegiao: TDataModule},
  UCadCEST in '..\..\ParmaComercial\Source\View\Cad\UCadCEST.pas' {FrmCadCEST},
  UDMCest in '..\..\ParmaComercial\Source\Model\UDMCest.pas' {DMCEST: TDataModule},
  UClassCEST in '..\..\ParmaComercial\Source\Controller\UClassCEST.pas',
  UCadNCM in '..\..\ParmaComercial\Source\View\Cad\UCadNCM.pas' {FrmCadNCM},
  UDMNcm in '..\..\ParmaComercial\Source\Model\UDMNcm.pas' {DMNCM: TDataModule},
  UClassNCM in '..\..\ParmaComercial\Source\Controller\UClassNCM.pas',
  UManNCM in '..\..\ParmaComercial\Source\View\Cad\UManNCM.pas' {FrmManNCM},
  UManCEST in '..\..\ParmaComercial\Source\View\Cad\UManCEST.pas' {FrmManCest},
  URelOpcaoHospedagem in 'View\Rel\URelOpcaoHospedagem.pas' {frmRelOpcaoHospedagem},
  UDMHospedagem in 'Model\UDMHospedagem.pas' {DMHospedagem: TDataModule},
  UManHospedagemValores in 'View\Mov\UManHospedagemValores.pas' {frmManHospedagemValores},
  UDMNaturezaOperacao in '..\..\ParmaComercial\Source\Model\UDMNaturezaOperacao.pas' {DMNaturezaOperacao: TDataModule},
  UManNaturezaOperacao in '..\..\ParmaComercial\Source\View\Cad\UManNaturezaOperacao.pas' {FrmManNaturezaOperacao},
  UClassCFOP in '..\..\ParmaComercial\Source\Controller\UClassCFOP.pas',
  UDMCfop in '..\..\ParmaComercial\Source\Model\UDMCfop.pas' {DMCFOP: TDataModule},
  UClassNaturezaOperacao in '..\..\ParmaComercial\Source\Controller\UClassNaturezaOperacao.pas',
  UClassCFOPGrupo in '..\..\ParmaComercial\Source\Controller\UClassCFOPGrupo.pas',
  UDMCfopGrupo in '..\..\ParmaComercial\Source\Model\UDMCfopGrupo.pas' {DMCfopGrupo: TDataModule},
  UClassAcertoEstoque in '..\..\ParmaComercial\Source\Controller\UClassAcertoEstoque.pas',
  UDMAcertoEstoque in '..\..\ParmaComercial\Source\Model\UDMAcertoEstoque.pas' {DMAcertoEstoque: TDataModule},
  UMovAcertoEstoque in '..\..\ParmaComercial\Source\View\Mov\UMovAcertoEstoque.pas' {FrmMovAcertoEstoque},
  UFtrAcertoEstoque in '..\..\ParmaComercial\Source\View\Mov\UFtrAcertoEstoque.pas' {FrmFtrAcertoEstoque},
  URelAcertoEstoque in '..\..\ParmaComercial\Source\View\Rel\URelAcertoEstoque.pas' {frmRelAcertoEstoque},
  UManAcertoEstoque in '..\..\ParmaComercial\Source\View\Mov\UManAcertoEstoque.pas' {FrmManAcertoEstoque},
  UManAcertarEstoque in '..\..\ParmaComercial\Source\View\Mov\UManAcertarEstoque.pas' {FrmManAcertarEstoque},
  UManUsuarioMsgSistema in '..\..\Global\Source\View\UManUsuarioMsgSistema.pas' {frmManUsuarioMsgSistema},
  UManRevenda in '..\..\Global\Source\View\UManRevenda.pas' {frmManRevenda},
  UCadRevenda in '..\..\Global\Source\View\UCadRevenda.pas' {frmCadRevenda},
  UManFastReport in '..\..\ParmaComercial\Source\View\Cad\UManFastReport.pas' {frmManFastReport},
  UClassSintegra in '..\..\Global\Source\Controller\UClassSintegra.pas',
  UDMSintegra in '..\..\Global\Source\Model\UDMSintegra.pas' {DMSintegra: TDataModule},
  UManSintegra in '..\..\Global\Source\View\Mov\UManSintegra.pas' {FrmManSintegra},
  UMovSintegra in '..\..\Global\Source\View\Mov\UMovSintegra.pas' {FrmMovSintegra},
  UDMCupomFiscal in '..\..\ParmaComercial\Source\Model\UDMCupomFiscal.pas' {DMCupomFiscal: TDataModule},
  UClassInventario in '..\..\Global\Source\Controller\UClassInventario.pas',
  UDMInventario in '..\..\Global\Source\Model\UDMInventario.pas' {DMInventario: TDataModule},
  URelSintegraResumo in '..\..\Global\Source\View\Rel\URelSintegraResumo.pas' {frmRelSintegraResumo},
  URelFichaHospedagem in 'View\Rel\URelFichaHospedagem.pas' {frmRelFichaHospedagem},
  URelListagemProdutosVendidos in 'View\Rel\URelListagemProdutosVendidos.pas' {frmRelListagemProdutosVendidos},
  URelListagemContasReceber in 'View\Rel\URelListagemContasReceber.pas' {frmRelListagemContasReceber},
  UDMProdMarca in '..\..\ParmaComercial\Source\Model\UDMProdMarca.pas' {DMProdMarca: TDataModule},
  UClassProdMarca in '..\..\ParmaComercial\Source\Controller\UClassProdMarca.pas',
  UClassExportarCadastro in '..\..\ParmaComercial\Source\Controller\UClassExportarCadastro.pas',
  URelEstoque in 'View\Rel\URelEstoque.pas' {frmRelEstoque},
  UDMECF in '..\..\ParmaComercial\Source\Model\UDMECF.pas' {DMECF: TDataModule},
  UDMVendedor in '..\..\ParmaComercial\Source\Model\UDMVendedor.pas' {DMVendedor: TDataModule},
  UClassVendedor in '..\..\ParmaComercial\Source\Controller\UClassVendedor.pas',
  UClassCupomFiscal in '..\..\ParmaComercial\Source\Controller\UClassCupomFiscal.pas',
  UClassECF in '..\..\ParmaComercial\Source\Controller\UClassECF.pas',
  UDMOrcamento in '..\..\ParmaComercial\Source\Model\UDMOrcamento.pas' {DMOrcamento: TDataModule},
  UFrmOrcamentoLiberaAcao in '..\..\ParmaComercial\Source\View\Mov\UFrmOrcamentoLiberaAcao.pas' {FrmOrcamentoLiberaAcao},
  UFrmProdutoNaoCadastrado in '..\..\ParmaComercial\Source\View\Mov\UFrmProdutoNaoCadastrado.pas' {FrmProdutoNaoCadastrado},
  UDMPedidoVenda in '..\..\ParmaComercial\Source\Model\UDMPedidoVenda.pas' {DMPedidoVenda: TDataModule},
  UManPedidoVendaFat in '..\..\ParmaComercial\Source\View\Mov\UManPedidoVendaFat.pas' {FrmManPedidoVendaFat},
  ULoadingNFe in '..\..\ParmaComercial\Source\View\Mov\ULoadingNFe.pas' {FrmLoadingNFe},
  UClassPedidoVenda in '..\..\ParmaComercial\Source\Controller\UClassPedidoVenda.pas',
  UDMNotaFiscalEmitida in '..\..\ParmaComercial\Source\Model\UDMNotaFiscalEmitida.pas' {DMNotaFiscalEmitida: TDataModule},
  UDMConferePedidoTablet in '..\..\ParmaComercial\Source\Model\UDMConferePedidoTablet.pas' {DMConferePedidoTablet: TDataModule},
  UAvisoCertificado in '..\..\Global\Source\View\UAvisoCertificado.pas' {FrmAvisoCertificado},
  UClassTransportador in '..\..\ParmaComercial\Source\Controller\UClassTransportador.pas',
  UDMTransportador in '..\..\ParmaComercial\Source\Model\UDMTransportador.pas' {DMTransportador: TDataModule},
  UClassNCMTributoMsg in '..\..\ParmaComercial\Source\Controller\UClassNCMTributoMsg.pas',
  UDMNCMTributoMsg in '..\..\ParmaComercial\Source\Model\UDMNCMTributoMsg.pas' {DMNCMTributoMsg: TDataModule},
  UDMNCMGrupo in '..\..\ParmaComercial\Source\Model\UDMNCMGrupo.pas' {DMNCMGrupo: TDataModule},
  UClassProdCor in '..\..\ParmaComercial\Source\Controller\UClassProdCor.pas',
  UDMProdCor in '..\..\ParmaComercial\Source\Model\UDMProdCor.pas' {DMProdCor: TDataModule},
  UClassUnidadeMedida in '..\..\ParmaComercial\Source\Controller\UClassUnidadeMedida.pas',
  UDMUnidadeMedida in '..\..\ParmaComercial\Source\Model\UDMUnidadeMedida.pas' {DMUnidadeMedida: TDataModule},
  UDMGrade in '..\..\ParmaComercial\Source\Model\UDMGrade.pas' {DMGrade: TDataModule},
  UClassGrade in '..\..\ParmaComercial\Source\Controller\UClassGrade.pas',
  UClassGondola in '..\..\ParmaComercial\Source\Controller\UClassGondola.pas',
  UDMGondola in '..\..\ParmaComercial\Source\Model\UDMGondola.pas' {DMGondola: TDataModule},
  UFrmManInventarioTXT in '..\..\ParmaComercial\Source\View\Mov\UFrmManInventarioTXT.pas' {FrmManInventarioTXT},
  UManInventario in '..\..\Global\Source\View\UManInventario.pas' {frmManInventario},
  UManInventarioSelItens in '..\..\Global\Source\View\UManInventarioSelItens.pas' {frmManInventarioSelItens},
  UDMCliente in '..\..\ParmaComercial\Source\Model\UDMCliente.pas' {DMCliente: TDataModule},
  UClassCliente in '..\..\ParmaComercial\Source\Controller\UClassCliente.pas',
  UClassNotaFiscalEmitida in '..\..\ParmaComercial\Source\Controller\UClassNotaFiscalEmitida.pas',
  UClassNCMGrupo in '..\..\Global\Source\Controller\UClassNCMGrupo.pas',
  UClassFornecedor in '..\..\ParmaComercial\Source\Controller\UClassFornecedor.pas',
  UClassRecebimento in '..\..\ParmaComercial\Source\Controller\UClassRecebimento.pas',
  UClassBoleto in '..\..\ParmaComercial\Source\Controller\UClassBoleto.pas',
  UDMBoleto in '..\..\ParmaComercial\Source\Model\UDMBoleto.pas' {DMBoleto: TDataModule},
  UCadBoletoConf in '..\..\ParmaComercial\Source\View\Mov\UCadBoletoConf.pas' {FrmCadBoletoConf},
  UManBoletoConf in '..\..\ParmaComercial\Source\View\Mov\UManBoletoConf.pas' {FrmManBoletoConf},
  UManNotaFiscalEmitida in '..\..\ParmaComercial\Source\View\Mov\UManNotaFiscalEmitida.pas' {FrmManNotaFiscalEmitida},
  UManTransportador in '..\..\ParmaComercial\Source\View\Cad\UManTransportador.pas' {frmManTransportador},
  UManNotaFiscalEmitidaItem in '..\..\ParmaComercial\Source\View\Mov\UManNotaFiscalEmitidaItem.pas' {FrmManNotaFiscalEmitidaItem},
  UManSelecionarCupons in '..\..\ParmaComercial\Source\View\Mov\UManSelecionarCupons.pas' {frmManSelecionarCupons},
  UClassSelecionarCupons in '..\..\ParmaComercial\Source\Controller\UClassSelecionarCupons.pas',
  UClassOrcamentoConfig in '..\..\ParmaComercial\Source\Controller\UClassOrcamentoConfig.pas',
  UDMOrcamentoConfig in '..\..\ParmaComercial\Source\Model\UDMOrcamentoConfig.pas' {DMOrcamentoConfig: TDataModule},
  UManSelecionarCuponsFiltrar in '..\..\ParmaComercial\Source\View\Mov\UManSelecionarCuponsFiltrar.pas' {frmManSelecionarCuponsFiltrar},
  UClassFormaPagto in '..\..\ParmaComercial\Source\Controller\UClassFormaPagto.pas',
  UClassOrdemProducao in '..\..\ParmaComercial\Source\Controller\UClassOrdemProducao.pas',
  UDMOrdemProducao in '..\..\ParmaComercial\Source\Model\UDMOrdemProducao.pas' {DMOrdemProducao: TDataModule},
  UClassOrdemServico in '..\..\ParmaComercial\Source\Controller\UClassOrdemServico.pas',
  UDMOrdemServico in '..\..\ParmaComercial\Source\Model\UDMOrdemServico.pas' {DMOrdemServico: TDataModule},
  UClassTecnico in '..\..\ParmaComercial\Source\Controller\UClassTecnico.pas',
  UDMTecnico in '..\..\ParmaComercial\Source\Model\UDMTecnico.pas' {DMTecnico: TDataModule},
  UClassPecaCliente in '..\..\ParmaComercial\Source\Controller\UClassPecaCliente.pas',
  UDMPecaCliente in '..\..\ParmaComercial\Source\Model\UDMPecaCliente.pas' {DMPecaCliente: TDataModule},
  UManVendedor in '..\..\ParmaComercial\Source\View\Cad\UManVendedor.pas' {FrmManVendedor},
  UManVendedorTabelaServ in '..\..\ParmaComercial\Source\View\Cad\UManVendedorTabelaServ.pas' {frmManVendedorTabelaServ},
  UClassTipoServico in '..\..\ParmaComercial\Source\Controller\UClassTipoServico.pas',
  UDMTipoServico in '..\..\ParmaComercial\Source\Model\UDMTipoServico.pas' {DMTipoServico: TDataModule},
  UManTipoServico in '..\..\ParmaComercial\Source\View\Cad\UManTipoServico.pas' {FrmManTipoServico},
  UFrmPesquisaCupomItem in '..\..\ParmaComercial\Source\View\Mov\UFrmPesquisaCupomItem.pas' {frmPesquisaCupomItem},
  UFtrCupomFiscal in '..\..\ParmaComercial\Source\View\Mov\UFtrCupomFiscal.pas' {FrmFtrCupomFiscal},
  UMovCupomFiscal in '..\..\ParmaComercial\Source\View\Mov\UMovCupomFiscal.pas' {FrmMovCupomFiscal},
  UManCupomFiscal in '..\..\ParmaComercial\Source\View\Mov\UManCupomFiscal.pas' {FrmManCupomFiscal},
  UManCupomFiscalItem in '..\..\ParmaComercial\Source\View\Mov\UManCupomFiscalItem.pas' {frmManCupomFiscalItem},
  URelCupomFiscal in '..\..\ParmaComercial\Source\View\Rel\URelCupomFiscal.pas' {frmRelCupomFiscal},
  UManReducaoZ in '..\..\ParmaComercial\Source\View\Mov\UManReducaoZ.pas' {frmManReducaoZ},
  UManReducaoZItem in '..\..\ParmaComercial\Source\View\Mov\UManReducaoZItem.pas' {frmManReducaoZItem},
  UMovReducaoZ in '..\..\ParmaComercial\Source\View\Mov\UMovReducaoZ.pas' {frmMovReducaoZ},
  UFtrReducaoZ in '..\..\ParmaComercial\Source\View\Mov\UFtrReducaoZ.pas' {frmFtrReducaoZ},
  UDMReducaoZ in '..\..\ParmaComercial\Source\Model\UDMReducaoZ.pas' {DMReducaoZ: TDataModule},
  UClassReducaoZ in '..\..\ParmaComercial\Source\Controller\UClassReducaoZ.pas';

{$R *.res}

var
  handle: HWND;

begin
  Application.Initialize;

  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMAuditoria, DMAuditoria);
  Application.CreateForm(TDMEstado, DMEstado);
  Application.CreateForm(TDMEmpresa, DMEmpresa);
  Application.CreateForm(TDMFormulario, DMFormulario);
  Application.CreateForm(TDMUsuario, DMUsuario);
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
  Application.CreateForm(TDMRegistroUtilizado, DMRegistroUtilizado);
  Application.CreateForm(TDMPais, DMPais);
  Application.CreateForm(TDMTipoApto, DMTipoApto);
  Application.CreateForm(TDMGrafico, DMGrafico);
  Application.CreateForm(TDMLicencas, DMLicencas);
  Application.CreateForm(TDMApto, DMApto);
  Application.CreateForm(TDMProdLigacao, DMProdLigacao);
  Application.CreateForm(TDMProdGrupo, DMProdGrupo);
  Application.CreateForm(TDMProdSubGrupo, DMProdSubGrupo);
  Application.CreateForm(TDMProduto, DMProduto);
  Application.CreateForm(TDMConvenio, DMConvenio);
  Application.CreateForm(TDMFormaPagto, DMFormaPagto);
  Application.CreateForm(TDMContaBancaria, DMContaBancaria);
  Application.CreateForm(TDMAgencia, DMAgencia);
  Application.CreateForm(TDMBanco, DMBanco);
  Application.CreateForm(TDMMovimentoCaixa, DMMovimentoCaixa);
  Application.CreateForm(TDMBorderoRecebimento, DMBorderoRecebimento);
  Application.CreateForm(TDMMovimentoConta, DMMovimentoConta);
  Application.CreateForm(TDMCaixa, DMCaixa);
  Application.CreateForm(TDmPlanoContas, DmPlanoContas);
  Application.CreateForm(TDMChequeRecebido, DMChequeRecebido);
  Application.CreateForm(TDMBorderoDeposito, DMBorderoDeposito);
  Application.CreateForm(TDMBorderoNegociacao, DMBorderoNegociacao);
  Application.CreateForm(TDMBorderoPagamento, DMBorderoPagamento);
  Application.CreateForm(TDMChequeEmitido, DMChequeEmitido);
  Application.CreateForm(TDMFechamentoCxFin, DMFechamentoCxFin);
  Application.CreateForm(TDMFornecedor, DMFornecedor);
  Application.CreateForm(TDMRecebimento, DMRecebimento);
  Application.CreateForm(TDMPagamento, DMPagamento);
  Application.CreateForm(TDMCEST, DMCEST);
  Application.CreateForm(TDMBorderoDeposito, DMBorderoDeposito);
  Application.CreateForm(TDMSintegra, DMSintegra);
  Application.CreateForm(TDMBorderoCompCartao, DMBorderoCompCartao);
  Application.CreateForm(TDMCFOP, DMCFOP);
  Application.CreateForm(TDMInventario, DMInventario);
  Application.CreateForm(TDMCupomFiscal, DMCupomFiscal);
  Application.CreateForm(TDMCfopGrupo, DMCfopGrupo);
  Application.CreateForm(TDMAcertoEstoque, DMAcertoEstoque);
  Application.CreateForm(TDMNaturezaOperacao, DMNaturezaOperacao);
  Application.CreateForm(TDMNCM, DMNCM);
  Application.CreateForm(TDMHospedagem, DMHospedagem);
  Application.CreateForm(TDMProdMarca, DMProdMarca);
  Application.CreateForm(TDMContato, DMContato);
  Application.CreateForm(TDMRegiao, DMRegiao);
  Application.CreateForm(TDMECF, DMECF);
  Application.CreateForm(TDMVendedor, DMVendedor);
  Application.CreateForm(TDMOrcamento, DMOrcamento);
  Application.CreateForm(TDMPedidoVenda, DMPedidoVenda);
  Application.CreateForm(TDMOrdemProducao, DMOrdemProducao);
  Application.CreateForm(TDMNotaFiscalEmitida, DMNotaFiscalEmitida);
  Application.CreateForm(TDMConferePedidoTablet, DMConferePedidoTablet);
  Application.CreateForm(TDMTransportador, DMTransportador);
  Application.CreateForm(TDMNCMTributoMsg, DMNCMTributoMsg);
  Application.CreateForm(TDMNCMGrupo, DMNCMGrupo);
  Application.CreateForm(TDMProdCor, DMProdCor);
  Application.CreateForm(TDMUnidadeMedida, DMUnidadeMedida);
  Application.CreateForm(TDMGrade, DMGrade);
  Application.CreateForm(TDMGondola, DMGondola);
  Application.CreateForm(TDMCliente, DMCliente);
  Application.CreateForm(TDMBoleto, DMBoleto);
  Application.CreateForm(TDMOrcamentoConfig, DMOrcamentoConfig);
  Application.CreateForm(TDMOrdemProducao, DMOrdemProducao);
  Application.CreateForm(TDMOrdemServico, DMOrdemServico);
  Application.CreateForm(TDMTecnico, DMTecnico);
  Application.CreateForm(TDMPecaCliente, DMPecaCliente);
  Application.CreateForm(TDMReducaoZ, DMReducaoZ);
  Application.CreateForm(TDMTipoServico, DMTipoServico);
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;
end.
