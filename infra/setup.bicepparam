using 'main.bicep'

param logAnalyticsSettings = {
  logAnalyticsWorkspaceName: 'law-sdo-prod'
}

param appInsightsSettings = {
  appInsightsName: 'appi-sdo-prod'
  logAnalyticsWorkspaceName: logAnalyticsSettings.logAnalyticsWorkspaceName
}

param containerRegistrySettings = {
  containerRegistryName: 'acrsdoprod'
}

param containerAppEnvironmentSettings = {
  containerAppEnvironmentName: 'cae-sdo-prod'
  containerRegistryName: containerRegistrySettings.containerRegistryName
  logAnalyticsWorkspaceName: logAnalyticsSettings.logAnalyticsWorkspaceName
}

param usePlaceHolderImage = true

param backendSettings = {
  backendContainerAppName: 'ca-sdo-backend'
  backendImageName: 'acrsdoprod.azurecr.io/azuredocs/containerapps-helloworld:latest'
  backendRevisionSuffix: ''
  containerAppEnvironmentName: containerAppEnvironmentSettings.containerAppEnvironmentName
  containerRegistryName: containerRegistrySettings.containerRegistryName
}

param tags = {
  environment: 'prod'
  owner: 'Team SDO'
  project: 'project-sdo'
  costCenter: 'IT'
  deployedBy: 'Bicep'
}
