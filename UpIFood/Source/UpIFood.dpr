program UpIFood;

uses
  Vcl.Forms,
  Vcl.Dialogs,
  System.SysUtils,
  Windows,
  UFrmPrincipal in 'UFrmPrincipal.pas' {FrmPrincipal},
  UConfEstacao in '..\..\Global\Source\View\UConfEstacao.pas' {FrmConfEstacao},
  UClassGlobal in 'Class\UClassGlobal.pas',
  UMsgBoxUP in '..\..\Global\Source\View\UMsgBoxUP.pas' {FrmMsgBoxUP},
  UClassSelecionarDB in '..\..\Global\Source\Controller\UClassSelecionarDB.pas',
  UManBD in '..\..\Global\Source\View\UManBD.pas' {FrmManBD},
  USelecionarBD in '..\..\Global\Source\View\USelecionarBD.pas' {FrmSelecionarBD},
  UClassUsuPerfil in '..\..\Global\Source\Controller\UClassUsuPerfil.pas',
  UDMUsuPerfil in '..\..\Global\Source\Model\UDMUsuPerfil.pas' {DMUsuarioPerfil: TDataModule},
  ULoginRevenda in '..\..\Global\Source\View\ULoginRevenda.pas' {FrmLoginRevenda},
  USerialLicenca in '..\..\Global\Source\View\USerialLicenca.pas' {FrmSerialLicenca},
  UDMCidade in '..\..\Global\Source\Model\UDMCidade.pas' {DMCidade: TDataModule},
  ULogin in 'View\ULogin.pas' {FrmLogin},
  UDMLicencas in '..\..\Global\Source\Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UClassFormulario in '..\..\Global\Source\Controller\UClassFormulario.pas',
  UDMFormulario in '..\..\Global\Source\Model\UDMFormulario.pas' {DMFormulario: TDataModule},
  UConfIFood in 'View\UConfIFood.pas' {FrmConfIFood},
  UDMIFood in 'Model\UDMIFood.pas' {DMIFOOD: TDataModule},
  iFood.Pedidos in 'Api\iFood.Pedidos.pas',
  iFood.Polling in 'Api\iFood.Polling.pas',
  iFood.Restaurante in 'Api\iFood.Restaurante.pas',
  iFood.Types in 'Api\iFood.Types.pas',
  iFood.Utils in 'Api\iFood.Utils.pas',
  iFoodManager in 'Api\iFoodManager.pas',
  UClassIfood in 'Class\UClassIfood.pas',
  UDetalharPedido in 'View\UDetalharPedido.pas' {FrmDetalharPedido},
  UClassPedidoVenda in 'Class\UClassPedidoVenda.pas',
  UDMPedidoVenda in 'Model\UDMPedidoVenda.pas' {DMPedidoVenda: TDataModule},
  UGeradorRelatorio in 'Class\UGeradorRelatorio.pas',
  UDMGeradorRelatorios in 'Model\UDMGeradorRelatorios.pas' {DMGeradorRelatorios: TDataModule},
  Vcl.Consts in '..\..\Global\Source\Controller\Vcl.Consts.pas',
  UFrmAlterarPedido in 'View\UFrmAlterarPedido.pas' {FrmAlterarPedido},
  UFrmTipoCanc in 'View\UFrmTipoCanc.pas' {FrmTipoCanc},
  UDMTabelaPreco in 'Model\UDMTabelaPreco.pas' {DMTabelaPreco: TDataModule},
  UClassTabelaPreco in 'Class\UClassTabelaPreco.pas',
  UntPesquisar in 'View\UntPesquisar.pas' {FrmPesquisar},
  USplash in '..\..\Global\Source\View\USplash.pas' {FrmSplash},
  UFrmSplashAbertura in '..\..\Global\Source\View\UFrmSplashAbertura.pas' {FrmSplashAbertura},
  UClassCidade in 'Class\UClassCidade.pas',
  UFrmMotivo in 'View\UFrmMotivo.pas' {FrmManMotivo},
  UFrmInterrupcao in 'View\UFrmInterrupcao.pas' {FrmInterrupcao},
  frm_relatorios in 'View\frm_relatorios.pas' {FrmRelatorios},
  UClassLicencas in 'Class\UClassLicencas.pas',
  UDMBase in 'Model\UDMBase.pas' {DMBase: TDataModule},
  iFood.Entrega in 'Api\iFood.Entrega.pas';

{$R *.res}

begin
//  SetEurekaLogState(False);
//  SetEurekaLogStateInThread(0, False);
//  DisableMemLeaksRegistering;

  Application.Initialize;
  Application.MainFormOnTaskbar := True;

  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMUsuarioPerfil, DMUsuarioPerfil);
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMLicencas, DMLicencas);
  Application.CreateForm(TDMFormulario, DMFormulario);
  Application.CreateForm(TDMIFOOD, DMIFOOD);
  Application.CreateForm(TDMPedidoVenda, DMPedidoVenda);
  Application.CreateForm(TDMGeradorRelatorios, DMGeradorRelatorios);
  Application.CreateForm(TDMTabelaPreco, DMTabelaPreco);
  Application.CreateForm(TFrmPrincipal, FrmPrincipal);
  Application.Run;

end.







