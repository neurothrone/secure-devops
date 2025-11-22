metadata name = 'Team SecureDevOps Infra'
metadata author = 'Team SDO'
metadata description = 'Infrastructure resources for SecureDevOps project'

// !: --- Imports ---
import { LogAnalyticsSettingsType } from 'modules/log-analytics.bicep'
import { AppInsightsSettingsType } from 'modules/app-insights.bicep'
import { ContainerRegistrySettingsType } from 'modules/container-registry.bicep'
import { ContainerAppEnvironmentSettingsType } from 'modules/container-app-env.bicep'
import { BackendSettingsType } from 'modules/backend.bicep'

// !: --- Parameters ---
@description('The location to deploy all resources')
param location string = resourceGroup().location

@description('The settings for the Log Analytics workspace that will be deployed')
param logAnalyticsSettings LogAnalyticsSettingsType

@description('The settings for the Application Insights workspace that will be deployed')
param appInsightsSettings AppInsightsSettingsType

@description('The settings for the Container Registry that will be deployed')
param containerRegistrySettings ContainerRegistrySettingsType

@description('The settings for the Container App Environment that will be deployed')
param containerAppEnvironmentSettings ContainerAppEnvironmentSettingsType

@description('Whether to use a placeholder image in the Container Registry for initial setup')
param usePlaceHolderImage bool

@description('The settings for the Backend Container App that will be deployed')
param backendSettings BackendSettingsType

@description('Optional backend overrides (partial allowed)')
param backendOverrides object = {}

@description('Tags to be applied to all resources')
param tags object = {}

// !: --- Modules ---
module logAnalyticsModule 'modules/log-analytics.bicep' = {
  name: 'logAnalyticsModule'
  params: {
    location: location
    settings: logAnalyticsSettings
    tags: tags
  }
}

module appInsightsModule 'modules/app-insights.bicep' = {
  name: 'appInsightsModule'
  params: {
    location: location
    settings: appInsightsSettings
    tags: tags
  }
  dependsOn: [
    logAnalyticsModule
  ]
}

module containerRegistryModule 'modules/container-registry.bicep' = {
  name: 'containerRegistryModule'
  params: {
    location: location
    settings: containerRegistrySettings
    tags: tags
  }
}

module containerAppEnvironmentModule 'modules/container-app-env.bicep' = {
  name: 'containerAppEnvironmentModule'
  params: {
    location: location
    settings: containerAppEnvironmentSettings
    tags: tags
  }
  dependsOn: [
    logAnalyticsModule
    containerRegistryModule
  ]
}

@description('Module to import a placeholder image into the Container Registry if specified')
module acrImportImage 'br/public:deployment-scripts/import-acr:3.0.1' = if (usePlaceHolderImage) {
  name: 'importContainerImageModule'
  params: {
    location: location
    acrName: containerRegistrySettings.containerRegistryName
    images: array('mcr.microsoft.com/azuredocs/containerapps-helloworld:latest')
    managedIdentityName: 'mi-acr-import'
  }
  dependsOn: [
    containerRegistryModule
  ]
}

module backendModule 'modules/backend.bicep' = {
  name: 'backendModule'
  params: {
    location: location
    appInsightsConnectionString: appInsightsModule.outputs.connectionString
    settings: union(backendSettings, backendOverrides)
    tags: tags
  }
  dependsOn: [
    appInsightsModule
    containerRegistryModule
    containerAppEnvironmentModule
    acrImportImage
  ]
}
