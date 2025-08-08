unit UnitfrmGeradorRelatorioDesigner;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  frxDesgn, frxClass, frxPreview, ComCtrls, Menus, frxCrypt, frxGZip, frxDCtrl,
  frxGradient, frxChBox, frxCross, frxRich, frxOLE, frxBarcode,
  frxChart, FireDAC.Comp.Client,
  frxFDComponents, FireDAC.Stan.StorageBin, ACBrBase, ACBrEnterTab;

type
  TfrmGeradorRelatorioDesigner = class(TForm)
    PC_Relatorio: TPageControl;
    DesignerSheet: TTabSheet;
    PreviewSheet: TTabSheet;
    frxPreview1: TfrxPreview;
    frxReport1: TfrxReport;
    frxDesigner: TfrxDesigner;
    MM_Principal: TMainMenu;
    File1: TMenuItem;
    SaveMI: TMenuItem;
    N1: TMenuItem;
    PagesettingsMI: TMenuItem;
    N2: TMenuItem;
    ExitMI: TMenuItem;
    Edit1: TMenuItem;
    UndoMI: TMenuItem;
    RedoMI: TMenuItem;
    N3: TMenuItem;
    CutMI: TMenuItem;
    CopyMI: TMenuItem;
    PasteMI: TMenuItem;
    N4: TMenuItem;
    DeleteMI: TMenuItem;
    DeletePageMI: TMenuItem;
    SelectAllMI: TMenuItem;
    GroupMI: TMenuItem;
    UngroupMI: TMenuItem;
    EditMI: TMenuItem;
    N5: TMenuItem;
    BringtoFrontMI: TMenuItem;
    SendtoBackMI: TMenuItem;
    N6: TMenuItem;
    FindMI: TMenuItem;
    ReplaceMI: TMenuItem;
    FindNextMI: TMenuItem;
    Report1: TMenuItem;
    DataMI: TMenuItem;
    VariablesMI: TMenuItem;
    StylesMI: TMenuItem;
    ReportOptionsMI: TMenuItem;
    View1: TMenuItem;
    ToolbarsMI: TMenuItem;
    N7: TMenuItem;
    RulersMI: TMenuItem;
    GuidesMI: TMenuItem;
    DeleteGuidesMI: TMenuItem;
    N8: TMenuItem;
    OptionsMI: TMenuItem;
    StandardMI: TMenuItem;
    TextMI: TMenuItem;
    FrameMI: TMenuItem;
    AlignmentPaletteMI: TMenuItem;
    ObjectInspectorMI: TMenuItem;
    DataTreeMI: TMenuItem;
    ReportTreeMI: TMenuItem;
    N9: TMenuItem;
    NewPageMI: TMenuItem;
    NewDialogMI: TMenuItem;
    frxBarCodeObject1: TfrxBarCodeObject;
    frxOLEObject1: TfrxOLEObject;
    frxRichObject1: TfrxRichObject;
    frxCrossObject1: TfrxCrossObject;
    frxCheckBoxObject1: TfrxCheckBoxObject;
    frxGradientObject1: TfrxGradientObject;
    frxDialogControls1: TfrxDialogControls;
    frxGZipCompressor1: TfrxGZipCompressor;
    frxCrypt1: TfrxCrypt;
    sbHint: TStatusBar;
    ExportararquivoRelatrio1: TMenuItem;
    SaveDialog1: TSaveDialog;
    ImportararquivoRelatrio1: TMenuItem;
    OpenDialog1: TOpenDialog;
    FDStanStorageBinLink1: TFDStanStorageBinLink;
    procedure MostraHint(Sender: TObject);
    procedure SalvaRelatorio;
    procedure FormShow(Sender: TObject);
    procedure PC_RelatorioChange(Sender: TObject);
    procedure ExitMIClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure SaveMIClick(Sender: TObject);
    procedure ExportararquivoRelatrio1Click(Sender: TObject);
    procedure ImportararquivoRelatrio1Click(Sender: TObject);
    function frxReport1UserFunction(const MethodName: string;
      var Params: Variant): Variant;
  private
    { Private declarations }
  public
    CodigoForm: Integer;
    //1: Gerador de Relatorio
    //2: Layout do Boleto
  end;

var
  frmGeradorRelatorioDesigner: TfrmGeradorRelatorioDesigner;

implementation

{$R *.DFM}

uses frxRes, SqlExpr, UDMBase, UDMGeradorRelatorios, UClassGlobal;

procedure TfrmGeradorRelatorioDesigner.MostraHint(Sender: TObject);
begin
  SBHint.Panels[0].text := Application.Hint;//joga o hint para aparecer no statusbar
end;

procedure TfrmGeradorRelatorioDesigner.SalvaRelatorio;
var
  FileName: string;
  stRelatorio: TFileStream;
  Trans: TFDTransaction;
begin
  case CodigoForm of
    1:begin
      Screen.Cursor := crSQLWait;
      FileName := ExtractFilePath(Application.ExeName) + 'Rel.fr3';
      frxReport1.SaveToFile(FileName);
      stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
      DMGeradorRelatorios.fdqry_relatorios.Edit;
      Try
        DMGeradorRelatorios.fdqry_relatoriosARQUIVO.LoadFromStream( stRelatorio );
        DMGeradorRelatorios.fdqry_relatoriosULTIMA_ALTERACAO.AsDateTime := getNow();
      Finally
        stRelatorio.Free;
      End;
      if not DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.starttransaction;// Inicio a transacao
      try
        DMGeradorRelatorios.fdqry_relatorios.post;
        DMGeradorRelatorios.fdtrnsRel.CommitRetaining;
      except
        if DMGeradorRelatorios.fdtrnsRel.Active then
          DMGeradorRelatorios.fdtrnsRel.Rollback;
      end;
      Screen.Cursor := crDefault;
    end;
    2:begin
      Screen.Cursor := crSQLWait;
      FileName := ExtractFilePath(Application.ExeName) + 'Boleto.fr3';
      frxReport1.SaveToFile(FileName);
      stRelatorio := TFileStream.Create( FileName, fmOpenRead or fmShareDenyWrite );
      Try
//        Form1.cds_ConfigGlobalARQUIVOBOLETO.LoadFromStream( stRelatorio );
      Finally
        stRelatorio.Free;
      End;
      if not DMGeradorRelatorios.fdtrnsRel.Active then
        DMGeradorRelatorios.fdtrnsRel.StartTransaction;// Inicio a transacao
      try
        DMGeradorRelatorios.fdtrnsRel.CommitRetaining;
      except
        if DMGeradorRelatorios.fdtrnsRel.Active then
          DMGeradorRelatorios.fdtrnsRel.Rollback;
      end;

      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmGeradorRelatorioDesigner.FormShow(Sender: TObject);
var
  Designer: TfrxDesignerForm;
begin
  // prevent saving/restoring a report when previewing. This will destroy
  // objects that are loaded in the designer and will lead to AV.
  frxReport1.EngineOptions.DestroyForms := False;
  // Funções
  frxReport1.AddFunction('function valorPorExtenso(Vlr: Real): string', 'Minhas Funções', 'Retorna valor por extenso');
  frxReport1.AddFunction('function FrFileExists(FileName : string):boolean', 'Minhas Funções', 'Verifica se Existe Arquivo');
  frxReport1.AddFunction('procedure ExecutarSQL(var Sql: string)', 'Minhas Funções', 'Executa Comando SQL');
  frxReport1.Variables.Clear;
  frxReport1.Variables[' ' + 'Dados Empresa'] := '';
  frxReport1.Variables['RazaoSocial'] := QuotedStr(TGlobal.GetInstance.EmpRazao_social);
  frxReport1.Variables['NomeFantasia'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
  frxReport1.Variables['CNPJ'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CNPJ', TGlobal.GetInstance.EmpCnpj));
  frxReport1.Variables['IE'] := QuotedStr(TGlobal.GetInstance.EmpIe);
  frxReport1.Variables['Endereco'] := QuotedStr(TGlobal.GetInstance.EmpEndereco);
  frxReport1.Variables['Numero'] := QuotedStr(TGlobal.GetInstance.EmpNumero);
  frxReport1.Variables['Bairro'] := QuotedStr(TGlobal.GetInstance.EmpBairro);
  frxReport1.Variables['CEP'] := QuotedStr(TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep));
  frxReport1.Variables['Cidade'] := QuotedStr(TGlobal.GetInstance.CidNome);
  frxReport1.Variables['Uf'] := QuotedStr(TGlobal.GetInstance.EstSigla);
  frxReport1.Variables['Telefone'] := QuotedStr(TGlobal.GetInstance.EmpTelefone);
  frxReport1.Variables['Celular'] := QuotedStr(TGlobal.GetInstance.EmpCelular);
  frxReport1.Variables['Fax'] := QuotedStr(TGlobal.GetInstance.EmpFax);
  frxReport1.Variables['Email'] := QuotedStr(TGlobal.GetInstance.EmpEmail);
  frxReport1.Variables['CodigoEmpresa']  := QuotedStr(IntToStr(TGlobal.GetInstance.EmpId));
  frxReport1.Variables[' ' + 'Dados Registro'] := '';
  frxReport1.Variables['ID'] := '0';
  frxReport1.Variables['ID2'] := '0';
  frxReport1.Variables['VARIOSID'] := '0';
  frxReport1.Variables[' ' + 'Dados Usuario'] := '';
  frxReport1.Variables['IdUsuarioLogado'] := QuotedStr(InTToStr(TGlobal.GetInstance.UsuId));
  frxReport1.Variables['NomeUsuarioLogado'] := QuotedStr(TGlobal.GetInstance.UsuNome);
  frxReport1.Variables['IdVendedorUsuarioLogado'] := QuotedStr(InTToStr(TGlobal.GetInstance.UsuVendedor));
  frxReport1.Variables['TelaOrigem'] := 'GeradorRelatorios';

  //frxReport1.Variables.AddVariable('Variáveis', 'IdUsuarioLogado', TGlobal.GetInstance.UsuId);
  //frxReport1.Variables.AddVariable('Variáveis', 'NomeUsuarioLogado', TGlobal.GetInstance.UsuNome);
  //frxReport1.Variables.AddVariable('Variáveis', 'IdVendedorUsuarioLogado', TGlobal.GetInstance.UsuVendedor);



  // set the custom preview
  frxReport1.Preview := frxPreview1;
  // display the designer
  frxReport1.DesignReportInPanel(DesignerSheet);

  // set FR images for our menu
  MM_Principal.Images := frxResources.MainButtonImages;
  // get the reference to the Designer
  Designer := TfrxDesignerForm(frxReport1.Designer);

  // assign FR actions to our menu items
  NewPageMI.Action := Designer.NewPageCmd;
  NewDialogMI.Action := Designer.NewDialogCmd;
  PageSettingsMI.Action := Designer.PageSettingsCmd;

  UndoMI.Action := Designer.UndoCmd;
  RedoMI.Action := Designer.RedoCmd;
  CutMI.Action := Designer.CutCmd;
  CopyMI.Action := Designer.CopyCmd;
  PasteMI.Action := Designer.PasteCmd;
  DeleteMI.Action := Designer.DeleteCmd;
  DeletePageMI.Action := Designer.DeletePageCmd;
  SelectAllMI.Action := Designer.SelectAllCmd;
  GroupMI.Action := Designer.GroupCmd;
  UngroupMI.Action := Designer.UngroupCmd;
  EditMI.Action := Designer.EditCmd;
  FindMI.Action := Designer.FindCmd;
  ReplaceMI.Action := Designer.ReplaceCmd;
  FindNextMI.Action := Designer.FindNextCmd;
  BringtoFrontMI.Action := Designer.BringToFrontCmd;
  SendtoBackMI.Action := Designer.SendToBackCmd;

  DataMI.Action := Designer.ReportDataCmd;
  VariablesMI.Action := Designer.VariablesCmd;
  StylesMI.Action := Designer.ReportStylesCmd;
  ReportOptionsMI.Action := Designer.ReportOptionsCmd;

  ToolbarsMI.Action := Designer.ToolbarsCmd;
  StandardMI.Action := Designer.StandardTBCmd;
  TextMI.Action := Designer.TextTBCmd;
  FrameMI.Action := Designer.FrameTBCmd;
  AlignmentPaletteMI.Action := Designer.AlignTBCmd;
  ObjectInspectorMI.Action := Designer.InspectorTBCmd;
  DataTreeMI.Action := Designer.DataTreeTBCmd;
  ReportTreeMI.Action := Designer.ReportTreeTBCmd;
  RulersMI.Action := Designer.ShowRulersCmd;
  GuidesMI.Action := Designer.ShowGuidesCmd;
  // ATT DELPHI
//  DeleteGuidesMI.Action := Designer.DeleteGuidesCmd;
  OptionsMI.Action := Designer.OptionsCmd;

  PC_Relatorio.ActivePage := DesignerSheet;

//  if CodigoForm = 1 then
//    Caption := 'Gerador de Relatórios - [' +
//               frmGeradorRelatorio.lvRelatorios.Items.Item[frmGeradorRelatorio.lvRelatorios.ItemIndex].Caption + ']'
//  else if CodigoForm = 2 then
//    Caption := 'Gerador de Relatórios - [Layout do Boleto Bancário]';
end;

function TfrmGeradorRelatorioDesigner.frxReport1UserFunction(
  const MethodName: string; var Params: Variant): Variant;
begin
  if MethodName = 'valorPorExtenso' then
    Result := TGlobal.getInstance.valorPorExtenso(Params[0]);
  if MethodName = 'FrFileExists' then
    Result := TGlobal.getInstance.FrFileExists(Params[0]);
end;

procedure TfrmGeradorRelatorioDesigner.PC_RelatorioChange(Sender: TObject);
begin
  if PC_Relatorio.ActivePage = PreviewSheet then
    frxReport1.PrepareReport;
end;

procedure TfrmGeradorRelatorioDesigner.SaveMIClick(Sender: TObject);
begin
  SalvaRelatorio;
end;

procedure TfrmGeradorRelatorioDesigner.ExitMIClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmGeradorRelatorioDesigner.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Trans: TTransactionDesc;
begin
  if frxReport1.Modified then
  begin
    if MessageBox(0, 'Deseja salvar as modificações?','Confirmação',  mb_yesno) = id_yes then
    begin
      SalvaRelatorio;
    end;
  end;
  SalvaRelatorio;
  frxreport1.Designer.Close;
  frxreport1.Clear;
end;

procedure TfrmGeradorRelatorioDesigner.FormCreate(Sender: TObject);
begin
  frxReport1.IniFile := ExtractFilePath(Application.ExeName) + 'config.ini';
end;

procedure TfrmGeradorRelatorioDesigner.ExportararquivoRelatrio1Click(
  Sender: TObject);
begin
SaveDialog1.InitialDir := ExtractFilePath(Application.ExeName);
If SaveDialog1.Execute then
  FRXREport1.SaveToFile(SaveDialog1.FileName);
end;

procedure TfrmGeradorRelatorioDesigner.ImportararquivoRelatrio1Click(
  Sender: TObject);
begin
OpenDialog1.InitialDir := ExtractFilePath(Application.ExeName);
If OpenDialog1.Execute then
  FRXREport1.LoadFromFile(OpenDialog1.FileName);
end;

end.
