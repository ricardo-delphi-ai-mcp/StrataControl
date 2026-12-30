program StrataControl;

{$APPTYPE GUI}

uses
  Vcl.Forms,
  UnidadeStrataCaminhos in 'UnidadeStrataCaminhos.pas',
  UnidadeStrataControl in 'UnidadeStrataControl.pas' {fFormularioStrataControl},
  UnidadeStrataDialogos in 'UnidadeStrataDialogos.pas',
  UnidadeStrataHttp in 'UnidadeStrataHttp.pas',
  UnidadeStrataPaleta in 'UnidadeStrataPaleta.pas',
  UnidadeStrataProcessos in 'UnidadeStrataProcessos.pas',
  UnidadeStrataTipos in 'UnidadeStrataTipos.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Controle Strata / PolyStrata';
 Application.CreateForm(TfFormularioStrataControl, FormularioStrataControl);
  Application.Run;
end.
