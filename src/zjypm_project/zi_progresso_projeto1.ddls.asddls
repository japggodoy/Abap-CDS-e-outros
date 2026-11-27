@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AbapCatalog.sqlViewName: 'ZI_PROG_PROJECT1'

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'CDS Interface – Progresso Projeto'

@Metadata.ignorePropagatedAnnotations: true

define view ZI_PROGRESSO_PROJETO1
  as select from zi_projects as p

  association [1..1] to Z_TOTAL_HORAS_APONTADA_PROJ1 as _thap on $projection.Id = _thap.Projeto
  association [1..1] to Z_TOTAL_HORAS_PROJETO_CUBE1  as _thp  on $projection.Id = _thp.Projeto

{
      @EndUserText.label: 'ID'
      @EndUserText.quickInfo: 'ID'
  key Id,

      @EndUserText.label: 'Titulo'
      @EndUserText.quickInfo: 'Titulo'
      Titulo,

      @EndUserText.label: 'Total Horas Apontadas'
      @EndUserText.quickInfo: 'Total Horas Apontadas'
      _thap.HorasApontadas as TotalHorasApontadas,

      @EndUserText.label: 'Total Horas'
      @EndUserText.quickInfo: 'Tota lHoras'
      _thp.HoursExpected   as TotalHoras,

      @EndUserText.label: 'Progresso'
      @EndUserText.quickInfo: 'Progresso'
      cast(
         cast(_thap.HorasApontadas * 100 as abap.decfloat34) /
         cast(_thp.HoursExpected as abap.decfloat34)
         as abap.int1)     as Progresso,

      /* Associations */
      _thap,
      _thp
}
