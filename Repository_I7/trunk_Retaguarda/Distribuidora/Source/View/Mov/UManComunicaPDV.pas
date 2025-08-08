unit UManComunicaPDV;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxImageComboBox, dxGDIPlusClasses, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, Vcl.ImgList;

type
  TfrmManComunicaPDV = class(TFrmManPadrao)
    gridTerminais: TcxGrid;
    gridTerminaisDBTableView1: TcxGridDBTableView;
    gridTerminaisLevel1: TcxGridLevel;
    pnl1: TPanel;
    lblTerminais: TLabel;
    mmoInf: TMemo;
    btnAtivar: TBitBtn;
    Image3: TImage;
    img4: TImage;
    Label1: TLabel;
    Label3: TLabel;
    Label2: TLabel;
    gridTerminaisDBTableView1TPDV_NOME: TcxGridDBColumn;
    gridTerminaisDBTableView1TPDV_STATUS_SINCRONIZACAO: TcxGridDBColumn;
    ilSincronizacao: TImageList;
    Image1: TImage;
    Label4: TLabel;
    procedure btnAtivarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControlesTela(Situacao : String);
  public
    { Public declarations }
  end;

var
  frmManComunicaPDV: TfrmManComunicaPDV;

implementation

{$R *.dfm}

uses UClassComunicaPDV, UDMTerminalPDV;

procedure TfrmManComunicaPDV.AjustarControlesTela(Situacao: String);
begin
  btnCancelar.Enabled := (Acao <> 'V');
  btnCancelar.Visible := (Acao <> 'V');
  btnConfirmar.Enabled := (Acao <> 'V');
  btnConfirmar.Visible := (Acao <> 'V');
  btnFechar.Enabled := (Acao = 'V');
  btnFechar.Visible := (Acao = 'V');

  if (Acao = 'ATIVO') then
  begin
    btnAtivar.Enabled := False;
    btnAtivar.Caption := 'Aguarde...';
    mmoInf.Clear;
  end;

  if (Acao = 'INATIVO') then
  begin
    btnAtivar.Enabled := True;
    btnAtivar.Caption := 'Sincronizar';
  end;
end;

procedure TfrmManComunicaPDV.btnAtivarClick(Sender: TObject);
begin
  inherited;
  //COMUNICAÇÃO COM TERMINAIS
  try
    AjustarControlesTela('ATIVO');
    frmManComunicaPDV.mmoInf.Lines.Add('|=============== INÍCIO DA SINCRONIZAÇÃO ===============|');

    UClassComunicaPDV.ImportarDados;

  finally
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('|--------------- DADOS ATUALIZADOS COM SUCESSO ---------------|');
    frmManComunicaPDV.mmoInf.Lines.Add('');
    frmManComunicaPDV.mmoInf.Lines.Add('|=============== FIM DA SINCRONIZAÇÃO ===============|');
    AjustarControlesTela('INATIVO');
  end;
end;

procedure TfrmManComunicaPDV.btnFecharClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManComunicaPDV.FormShow(Sender: TObject);
begin
  inherited;
  Acao := 'V';
  AjustarControlesTela('INATIVO');
  UClassComunicaPDV.AbrirQueryLista;
end;

end.
