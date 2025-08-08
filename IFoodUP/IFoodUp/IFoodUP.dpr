program IFoodUP;

uses
  Vcl.Forms,
  Windows,
  uTInject.ConfigCEF,
  Web.WebReq,
  IdHTTPWebBrokerBridge,
  u_principal in 'u_principal.pas' {FrmScravUP},
  uBotConversa in '..\uBotConversa.pas',
  uBotGestor in '..\uBotGestor.pas',
  uBotDAO in '..\uBotDAO.pas' {BotDAO: TDataModule},
  uBlackList in '..\uBlackList.pas' {frmBlackList},
  uPedidos in '..\uPedidos.pas' {frmPedidos},
  uItemPedido in '..\uItemPedido.pas' {frmItemPedido},
  FrmPrincipalDS in '..\FrmPrincipalDS.pas' {FrmServidor},
  Funcoes in '..\Funcoes.pas',
  u_principalSMS in '..\u_principalSMS.pas' {FrmWhastUP},
  UDMBase in '..\Model\UDMBase.pas' {DMBase: TDataModule},
  UDMGeradorRelatorios in '..\Model\UDMGeradorRelatorios.pas' {DMGeradorRelatorios: TDataModule},
  UClassGlobal in '..\Class\UClassGlobal.pas',
  UGeradorRelatorio in '..\Class\UGeradorRelatorio.pas',
  WebModule in '..\WebModule.pas' {WebModule1: TWebModule},
  frm_relatorios in 'frm_relatorios.pas' {FrmRelatorios},
  uMenu in 'IfoodUP\IFoodUP\uMenu.pas' {frmMenu},
  iFood.Pedidos in 'IfoodUP\Units iFood\iFood.Pedidos.pas',
  iFood.Polling in 'IfoodUP\Units iFood\iFood.Polling.pas',
  iFood.Restaurante in 'IfoodUP\Units iFood\iFood.Restaurante.pas',
  iFood.Types in 'IfoodUP\Units iFood\iFood.Types.pas',
  iFood.Utils in 'IfoodUP\Units iFood\iFood.Utils.pas',
  iFoodManager in 'IfoodUP\Units iFood\iFoodManager.pas';

{$R *.res}

begin
  If not GlobalCEFApp.StartMainProcess then
     Exit;
  if WebRequestHandler <> nil then
    WebRequestHandler.WebModuleClass := WebModuleClass;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmServidor, FrmServidor);
  Application.CreateForm(TFrmScravUP, FrmScravUP);
  Application.CreateForm(TBotDAO, BotDAO);
  Application.CreateForm(TfrmBlackList, frmBlackList);
  Application.CreateForm(TfrmPedidos, frmPedidos);
  Application.CreateForm(TfrmItemPedido, frmItemPedido);
  Application.CreateForm(TFrmWhastUP, FrmWhastUP);
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMGeradorRelatorios, DMGeradorRelatorios);
  Application.CreateForm(TFrmRelatorios, FrmRelatorios);
  Application.CreateForm(TfrmMenu, frmMenu);
  Application.Run;
end.
