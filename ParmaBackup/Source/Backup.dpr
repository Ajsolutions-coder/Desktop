program Backup;

//{$R 'Resource\Manifest.RES'}

uses
  Vcl.Forms,
  Vcl.Dialogs,
  Winapi.Windows,
  UPrincipalForm in 'View\UPrincipalForm.pas' {frmPrincipalForm},
  UClassGlobal in 'Controler\UClassGlobal.pas',
  UClassCompactacao in 'Controler\UClassCompactacao.pas',
  UBemVindo in '..\..\ParmaDistribuidora\Source\View\UBemVindo.pas' {FrmBemVindo},
  UClassAtivacao in '..\..\Global\Source\Controller\UClassAtivacao.pas',
  UManSolicitaLicenca in '..\..\Global\Source\View\UManSolicitaLicenca.pas' {FrmManSolicitaLicenca},
  UDMBase in 'Model\UDMBase.pas' {DMBase: TDataModule},
  UConfEstacao in 'View\Mov\UConfEstacao.pas' {FrmConfEstacao},
  UDMBackup in 'Model\UDMBackup.pas' {DMBackup: TDataModule},
  UDMEmpresa in 'Model\UDMEmpresa.pas' {DMEmpresa: TDataModule},
  UClassEmpresa in 'Controler\UClassEmpresa.pas',
  UClassCidade in 'Controler\UClassCidade.pas',
  UClassEstado in 'Controler\UClassEstado.pas',
  UDMCidade in 'Model\UDMCidade.pas' {DMCidade: TDataModule},
  UClassPais in 'Controler\UClassPais.pas',
  UDMPais in 'Model\UDMPais.pas' {DMPais: TDataModule},
  UClassLicencas in 'Controler\UClassLicencas.pas',
  UDMLicencas in 'Model\UDMLicencas.pas' {DMLicencas: TDataModule},
  UManUsuarioMsgSistema in 'View\Mov\UManUsuarioMsgSistema.pas' {frmManUsuarioMsgSistema},
  UDMEstado in 'Model\UDMEstado.pas' {DMEstado: TDataModule},
  UManEmpresa in 'View\Cad\UManEmpresa.pas' {FrmManEmpresa},
  UManConsultaCPF in 'View\Mov\UManConsultaCPF.pas' {FrmManConsultaCPF},
  UClassBackup in 'Controler\UClassBackup.pas',
  UManConfiguracao in 'View\Cad\UManConfiguracao.pas' {frmManConfiguracao},
  UManAgendamento in 'View\Cad\UManAgendamento.pas' {frmManAgendamento},
  UManPadrao in 'View\Mov\UManPadrao.pas' {FrmManPadrao},
  UClassControleVersao in 'Controler\UClassControleVersao.pas',
  UDmControleVersao in 'Model\UDmControleVersao.pas' {DMControleVersao: TDataModule},
  UControleVersao in 'View\Mov\UControleVersao.pas' {FrmControleVersao},
  UDMImportarDados in 'Model\UDMImportarDados.pas' {DMImportarDados: TDataModule},
  UManConsultaCNPJ in '..\..\Global\Source\View\UManConsultaCNPJ.pas' {FrmManConsultaCNPJ},
  UClassTraducao in '..\..\Global\Source\Controller\UClassTraducao.pas';

{$R *.res}

var
  Handle: HWND;
  vPodeAbrirEXE: string;

begin
  Application.Initialize;

  Handle := FindWindow('TFrmPrincipalForm', nil);

  if (Handle <> 0) then
  begin
    MessageDlg('Sistema, já esta em execução.', mtWarning, [mbOK], 0);
    if not ISWindowVisible(Handle) then
      showWindow (Handle, SW_HIDE);
    setForegroundWindow(Handle);
    Application.Terminate;
    Exit;
  end;

  TTraducao.ChangeValues;
  Application.MainFormOnTaskbar := True;
  Application.ShowMainForm := False;
  Application.CreateForm(TDMBase, DMBase);
  Application.CreateForm(TDMControleVersao, DMControleVersao);
  Application.CreateForm(TDMBackup, DMBackup);
  Application.CreateForm(TDMEmpresa, DMEmpresa);
  Application.CreateForm(TDMCidade, DMCidade);
  Application.CreateForm(TDMLicencas, DMLicencas);
  Application.CreateForm(TDMPais, DMPais);
  Application.CreateForm(TDMImportarDados, DMImportarDados);
  Application.CreateForm(TDMEstado, DMEstado);
  Application.CreateForm(TfrmPrincipalForm, frmPrincipalForm);
  Application.Run;
end.
