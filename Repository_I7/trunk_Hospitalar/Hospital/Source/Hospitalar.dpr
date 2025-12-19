program Hospitalar;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  System.IniFiles,
  System.SysUtils,
  Windows,
  UDMCidade in '..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  UDMEmpresa in '..\..\Global\Source\Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UDMFormulario in '..\..\Global\Source\Model\UDMFormulario.pas' {DMFormulario: TDataModule},
  UDMGondola in '..\..\Global\Source\Model\UDMGondola.pas' {DMGondola: TDataModule},
  UDMGrafico in '..\..\Global\Source\Model\UDMGrafico.pas' {DMGrafico: TDataModule},
  UDMLicencas in '..\..\Global\Source\Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UDMPais in '..\..\Global\Source\Model\UDMPais.pas' {DMPais: TDataModule},
  UDMRegistroUtilizado in '..\..\Global\Source\Model\UDMRegistroUtilizado.pas' {DMRegistroUtilizado: TDataModule},
  UDMUsuario in '..\..\Global\Source\Model\UDMUsuario.pas' {DMUsuario: TDataModule},
  UDMUsuPerfil in '..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  GifImage in '..\..\Global\Source\Controller\GifImage.pas',
  UClassAtivacao in '..\..\Global\Source\Controller\UClassAtivacao.pas',
  UClassCidade in '..\..\Global\Source\Controller\UClassCidade.pas',
  UClassEmpresa in '..\..\Global\Source\Controller\UClassEmpresa.pas',
  UClassFormulario in '..\..\Global\Source\Controller\UClassFormulario.pas',
  UClassGrafico in '..\..\Global\Source\Controller\UClassGrafico.pas',
  UClassLicencas in '..\..\Global\Source\Controller\UClassLicencas.pas',
  UClassLogin in '..\..\Global\Source\Controller\UClassLogin.pas',
  UClassPais in '..\..\Global\Source\Controller\UClassPais.pas',
  UClassRegistroUtilizado in '..\..\Global\Source\Controller\UClassRegistroUtilizado.pas',
  UClassUsuario in '..\..\Global\Source\Controller\UClassUsuario.pas',
  UClassUsuPerfil in '..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UCadPadrao in '..\..\Global\Source\View\UCadPadrao.pas' {FrmCadPadrao},
  UManPadrao in '..\..\Global\Source\View\UManPadrao.pas' {FrmManPadrao},
  UMovPadrao in '..\..\Global\Source\View\UMovPadrao.pas' {FrmMovPadrao},
  URelPadrao in '..\..\Global\Source\View\URelPadrao.pas' {FrmRelPadrao},
  UCadCidade in '..\..\Global\Source\View\UCadCidade.pas' {FrmCadCidade},
  UCadEmpresa in '..\..\Global\Source\View\UCadEmpresa.pas' {FrmCadEmpresa},
  UCadUsuario in '..\..\Global\Source\View\UCadUsuario.pas' {FrmCadUsuario},
  UCadUsuPerfil in '..\..\Global\Source\View\UCadUsuPerfil.pas' {FrmCadUsuPerfil},
  UConfEstacao in '..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  ULogin in '..\..\Global\Source\View\ULogin.pas' {FrmLogin},
  UManCidade in '..\..\Global\Source\View\UManCidade.pas' {FrmManCidade},
  UManConsultaCNPJ in '..\..\Global\Source\View\UManConsultaCNPJ.pas' {FrmManConsultaCNPJ},
  UManConsultaCPF in '..\..\Global\Source\View\UManConsultaCPF.pas' {FrmManConsultaCPF},
  UManGrafico in '..\..\Global\Source\View\UManGrafico.pas' {frmManGrafico},
  UManLicencaAlterar in '..\..\Global\Source\View\UManLicencaAlterar.pas' {FrmManLicencaAlterar},
  UManRegistroUtilizado in '..\..\Global\Source\View\UManRegistroUtilizado.pas' {FrmManRegistroUtilizado},
  UManSolicitaLicenca in '..\..\Global\Source\View\UManSolicitaLicenca.pas' {FrmManSolicitaLicenca},
  UManUsuario in '..\..\Global\Source\View\UManUsuario.pas' {FrmManUsuario},
  UManUsuEscolherForm in '..\..\Global\Source\View\UManUsuEscolherForm.pas' {FrmManUsuEscolherForm},
  UManUsuPerfil in '..\..\Global\Source\View\UManUsuPerfil.pas' {FrmManUsuPerfil},
  UManUsuPerfilEscolherForm in '..\..\Global\Source\View\UManUsuPerfilEscolherForm.pas' {FrmManUsuPerfilEscolherForm},
  UManUsuPermissoes in '..\..\Global\Source\View\UManUsuPermissoes.pas' {FrmManUsuPermissoes},
  UntPesquisar in '..\..\Global\Source\View\UntPesquisar.pas' {FrmPesquisar},
  UPesquisarImpressoras in '..\..\Global\Source\View\UPesquisarImpressoras.pas' {FrmPesquisarImpressoras},
  URelMovimentoContaBancaria in '..\..\Global\Source\View\Rel\URelMovimentoContaBancaria.pas' {frmRelMovimentoContaBancaria},
  UDMAgencia in 'Model\UDMAgencia.pas' {DMAgencia: TDataModule},
  UDMAuditoria in 'Model\UDMAuditoria.pas' {DMAuditoria: TDataModule},
  UDMBanco in 'Model\UDMBanco.pas' {DMBanco: TDataModule},
  UDMBase in 'Model\UDMBase.pas' {DMBase: TDataModule},
  UDMBoleto in 'Model\UDMBoleto.pas' {DMBoleto: TDataModule},
  UDMBorderoBoleto in 'Model\UDMBorderoBoleto.pas' {DMBorderoBoleto: TDataModule},
  UDMBorderoCobranca in 'Model\UDMBorderoCobranca.pas' {DMBorderoCobranca: TDataModule},
  UDMBorderoCompCartao in 'Model\UDMBorderoCompCartao.pas' {DMBorderoCompCartao: TDataModule},
  UDMBorderoDeposito in 'Model\UDMBorderoDeposito.pas' {DMBorderoDeposito: TDataModule},
  UDMBorderoFolhaPagto in 'Model\UDMBorderoFolhaPagto.pas' {DMBorderoFolhaPagto: TDataModule},
  UDMBorderoNegociacao in 'Model\UDMBorderoNegociacao.pas' {DMBorderoNegociacao: TDataModule},
  UDMBorderoPagamento in 'Model\UDMBorderoPagamento.pas' {DMBorderoPagamento: TDataModule},
  UDMBorderoRecebimento in 'Model\UDMBorderoRecebimento.pas' {DMBorderoRecebimento: TDataModule},
  UDMBorderoResiduo in 'Model\UDMBorderoResiduo.pas' {DMBorderoResiduo: TDataModule},
  UDMCaixa in 'Model\UDMCaixa.pas' {DMCaixa: TDataModule},
  UDMChequeEmitido in 'Model\UDMChequeEmitido.pas' {DMChequeEmitido: TDataModule},
  UDMChequeRecebido in 'Model\UDMChequeRecebido.pas' {DMChequeRecebido: TDataModule},
  UDMCliente in 'Model\UDMCliente.pas' {DMCliente: TDataModule},
  UDMClienteGrupo in 'Model\UDMClienteGrupo.pas' {DMClienteGrupo: TDataModule},
  UDMColaborador in 'Model\UDMColaborador.pas' {DMColaborador: TDataModule},
  UDMColaboradorOcorrencia in 'Model\UDMColaboradorOcorrencia.pas' {DMColaboradorOcorrencia: TDataModule},
  UDMContaBancaria in 'Model\UDMContaBancaria.pas' {DMContaBancaria: TDataModule},
  UDMContato in 'Model\UDMContato.pas' {DMContato: TDataModule},
  UDMContrato in 'Model\UDMContrato.pas' {DMContrato: TDataModule},
  UDMEstado in 'Model\UDMEstado.pas' {DMEstado: TDataModule},
  UDMFechamentoCaixa in 'Model\UDMFechamentoCaixa.pas' {DMFechamentoCaixa: TDataModule},
  UDMFechamentoCxFin in 'Model\UDMFechamentoCxFin.pas' {DMFechamentoCxFin: TDataModule},
  UDMFeriado in 'Model\UDMFeriado.pas' {DMFeriado: TDataModule},
  UDMFolhaPagamento in 'Model\UDMFolhaPagamento.pas' {DMFolhaPagamento: TDataModule},
  UDMFolhaPgto in 'Model\UDMFolhaPgto.pas' {DMFolhaPgto: TDataModule},
  UDMFormaPagto in 'Model\UDMFormaPagto.pas' {DMFormaPagto: TDataModule},
  UDMFornecedor in 'Model\UDMFornecedor.pas' {DMFornecedor: TDataModule},
  UDMGerenciamento in 'Model\UDMGerenciamento.pas' {DMGerenciamento: TDataModule},
  UClassAgencia in 'Controller\UClassAgencia.pas',
  UClassAuditoria in 'Controller\UClassAuditoria.pas',
  UClassBanco in 'Controller\UClassBanco.pas',
  UClassBoleto in 'Controller\UClassBoleto.pas',
  UClassBorderoBoleto in 'Controller\UClassBorderoBoleto.pas',
  UClassBorderoCobranca in 'Controller\UClassBorderoCobranca.pas',
  UClassBorderoCompensarCartao in 'Controller\UClassBorderoCompensarCartao.pas',
  UClassBorderoDeposito in 'Controller\UClassBorderoDeposito.pas',
  UClassBorderoFolhaPagto in 'Controller\UClassBorderoFolhaPagto.pas',
  UClassBorderoNegociacao in 'Controller\UClassBorderoNegociacao.pas',
  UClassBorderoPagamento in 'Controller\UClassBorderoPagamento.pas',
  UClassBorderoRecebimento in 'Controller\UClassBorderoRecebimento.pas',
  UClassBorderoResiduo in 'Controller\UClassBorderoResiduo.pas',
  UClassCaixa in 'Controller\UClassCaixa.pas',
  UClassChequeEmitido in 'Controller\UClassChequeEmitido.pas',
  UClassChequeRecebido in 'Controller\UClassChequeRecebido.pas',
  UClassCliente in 'Controller\UClassCliente.pas',
  UClassClienteGrupo in 'Controller\UClassClienteGrupo.pas',
  UClassColaborador in 'Controller\UClassColaborador.pas',
  UClassColaboradorOcorrencia in 'Controller\UClassColaboradorOcorrencia.pas',
  UClassContaBancaria in 'Controller\UClassContaBancaria.pas',
  UClassContato in 'Controller\UClassContato.pas',
  UClassEstado in 'Controller\UClassEstado.pas',
  UClassFechamentoCaixa in 'Controller\UClassFechamentoCaixa.pas',
  UClassFechamentoCxFin in 'Controller\UClassFechamentoCxFin.pas',
  UClassFeriado in 'Controller\UClassFeriado.pas',
  UClassFolhaPagamento in 'Controller\UClassFolhaPagamento.pas',
  UClassFormaPagto in 'Controller\UClassFormaPagto.pas',
  UClassFornecedor in 'Controller\UClassFornecedor.pas',
  UClassGerenciamento in 'Controller\UClassGerenciamento.pas',
  UDMGrade in 'Model\UDMGrade.pas' {DMGrade: TDataModule},
  UDMMovimentoCaixa in 'Model\UDMMovimentoCaixa.pas' {DMMovimentoCaixa: TDataModule},
  UDMMovimentoConta in 'Model\UDMMovimentoConta.pas' {DMMovimentoConta: TDataModule},
  UDMNaturezaOperacao in 'Model\UDMNaturezaOperacao.pas' {DMNaturezaOperacao: TDataModule},
  UDMOcorrencia in 'Model\UDMOcorrencia.pas' {DMOcorrencia: TDataModule},
  UDMPagamento in 'Model\UDMPagamento.pas' {DMPagamento: TDataModule},
  UDMPecaCliente in 'Model\UDMPecaCliente.pas' {DMPecaCliente: TDataModule},
  UDMPlanoContas in 'Model\UDMPlanoContas.pas' {DmPlanoContas: TDataModule},
  UDMRecebimento in 'Model\UDMRecebimento.pas' {DMRecebimento: TDataModule},
  UDMRegiao in 'Model\UDMRegiao.pas' {DMRegiao: TDataModule},
  UDMSenhaLiberacao in 'Model\UDMSenhaLiberacao.pas' {DMSenhaLiberacao: TDataModule},
  UDMTabelaPreco in 'Model\UDMTabelaPreco.pas' {DMTabelaPreco: TDataModule},
  UDMUnidadeMedida in 'Model\UDMUnidadeMedida.pas' {DMUnidadeMedida: TDataModule},
  UDMVendedor in 'Model\UDMVendedor.pas' {DMVendedor: TDataModule},
  UCadAgencia in 'View\Cad\UCadAgencia.pas' {FrmCadAgencia},
  UCadBanco in 'View\Cad\UCadBanco.pas' {FrmCadBanco},
  UCadCliente in 'View\Cad\UCadCliente.pas' {FrmCadCliente},
  UCadClienteGrupo in 'View\Cad\UCadClienteGrupo.pas' {frmCadClienteGrupo},
  UCadContaBancaria in 'View\Cad\UCadContaBancaria.pas' {FrmCadContaBancaria},
  UCadContato in 'View\Cad\UCadContato.pas' {FrmCadContato},
  UCadEstado in 'View\Cad\UCadEstado.pas' {frmCadEstado},
  UCadFeriado in 'View\Cad\UCadFeriado.pas' {frmCadFeriado},
  UCadFormaPagto in 'View\Cad\UCadFormaPagto.pas' {FrmCadFormaPagto},
  UCadFornecedor in 'View\Cad\UCadFornecedor.pas' {FrmCadFornecedor},
  UCadPlanoContas in 'View\Cad\UCadPlanoContas.pas' {FrmCadPlanoContas},
  UCadRegiao in 'View\Cad\UCadRegiao.pas' {frmCadRegiao},
  UCadSenhaLiberacao in 'View\Cad\UCadSenhaLiberacao.pas' {frmCadSenhaLiberacao},
  UCadTabelaPreco in 'View\Cad\UCadTabelaPreco.pas' {frmCadTabelaPreco},
  UManAgencia in 'View\Cad\UManAgencia.pas' {FrmManAgencia},
  UManBaixaChequeCMC7 in 'View\Cad\UManBaixaChequeCMC7.pas' {frmManBaixaChequeCMC7},
  UManBanco in 'View\Cad\UManBanco.pas' {FrmManBanco},
  UManCaixa in 'View\Cad\UManCaixa.pas' {frmManCaixa},
  UManCliente in 'View\Cad\UManCliente.pas' {FrmManCliente},
  UManClienteConfig in 'View\Cad\UManClienteConfig.pas' {frmManClienteConfig},
  UManClienteGrupo in 'View\Cad\UManClienteGrupo.pas' {frmManClienteGrupo},
  UManConsultaChequeCMC7 in 'View\Cad\UManConsultaChequeCMC7.pas' {frmManConsultaChequeCMC7},
  UManContaBancaria in 'View\Cad\UManContaBancaria.pas' {FrmManContaBancaria},
  UManContaBancaria2 in 'View\Cad\UManContaBancaria2.pas' {FrmManContaBancaria2},
  UManContato in 'View\Cad\UManContato.pas' {FrmManContato},
  UManEstado in 'View\Cad\UManEstado.pas' {frmManEstado},
  UManFastReport in 'View\Cad\UManFastReport.pas' {frmManFastReport},
  UManFechamentoCaixaConfig in 'View\Cad\UManFechamentoCaixaConfig.pas' {frmManFechamentoCaixaConfig},
  UManFeriado in 'View\Cad\UManFeriado.pas' {frmManFeriado},
  UManFormaPagto in 'View\Cad\UManFormaPagto.pas' {FrmManFormaPagto},
  UManFornecedor in 'View\Cad\UManFornecedor.pas' {FrmManFornecedor},
  UManLiberacaoSenha in 'View\Cad\UManLiberacaoSenha.pas' {FrmManLiberacaoSenha},
  UManLiberaLicenca in 'View\Cad\UManLiberaLicenca.pas' {FrmManLiberaLicenca},
  UManMovimentoContaBancaria in 'View\Cad\UManMovimentoContaBancaria.pas' {FrmManMovimentoContaBancaria},
  UManOcorrencia in 'View\Cad\UManOcorrencia.pas' {frmManOcorrencia},
  UManPlanoContas in 'View\Cad\UManPlanoContas.pas' {FrmManPlanoContas},
  UManRegiao in 'View\Cad\UManRegiao.pas' {frmManRegiao},
  UManSenhaLiberacao in 'View\Cad\UManSenhaLiberacao.pas' {FrmManSenhaLiberacao},
  UCadBoletoConf in 'View\Mov\UCadBoletoConf.pas' {FrmCadBoletoConf},
  UFrmManBorderoCobranca in 'View\Mov\UFrmManBorderoCobranca.pas' {frmManBorderoCobranca},
  UFrmManBorderoCobrancaItem in 'View\Mov\UFrmManBorderoCobrancaItem.pas' {frmManBorderoCobrancaItem},
  UFrmManBorderoNegociacao in 'View\Mov\UFrmManBorderoNegociacao.pas' {frmManBorderoNegociacao},
  UFrmManBorderoNegSelecionarRec in 'View\Mov\UFrmManBorderoNegSelecionarRec.pas' {frmManBorderoNegSelecionarRec},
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
  UFtrChequeEmitido in 'View\Mov\UFtrChequeEmitido.pas' {FrmFtrChequeEmitido},
  UFtrChequeRecebido in 'View\Mov\UFtrChequeRecebido.pas' {FrmFtrChequeRecebido},
  UFtrCliente in 'View\Mov\UFtrCliente.pas' {frmFtrCliente},
  UFtrColaboradorOcorrencia in 'View\Mov\UFtrColaboradorOcorrencia.pas' {frmFtrColaboradorOcorrencia},
  UFtrFechamentoCaixa in 'View\Mov\UFtrFechamentoCaixa.pas' {FrmFtrFechamentoCaixa},
  UFtrFechamentoCxFin in 'View\Mov\UFtrFechamentoCxFin.pas' {FrmFtrFechamentoCxFin},
  UFtrFolhaPagto in 'View\Mov\UFtrFolhaPagto.pas' {FrmFtrFolhaPagto},
  UFtrFornecedor in 'View\Mov\UFtrFornecedor.pas' {frmFtrFornecedor},
  UFtrMovimentoCaixa in 'View\Mov\UFtrMovimentoCaixa.pas' {FrmFtrMovimentoCaixa},
  UFtrMovimentoConta in 'View\Mov\UFtrMovimentoConta.pas' {FrmFtrMovimentoConta},
  UFtrPagamento in 'View\Mov\UFtrPagamento.pas' {FrmFtrPagamento},
  UFtrRecebimento in 'View\Mov\UFtrRecebimento.pas' {FrmFtrRecebimento},
  ULoadingNFe in 'View\Mov\ULoadingNFe.pas' {FrmLoadingNFe},
  UManAuditoria in 'View\Mov\UManAuditoria.pas' {FrmManAuditoria},
  UManBoletoBaixa in 'View\Mov\UManBoletoBaixa.pas' {FrmManBoletoBaixa},
  UManBoletoConf in 'View\Mov\UManBoletoConf.pas' {FrmManBoletoConf},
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
  UManBorderoResiduoSelecionarPag in 'View\Mov\UManBorderoResiduoSelecionarPag.pas' {frmManBorderoResiduoSelecionarPag},
  UManBorderoResiduoSelecionarRec in 'View\Mov\UManBorderoResiduoSelecionarRec.pas' {FrmManBorderoResiduoSelecionarRec},
  UManChequeEmitido in 'View\Mov\UManChequeEmitido.pas' {FrmManChequeEmitido},
  UManChequeRecebido in 'View\Mov\UManChequeRecebido.pas' {FrmManChequeRecebido},
  UManChequeRecebidoSelecionar in 'View\Mov\UManChequeRecebidoSelecionar.pas' {FrmManChequeRecebidoSelecionar},
  UManContaExtrato in 'View\Mov\UManContaExtrato.pas' {FrmManContaExtrato},
  UManFechamentoCaixa in 'View\Mov\UManFechamentoCaixa.pas' {FrmManFechamentoCaixa},
  UManFechamentoCxFin in 'View\Mov\UManFechamentoCxFin.pas' {FrmManFechamentoCxFin},
  UManFolhaPagto in 'View\Mov\UManFolhaPagto.pas' {FrmManFolhaPagto},
  UManFolhaPagtoConf in 'View\Mov\UManFolhaPagtoConf.pas' {FrmManFolhaPagtoConf},
  UManGerenciamento in 'View\Mov\UManGerenciamento.pas' {FrmManGerenciamento},
  UManMovimentoCaixa in 'View\Mov\UManMovimentoCaixa.pas' {FrmManMovimentoCaixa},
  UManMovimentoConta in 'View\Mov\UManMovimentoConta.pas' {FrmManMovimentoConta},
  UManPagamento in 'View\Mov\UManPagamento.pas' {FrmManPagamento},
  UManRecebimento in 'View\Mov\UManRecebimento.pas' {FrmManRecebimento},
  UManTabelaPreco in 'View\Mov\UManTabelaPreco.pas' {frmManTabelaPreco},
  UMovAuditoria in 'View\Mov\UMovAuditoria.pas' {FrmMovAuditoria},
  UMovBoleto in 'View\Mov\UMovBoleto.pas' {FrmMovBoleto},
  UMovBorderoBoleto in 'View\Mov\UMovBorderoBoleto.pas' {FrmMovBorderoBoleto},
  UMovBorderoCompensarCartao in 'View\Mov\UMovBorderoCompensarCartao.pas' {FrmMovBorderoCompensarCartao},
  UMovBorderoDeposito in 'View\Mov\UMovBorderoDeposito.pas' {FrmMovBorderoDeposito},
  UMovBorderoNegociacao in 'View\Mov\UMovBorderoNegociacao.pas' {frmMovBorderoNegociacao},
  UMovBorderoPagamento in 'View\Mov\UMovBorderoPagamento.pas' {FrmMovBorderoPagamento},
  UMovBorderoRecebimento in 'View\Mov\UMovBorderoRecebimento.pas' {FrmMovBorderoRecebimento},
  UMovChequeEmitido in 'View\Mov\UMovChequeEmitido.pas' {FrmMovChequeEmitido},
  UMovChequeRecebido in 'View\Mov\UMovChequeRecebido.pas' {FrmMovChequeRecebido},
  UMovColaboradorOcorrencia in 'View\Mov\UMovColaboradorOcorrencia.pas' {frmMovColaboradorOcorrencia},
  UMovFechamentoCaixa in 'View\Mov\UMovFechamentoCaixa.pas' {FrmMovFechamentoCaixa},
  UMovMovimentoCaixa in 'View\Mov\UMovMovimentoCaixa.pas' {FrmMovMovimentoCaixa},
  UMovMovimentoConta in 'View\Mov\UMovMovimentoConta.pas' {FrmMovMovimentoConta},
  URelBoletos in 'View\Rel\URelBoletos.pas' {frmRelBoletos},
  URelBoletosImportados in 'View\Rel\URelBoletosImportados.pas' {FrmRelBoletosImportados},
  URelBorderoResiduo in 'View\Rel\URelBorderoResiduo.pas' {frmRelBorderoResiduo},
  URelChequeEmitido in 'View\Rel\URelChequeEmitido.pas' {frmRelChequeEmitido},
  URelContasPagar in 'View\Rel\URelContasPagar.pas' {frmRelContasPagar},
  URelContasReceber in 'View\Rel\URelContasReceber.pas' {FrmRelContasReceber},
  URelFechamentoCaixa in 'View\Rel\URelFechamentoCaixa.pas' {FrmRelFechamentoCaixa},
  URelPlanoContas in 'View\Rel\URelPlanoContas.pas' {FrmRelPlanoContas},
  URelValoresRecebidos in 'View\Rel\URelValoresRecebidos.pas' {FrmRelValoresRecebidos},
  URelVendaCaixa in 'View\Rel\URelVendaCaixa.pas' {FrmRelVendaCaixa},
  UBemVindo in 'View\UBemVindo.pas' {FrmBemVindo},
  UPrincipal in 'View\UPrincipal.pas' {FrmPrincipal},
  UClassMovimentoCaixa in 'Controller\UClassMovimentoCaixa.pas',
  UClassMovimentoConta in 'Controller\UClassMovimentoConta.pas',
  UClassNaturezaOperacao in 'Controller\UClassNaturezaOperacao.pas',
  UClassOcorrencia in 'Controller\UClassOcorrencia.pas',
  UClassPagamento in 'Controller\UClassPagamento.pas',
  UClassPlanoContas in 'Controller\UClassPlanoContas.pas',
  UClassRecebimento in 'Controller\UClassRecebimento.pas',
  UClassRegiao in 'Controller\UClassRegiao.pas',
  UClassSenhaLiberacao in 'Controller\UClassSenhaLiberacao.pas',
  UClassTabelaPreco in 'Controller\UClassTabelaPreco.pas',
  UMovPagamento in 'View\Mov\UMovPagamento.pas' {FrmMovPagamento},
  UMovRecebimento in 'View\Mov\UMovRecebimento.pas' {FrmMovRecebimento},
  UDMEndereco in 'Model\UDMEndereco.pas' {DMEndereco: TDataModule},
  UClassEndereco in 'Controller\UClassEndereco.pas',
  UManEndereco in 'View\Cad\UManEndereco.pas' {FrmManEndereco},
  UManClienteRede in 'View\Cad\UManClienteRede.pas' {FrmManClienteRede},
  UCadClienteRede in 'View\Cad\UCadClienteRede.pas' {FrmCadClienteRede},
  UClassClienteRede in 'Controller\UClassClienteRede.pas',
  UDMClienteRede in 'Model\UDMClienteRede.pas' {DMClienteRede: TDataModule},
  UManUsuarioMsgSistema in '..\..\Global\Source\View\UManUsuarioMsgSistema.pas' {frmManUsuarioMsgSistema},
  UConfFormulario in '..\..\Global\Source\View\UConfFormulario.pas' {frmConfFormulario},
  UDMClienteBairro in 'Model\UDMClienteBairro.pas' {DMClienteBairro: TDataModule},
  UClassClienteBairro in 'Controller\UClassClienteBairro.pas',
  Vcl.Themes,
  Vcl.Styles,
  UManFxCaixaItem in 'View\Mov\UManFxCaixaItem.pas' {frmManFxCaixaItem},
  UClassControleVersao in '..\..\Global\Source\Controller\UClassControleVersao.pas',
  UDmControleVersao in '..\..\Global\Source\Model\UDmControleVersao.pas' {DMControleVersao: TDataModule},
  UControleVersao in '..\..\Global\Source\View\Mov\UControleVersao.pas' {FrmControleVersao},
  UManSkins in '..\..\Global\Source\View\UManSkins.pas' {frmManSkins},
  UManGerarBoletosAvulso in 'View\Mov\UManGerarBoletosAvulso.pas' {FrmManGerarBoletosAvulso},
  ULoadingNFCe in 'View\Mov\ULoadingNFCe.pas' {FrmLoadingNFCe},
  UManBorderoNegociacaoAlterar in 'View\Mov\UManBorderoNegociacaoAlterar.pas' {frmManBorderoNegociacaoAlterar},
  UManBorderoPagamentoConf in 'View\Mov\UManBorderoPagamentoConf.pas' {frmManBorderoPagamentoConf},
  UManRecebimentoConf in 'View\Mov\UManRecebimentoConf.pas' {frmManRecebimentoConf},
  UCadEmpCliente in 'View\Cad\UCadEmpCliente.pas' {FrmCadEmpCliente},
  UManEmpCliente in 'View\Cad\UManEmpCliente.pas' {FrmManEmpCliente},
  UFtrEmpCliente in 'View\Mov\UFtrEmpCliente.pas' {frmFtrEmpCliente},
  UFrmSplashAbertura in '..\..\Global\Source\View\UFrmSplashAbertura.pas' {FrmSplashAbertura},
  UFrmHome in '..\..\Global\Source\View\UFrmHome.pas' {FrmHome},
  UManDescartaValorRecebimento in 'View\Mov\UManDescartaValorRecebimento.pas' {frmManDescartaValorRecebimento},
  UManConfigBoletoPadrao in '..\..\Global\Source\View\Mov\UManConfigBoletoPadrao.pas' {frmManConfigBoletoPadrao},
  UClassDependente in 'Controller\UClassDependente.pas',
  UDMDependente in 'Model\UDMDependente.pas' {DMDependente: TDataModule},
  UManDependente in 'View\Cad\UManDependente.pas' {frmManDependente},
  UFrmConexoes in '..\..\Global\Source\View\UFrmConexoes.pas' {FrmConexoes},
  UCadDependentes in 'View\Cad\UCadDependentes.pas' {frmCadDependentes},
  UClassDiversos in 'Controller\UClassDiversos.pas',
  UDMDiversos in 'Model\UDMDiversos.pas' {DMDiversos: TDataModule},
  UManEstadoCivil in 'View\Cad\UManEstadoCivil.pas' {frmManEstadoCivil},
  UManParentesco in 'View\Cad\UManParentesco.pas' {frmManParentesco},
  UManProfissao in 'View\Cad\UManProfissao.pas' {frmManProfissao},
  UClassProcedimento in 'Controller\UClassProcedimento.pas',
  UDMProcedimento in 'Model\UDMProcedimento.pas' {DMProcedimento: TDataModule},
  UCadProcedimento in 'View\Cad\UCadProcedimento.pas' {frmCadProcedimento},
  UManProcedimento in 'View\Cad\UManProcedimento.pas' {frmManProcedimento},
  UManImportaArquivoProcedimento in 'View\Cad\UManImportaArquivoProcedimento.pas' {frmManImportaArquivoProcedimento},
  UClassPedidoVenda in 'Controller\UClassPedidoVenda.pas',
  UDMPedidoVenda in 'Model\UDMPedidoVenda.pas' {DMPedidoVenda: TDataModule},
  UMovPedidoVenda in 'View\Mov\UMovPedidoVenda.pas' {FrmMovPedidoVenda},
  UManPedidoVenda in 'View\Mov\UManPedidoVenda.pas' {FrmManPedidoVenda},
  UFtrPedidoVenda in 'View\Mov\UFtrPedidoVenda.pas' {FrmFtrPedidoVenda},
  UManPedidoVendaImprimir in 'View\Mov\UManPedidoVendaImprimir.pas' {FrmManPedidoVendaImprimir},
  UManPedidoVendaConfig in 'View\Mov\UManPedidoVendaConfig.pas' {FrmManPedidoVendaConfig},
  UManTipoGuia in 'View\Cad\UManTipoGuia.pas' {frmManTipoGuia},
  UManPedidoVendaItem in 'View\Mov\UManPedidoVendaItem.pas' {FrmManPedidoVendaItem},
  UCadCaixa in 'View\Cad\UCadCaixa.pas' {frmCadCaixa},
  UMovFechamentoCxFin in 'View\Mov\UMovFechamentoCxFin.pas' {FrmMovFechamentoCxFin},
  UClassTraducao in '..\..\Global\Source\Controller\UClassTraducao.pas',
  UManImportarDados in 'View\Mov\UManImportarDados.pas' {frmManImportarDados},
  UClassSequencial in 'Controller\UClassSequencial.pas',
  UDMSequencial in 'Model\UDMSequencial.pas' {DMSequencial: TDataModule},
  UCadSequencial in 'View\Cad\UCadSequencial.pas' {frmCadSequencial},
  UManSequencial in 'View\Cad\UManSequencial.pas' {frmManSequencial},
  UFrmManTaxaAdesao in 'View\Mov\UFrmManTaxaAdesao.pas' {frmManTaxaAdesao},
  UManGerarCarne in 'View\Mov\UManGerarCarne.pas' {frmManGerarCarne},
  UManEmpresa in '..\..\Global_Hospitalar\Source\View\UManEmpresa.pas' {FrmManEmpresa},
  UManNaturezaOperacao in 'View\Cad\UManNaturezaOperacao.pas' {FrmManNaturezaOperacao},
  UDMCfopGrupo in 'Model\UDMCfopGrupo.pas' {DMCfopGrupo: TDataModule},
  UDMCfop in 'Model\UDMCfop.pas' {DMCFOP: TDataModule},
  UClassCFOP in 'Controller\UClassCFOP.pas',
  UClassProduto in 'Controller\UClassProduto.pas',
  UDMProduto in 'Model\UDMProduto.pas' {DMProduto: TDataModule},
  UClassProdGrupo in 'Controller\UClassProdGrupo.pas',
  UDMProdGrupo in 'Model\UDMProdGrupo.pas' {DMProdGrupo: TDataModule},
  UClassExportarCadastro in 'Controller\UClassExportarCadastro.pas',
  UClassProdMarca in 'Controller\UClassProdMarca.pas',
  UDMProdMarca in 'Model\UDMProdMarca.pas' {DMProdMarca: TDataModule},
  UClassProdSubGrupo in 'Controller\UClassProdSubGrupo.pas',
  UDMProdSubGrupo in 'Model\UDMProdSubGrupo.pas' {DMProdSubGrupo: TDataModule},
  UClassProdLigacao in 'Controller\UClassProdLigacao.pas',
  UDMProdLigacao in 'Model\UDMProdLigacao.pas' {DMProdLigacao: TDataModule},
  UClassProdCor in '..\..\Industrial\Source\Controller\UClassProdCor.pas',
  UDMProdCor in 'Model\UDMProdCor.pas' {DMProdCor: TDataModule},
  UClassUnidadeMedida in 'Controller\UClassUnidadeMedida.pas',
  UClassGrade in 'Controller\UClassGrade.pas',
  UClassGondola in '..\..\Global_Hospitalar\Source\Controller\UClassGondola.pas',
  UClassCFOPGrupo in 'Controller\UClassCFOPGrupo.pas',
  URelMovimentoCaixa in 'View\Rel\URelMovimentoCaixa.pas' {frmRelMovimentoCaixa},
  UClassGlobal in '..\..\Global_Hospitalar\Source\Controller\UClassGlobal.pas',
  URelClienteResumo in 'View\Rel\URelClienteResumo.pas' {frmRelClienteResumo},
  UFrmMovBorderoCobranca in 'View\Mov\UFrmMovBorderoCobranca.pas' {frmMovBorderoCobranca},
  USplash in '..\..\Global\Source\View\USplash.pas' {FrmSplash},
  UFrmMovBorderoCobrancaEmpresa in 'View\Mov\UFrmMovBorderoCobrancaEmpresa.pas' {frmMovBorderoCobrancaEmpresa},
  URelFechamentoEmpresa in 'View\Rel\URelFechamentoEmpresa.pas' {frmRelFechamentoEmpresa},
  URelImprimirBoletoCarne in 'View\Rel\URelImprimirBoletoCarne.pas' {frmRelImprimirBoletoCarne},
  VisualizaImagensDasGuiasAbertas in '..\..\..\..\Global\Source\Controller\VisualizaImagensDasGuiasAbertas.pas',
  RelCarteirinhaPreferencial in 'View\Rel\RelCarteirinhaPreferencial.pas' {frmRelCarteirinhaPreferencial},
  TDI in '..\..\..\..\Global\Source\Controller\TDI.pas',
  UFrmManGraficoMovCarne in 'View\Mov\UFrmManGraficoMovCarne.pas' {frmManGraficoMovCarne},
  UMovBorderoResiduo in 'View\Mov\UMovBorderoResiduo.pas' {FrmMovBorderoResiduo},
  UManBorderoResiduo in 'View\Mov\UManBorderoResiduo.pas' {FrmManBorderoResiduo},
  UCadTaxaAdesao in 'View\Cad\UCadTaxaAdesao.pas' {frmCadTaxaAdesao},
  URelNovosPlanos in 'View\Rel\URelNovosPlanos.pas' {frmRelNovosPlanos},
  UDMClienteRelatorios in 'Model\UDMClienteRelatorios.pas' {DMClienteRelatorios: TDataModule};

{$R *.res}

var
  Handle: HWND;
  ArquivoINI : TIniFile;
  vPodeAbrirEXE: string;

begin

    Application.Initialize;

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

    Application.MainFormOnTaskbar := True;
//    TStyleManager.TrySetStyle('Windows10');

  //    FrmSplashAbertura.pbProgresso.Position := FrmSplashAbertura.pbProgresso.Position + 1;
    //    FrmSplashAbertura.pbProgresso.Refresh;
  TTraducao.ChangeValues;
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMDiversos, DMDiversos);
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMEmpresa, DMEmpresa);
  Application.CreateForm(TDMFormulario, DMFormulario);
  Application.CreateForm(TDMGondola, DMGondola);
  Application.CreateForm(TDMGrafico, DMGrafico);
  Application.CreateForm(TDMLicencas, DMLicencas);
  Application.CreateForm(TDMPais, DMPais);
  Application.CreateForm(TDMRegistroUtilizado, DMRegistroUtilizado);
  Application.CreateForm(TDMUsuario, DMUsuario);
  Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
  Application.CreateForm(TDMAgencia, DMAgencia);
  Application.CreateForm(TDMAuditoria, DMAuditoria);
  Application.CreateForm(TDMBanco, DMBanco);
  Application.CreateForm(TDMBoleto, DMBoleto);
  Application.CreateForm(TDMBorderoBoleto, DMBorderoBoleto);
  Application.CreateForm(TDMBorderoCobranca, DMBorderoCobranca);
  Application.CreateForm(TDMBorderoCompCartao, DMBorderoCompCartao);
  Application.CreateForm(TDMBorderoDeposito, DMBorderoDeposito);
  Application.CreateForm(TDMBorderoFolhaPagto, DMBorderoFolhaPagto);
  Application.CreateForm(TDMBorderoNegociacao, DMBorderoNegociacao);
  Application.CreateForm(TDMBorderoPagamento, DMBorderoPagamento);
  Application.CreateForm(TDMBorderoRecebimento, DMBorderoRecebimento);
  Application.CreateForm(TDMBorderoResiduo, DMBorderoResiduo);
  Application.CreateForm(TDMCaixa, DMCaixa);
  Application.CreateForm(TDMChequeEmitido, DMChequeEmitido);
  Application.CreateForm(TDMChequeRecebido, DMChequeRecebido);
  Application.CreateForm(TDMCliente, DMCliente);
  Application.CreateForm(TDMClienteGrupo, DMClienteGrupo);
  Application.CreateForm(TDMColaborador, DMColaborador);
  Application.CreateForm(TDMColaboradorOcorrencia, DMColaboradorOcorrencia);
  Application.CreateForm(TDMContaBancaria, DMContaBancaria);
  Application.CreateForm(TDMContato, DMContato);
  Application.CreateForm(TDMEstado, DMEstado);
  Application.CreateForm(TDMFechamentoCaixa, DMFechamentoCaixa);
  Application.CreateForm(TDMFechamentoCxFin, DMFechamentoCxFin);
  Application.CreateForm(TDMFeriado, DMFeriado);
  Application.CreateForm(TDMFolhaPagamento, DMFolhaPagamento);
  Application.CreateForm(TDMFolhaPgto, DMFolhaPgto);
  Application.CreateForm(TDMFormaPagto, DMFormaPagto);
  Application.CreateForm(TDMFornecedor, DMFornecedor);
  Application.CreateForm(TDMGerenciamento, DMGerenciamento);
  Application.CreateForm(TDMMovimentoCaixa, DMMovimentoCaixa);
  Application.CreateForm(TDMMovimentoConta, DMMovimentoConta);
  Application.CreateForm(TDMNaturezaOperacao, DMNaturezaOperacao);
  Application.CreateForm(TDMOcorrencia, DMOcorrencia);
  Application.CreateForm(TDMPagamento, DMPagamento);
  Application.CreateForm(TDMPecaCliente, DMPecaCliente);
  Application.CreateForm(TDmPlanoContas, DmPlanoContas);
  Application.CreateForm(TDMRecebimento, DMRecebimento);
  Application.CreateForm(TDMRegiao, DMRegiao);
  Application.CreateForm(TDMSenhaLiberacao, DMSenhaLiberacao);
  Application.CreateForm(TDMTabelaPreco, DMTabelaPreco);
  Application.CreateForm(TDMUnidadeMedida, DMUnidadeMedida);
  Application.CreateForm(TDMVendedor, DMVendedor);
  Application.CreateForm(TDMEndereco, DMEndereco);
  Application.CreateForm(TDMClienteBairro, DMClienteBairro);
  Application.CreateForm(TDMControleVersao, DMControleVersao);
  Application.CreateForm(TDMClienteRede, DMClienteRede);
  Application.CreateForm(TDMDependente, DMDependente);
  Application.CreateForm(TDMProcedimento, DMProcedimento);
  Application.CreateForm(TDMPedidoVenda, DMPedidoVenda);
  Application.CreateForm(TDMSequencial, DMSequencial);
  Application.CreateForm(TDMCfopGrupo, DMCfopGrupo);
  Application.CreateForm(TDMCFOP, DMCFOP);
  Application.CreateForm(TDMProduto, DMProduto);
  Application.CreateForm(TDMProdGrupo, DMProdGrupo);
  Application.CreateForm(TDMProdMarca, DMProdMarca);
  Application.CreateForm(TDMProdSubGrupo, DMProdSubGrupo);
  Application.CreateForm(TDMProdLigacao, DMProdLigacao);
  Application.CreateForm(TDMProdCor, DMProdCor);
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.CreateForm(TfrmCadTaxaAdesao, frmCadTaxaAdesao);
  Application.CreateForm(TfrmRelNovosPlanos, frmRelNovosPlanos);
  Application.CreateForm(TDMClienteRelatorios, DMClienteRelatorios);
  Application.Run;

end.
