@export()
type AppInsightsSettingsType = {
  @description('The name of the Application Insights workspace that will be deployed.')
  appInsightsName: string

  @description('The name of the Log Analytics workspace that will be linked to this Application Insights workspace.')
  logAnalyticsWorkspaceName: string
}

@description('The location that the Application Insights workspace will be deployed')
param location string

@description('The settings for the Application Insights workspace that will be deployed')
param settings AppInsightsSettingsType

@description('The tags that will be applied to the Application Insights workspace')
param tags object

resource logAnalytics 'Microsoft.OperationalInsights/workspaces@2023-09-01' existing = {
  name: settings.logAnalyticsWorkspaceName
}

resource appInsights 'Microsoft.Insights/components@2020-02-02' = {
  name: settings.appInsightsName
  tags: tags
  location: location
  kind: 'web'
  properties: {
    Application_Type: 'web'
    WorkspaceResourceId: logAnalytics.id
  }
}

@description('The name of the Application Insights workspace')
output name string = appInsights.name

@description('The connection string for Application Insights')
output connectionString string = appInsights.properties.ConnectionString

@description('The instrumentation key for Application Insights (legacy)')
output instrumentationKey string = appInsights.properties.InstrumentationKey
