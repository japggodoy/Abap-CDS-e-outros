@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AbapCatalog.sqlViewName: 'ZVW_TOT_HR_PRJ1'

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'CDS CUBO – Total Horas Projeto'

@Metadata.ignorePropagatedAnnotations: true

define view Z_TOTAL_HORAS_PROJETO_CUBE1
  as select from zjypmt_007

{
  key projeto             as Projeto,

      sum(hours_expected) as HoursExpected
}

group by projeto
