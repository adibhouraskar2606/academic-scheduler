
targetScope = 'resourceGroup'

param location string = resourceGroup().location
param environment string = 'dev'
param applicationName string = 'academic-scheduler'

param sqlServerName string
param databaseName string

var appServicePlanName = 'asp-${applicationName}-${environment}'
var webAppName = 'app-${applicationName}-adi-${environment}'

module sqlDatabase 'modules/sql-database.bicep' = {
  name: 'sql-database-reference'
  params: {
    sqlServerName: sqlServerName
    databaseName: databaseName
  }
}

module appService 'modules/app-service.bicep' = {
  name: 'app-service-deployment'
  params: {
    location: location
    appServicePlanName: appServicePlanName
    webAppName: webAppName
    sqlServerFqdn: sqlDatabase.outputs.serverFqdn
    databaseName: sqlDatabase.outputs.databaseName
  }
}

output webAppName string = appService.outputs.webAppName
output webAppUrl string = appService.outputs.webAppUrl
output managedIdentityPrincipalId string = appService.outputs.principalId
