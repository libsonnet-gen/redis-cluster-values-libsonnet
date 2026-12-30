{
  cluster: {
    externalAccess: {
      service: {
        // Transforms each element using the function f.
        mapLoadBalancerIP(f): { cluster+: { externalAccess+: { service+: { loadBalancerIP: std.map(f, super.loadBalancerIP) } } } },
        // Transforms each element using the function f.
        mapLoadBalancerSourceRanges(f): { cluster+: { externalAccess+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } } },
        // Annotations to add to the services used to expose every Pod of the Redis(R) Cluster
        withAnnotations(annotations): { cluster+: { externalAccess+: { service+: { annotations: annotations } } } },
        // Annotations to add to the services used to expose every Pod of the Redis(R) Cluster
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { cluster+: { externalAccess+: { service+: { annotations+: annotations } } } },
        // Disable use of `Service.spec.loadBalancerIP`
        //
        // Default: `false`
        withDisableLoadBalancerIP(disableLoadBalancerIP): { cluster+: { externalAccess+: { service+: { disableLoadBalancerIP: disableLoadBalancerIP } } } },
        // Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
        //
        // Default: `""`
        withLoadBalancerClass(loadBalancerClass): { cluster+: { externalAccess+: { service+: { loadBalancerClass: loadBalancerClass } } } },
        // Array of load balancer IPs for each Redis&reg; node. Length must be the same as cluster.nodes
        withLoadBalancerIP(loadBalancerIP): { cluster+: { externalAccess+: { service+: { loadBalancerIP: if std.isArray(v=loadBalancerIP) then loadBalancerIP else [loadBalancerIP] } } } },
        // Name of annotation to specify fixed IP for service in. Disables `Service.spec.loadBalancerIP` if not empty
        //
        // Default: `""`
        withLoadBalancerIPAnnotaion(loadBalancerIPAnnotaion): { cluster+: { externalAccess+: { service+: { loadBalancerIPAnnotaion: loadBalancerIPAnnotaion } } } },
        // Array of load balancer IPs for each Redis&reg; node. Length must be the same as cluster.nodes
        //
        // **Note:** This function appends passed data to existing values
        withLoadBalancerIPMixin(loadBalancerIP): { cluster+: { externalAccess+: { service+: { loadBalancerIP+: if std.isArray(v=loadBalancerIP) then loadBalancerIP else [loadBalancerIP] } } } },
        // Service Load Balancer sources
        withLoadBalancerSourceRanges(loadBalancerSourceRanges): { cluster+: { externalAccess+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } } },
        // Service Load Balancer sources
        //
        // **Note:** This function appends passed data to existing values
        withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { cluster+: { externalAccess+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } } },
        // Port for the services used to expose every Pod
        //
        // Default: `6379`
        withPort(port): { cluster+: { externalAccess+: { service+: { port: port } } } },
        // Type for the services used to expose every Pod
        //
        // Default: `"LoadBalancer"`
        withType(type): { cluster+: { externalAccess+: { service+: { type: type } } } },
      },
      // Enable access to the Redis
      //
      // Default: `false`
      withEnabled(enabled): { cluster+: { externalAccess+: { enabled: enabled } } },
      // Set cluster preferred endpoint type as hostname
      //
      // Default: `false`
      withHostMode(hostMode): { cluster+: { externalAccess+: { hostMode: hostMode } } },
      withService(service): { cluster+: { externalAccess+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { cluster+: { externalAccess+: { service+: service } } },
    },
    update: {
      // Transforms each element using the function f.
      mapNewExternalIPs(f): { cluster+: { update+: { newExternalIPs: std.map(f, super.newExternalIPs) } } },
      // Boolean to specify if you want to add nodes after the upgrade
      //
      // Default: `false`
      withAddNodes(addNodes): { cluster+: { update+: { addNodes: addNodes } } },
      // Number of currently deployed Redis&reg; nodes
      //
      // Default: `6`
      withCurrentNumberOfNodes(currentNumberOfNodes): { cluster+: { update+: { currentNumberOfNodes: currentNumberOfNodes } } },
      // Number of currently deployed Redis&reg; replicas
      //
      // Default: `1`
      withCurrentNumberOfReplicas(currentNumberOfReplicas): { cluster+: { update+: { currentNumberOfReplicas: currentNumberOfReplicas } } },
      // External IPs obtained from the services for the new nodes to add to the cluster
      withNewExternalIPs(newExternalIPs): { cluster+: { update+: { newExternalIPs: if std.isArray(v=newExternalIPs) then newExternalIPs else [newExternalIPs] } } },
      // External IPs obtained from the services for the new nodes to add to the cluster
      //
      // **Note:** This function appends passed data to existing values
      withNewExternalIPsMixin(newExternalIPs): { cluster+: { update+: { newExternalIPs+: if std.isArray(v=newExternalIPs) then newExternalIPs else [newExternalIPs] } } },
    },
    withExternalAccess(externalAccess): { cluster+: { externalAccess: externalAccess } },
    // **Note:** This function merges passed data with existing values
    withExternalAccessMixin(externalAccess): { cluster+: { externalAccess+: externalAccess } },
    // Enable the initialization of the Redis(R) Cluster
    //
    // Default: `true`
    withInit(init): { cluster+: { init: init } },
    // The number of master nodes should always be >= 3, otherwise cluster creation will fail
    //
    // Default: `6`
    withNodes(nodes): { cluster+: { nodes: nodes } },
    // Number of replicas for every master in the cluster
    //
    // Default: `1`
    withReplicas(replicas): { cluster+: { replicas: replicas } },
    withUpdate(update): { cluster+: { update: update } },
    // **Note:** This function merges passed data with existing values
    withUpdateMixin(update): { cluster+: { update+: update } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      // List of capabilities to be dropped
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // List of capabilities to be dropped
      //
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Set container's Security Context seccomp profile
      //
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Set container's Security Context allowPrivilegeEscalation
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Enabled containers' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
    // Set container's Security Context privileged
    //
    // Default: `false`
    withPrivileged(privileged): { containerSecurityContext+: { privileged: privileged } },
    // Set container's Security Context readOnlyRootFilesystem
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Set containers' Security Context runAsGroup
    //
    // Default: `1001`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Set container's Security Context runAsNonRoot
    //
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Set containers' Security Context runAsUser
    //
    // Default: `1001`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    // [object,nullable] Set SELinux options in container
    withSeLinuxOptions(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } },
    // [object,nullable] Set SELinux options in container
    //
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the deployment
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the deployment
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    redis: {
      // Redis&reg; password (overrides `password`)
      //
      // Default: `""`
      withPassword(password): { global+: { redis+: { password: password } } },
    },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withRedis(redis): { global+: { redis: redis } },
    // **Note:** This function merges passed data with existing values
    withRedisMixin(redis): { global+: { redis+: redis } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
    // DEPRECATED: use global.defaultStorageClass instead
    //
    // Default: `""`
    withStorageClass(storageClass): { global+: { storageClass: storageClass } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Enable image debug mode
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // Redis&reg; cluster image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // Redis&reg; cluster image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] Redis&reg; cluster image registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/redis-cluster] Redis&reg; cluster image repository
    //
    // Default: `"bitnami/redis-cluster"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"8.2.1-debian-12-r0"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  metrics: {
    containerPorts: {
      // Metrics HTTP container port
      //
      // Default: `9121`
      withHttp(http): { metrics+: { containerPorts+: { http: http } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { metrics+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { metrics+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { metrics+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { metrics+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { metrics+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { metrics+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { metrics+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { metrics+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { metrics+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { metrics+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { metrics+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Redis&reg; exporter image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { metrics+: { image+: { digest: digest } } },
      // Redis&reg; exporter image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { metrics+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { metrics+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { metrics+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Redis&reg; exporter image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { metrics+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/redis-exporter] Redis&reg; exporter image name
      //
      // Default: `"bitnami/redis-exporter"`
      withRepository(repository): { metrics+: { image+: { repository: repository } } },
      // Default: `"1.76.0-debian-12-r0"`
      withTag(tag): { metrics+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { metrics+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // [object] Additional annotations for Metrics exporter pod
    podAnnotations: {
      // Default: `"9121"`
      withPrometheusIoPort(prometheusIoPort): { metrics+: { podAnnotations+: { 'prometheus.io/port': prometheusIoPort } } },
      // Default: `"true"`
      withPrometheusIoScrape(prometheusIoScrape): { metrics+: { podAnnotations+: { 'prometheus.io/scrape': prometheusIoScrape } } },
    },
    prometheusRule: {
      // Transforms each element using the function f.
      mapRules(f): { metrics+: { prometheusRule+: { rules: std.map(f, super.rules) } } },
      // Additional labels that can be used so prometheusRules will be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so prometheusRules will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      // Set this to true to create prometheusRules for Prometheus operator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // namespace where prometheusRules resource should be created
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Create specified [rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/), check values for an example.
      withRules(rules): { metrics+: { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Create specified [rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/), check values for an example.
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { metrics+: { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    service: {
      ports: {
        // Metrics service appProtocol
        //
        // Default: `""`
        withAppProtocol(appProtocol): { metrics+: { service+: { ports+: { appProtocol: appProtocol } } } },
        // Metrics HTTP service port
        //
        // Default: `9121`
        withHttp(http): { metrics+: { service+: { ports+: { http: http } } } },
      },
      // Annotations for the services to monitor.
      withAnnotations(annotations): { metrics+: { service+: { annotations: annotations } } },
      // Annotations for the services to monitor.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { service+: { annotations+: annotations } } },
      // Service Cluster IP
      //
      // Default: `""`
      withClusterIP(clusterIP): { metrics+: { service+: { clusterIP: clusterIP } } },
      // Additional labels for the metrics service
      withLabels(labels): { metrics+: { service+: { labels: labels } } },
      // Additional labels for the metrics service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { service+: { labels+: labels } } },
      // Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { metrics+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // Use serviceLoadBalancerIP to request a specific static IP, otherwise leave blank
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { metrics+: { service+: { loadBalancerIP: loadBalancerIP } } },
      withPorts(ports): { metrics+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { metrics+: { service+: { ports+: ports } } },
      // Kubernetes Service type (redis metrics)
      //
      // Default: `"ClusterIP"`
      withType(type): { metrics+: { service+: { type: type } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // ServiceMonitor annotations
      withAnnotations(annotations): { metrics+: { serviceMonitor+: { annotations: annotations } } },
      // ServiceMonitor annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { serviceMonitor+: { annotations+: annotations } } },
      // If `true`, creates a Prometheus Operator ServiceMonitor (also requires `metrics.enabled` to be `true`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // How frequently to scrape metrics (use by default, falling back to Prometheus' default)
      //
      // Default: `""`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in prometheus.
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // ServiceMonitor extra labels
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // ServiceMonitor extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Optional namespace which Prometheus is running in
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Prometheus instance selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // Prometheus instance selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
    },
    withContainerPorts(containerPorts): { metrics+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { metrics+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { metrics+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { metrics+: { containerSecurityContext+: containerSecurityContext } },
    // Start a side-car prometheus exporter
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // Extra arguments for the binary; possible values [here](https://github.com/oliver006/redis_exporter)
    withExtraArgs(extraArgs): { metrics+: { extraArgs: extraArgs } },
    // Extra arguments for the binary; possible values [here](https://github.com/oliver006/redis_exporter)
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { metrics+: { extraArgs+: extraArgs } },
    // Array with extra environment variables to add to Redis&reg; exporter
    withExtraEnvVars(extraEnvVars): { metrics+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Array with extra environment variables to add to Redis&reg; exporter
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { metrics+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    withImage(image): { metrics+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { metrics+: { image+: image } },
    // [object] Additional annotations for Metrics exporter pod
    withPodAnnotations(podAnnotations): { metrics+: { podAnnotations: podAnnotations } },
    // [object] Additional annotations for Metrics exporter pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { metrics+: { podAnnotations+: podAnnotations } },
    // Additional labels for Metrics exporter pod
    withPodLabels(podLabels): { metrics+: { podLabels: podLabels } },
    // Additional labels for Metrics exporter pod
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { metrics+: { podLabels+: podLabels } },
    // Metrics exporter pod priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { metrics+: { priorityClassName: priorityClassName } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { metrics+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { metrics+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if metrics.resources is set (metrics.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { metrics+: { resourcesPreset: resourcesPreset } },
    withService(service): { metrics+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { metrics+: { service+: service } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    // The Policy model to apply
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Enable creation of NetworkPolicy resources
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [object] Labels to match to allow traffic from other namespaces
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // [object] Labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
  },
  pdb: {
    // Created a PodDisruptionBudget
    //
    // Default: `true`
    withCreate(create): { pdb+: { create: create } },
    // Max number of pods that can be unavailable after the eviction.
    //
    // Default: `""`
    withMaxUnavailable(maxUnavailable): { pdb+: { maxUnavailable: maxUnavailable } },
    // Min number of pods that must still be available after the eviction.
    //
    // Default: `""`
    withMinAvailable(minAvailable): { pdb+: { minAvailable: minAvailable } },
  },
  persistence: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistence+: { accessModes: std.map(f, super.accessModes) } },
    // Persistent Volume Access Modes
    withAccessModes(accessModes): { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Persistent Volume Access Modes
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Persistent Volume Claim annotations
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // Persistent Volume Claim annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Enable persistence on Redis&reg;
    //
    // Default: `true`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // Persistent Volume Claim labels
    withLabels(labels): { persistence+: { labels: labels } },
    // Persistent Volume Claim labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { persistence+: { labels+: labels } },
    // matchExpressions Persistent Volume selectors
    withMatchExpressions(matchExpressions): { persistence+: { matchExpressions: matchExpressions } },
    // matchExpressions Persistent Volume selectors
    //
    // **Note:** This function merges passed data with existing values
    withMatchExpressionsMixin(matchExpressions): { persistence+: { matchExpressions+: matchExpressions } },
    // Persistent Volume selectors
    withMatchLabels(matchLabels): { persistence+: { matchLabels: matchLabels } },
    // Persistent Volume selectors
    //
    // **Note:** This function merges passed data with existing values
    withMatchLabelsMixin(matchLabels): { persistence+: { matchLabels+: matchLabels } },
    // Path to mount the volume at, to use other images Redis&reg; images.
    //
    // Default: `"/bitnami/redis/data"`
    withPath(path): { persistence+: { path: path } },
    // Size of data volume
    //
    // Default: `"8Gi"`
    withSize(size): { persistence+: { size: size } },
    // Storage class of backing PVC
    //
    // Default: `""`
    withStorageClass(storageClass): { persistence+: { storageClass: storageClass } },
    // The subdirectory of the volume to mount to, useful in dev environments and one PV for multiple services
    //
    // Default: `""`
    withSubPath(subPath): { persistence+: { subPath: subPath } },
  },
  persistentVolumeClaimRetentionPolicy: {
    // Controls if and how PVCs are deleted during the lifecycle of a StatefulSet
    //
    // Default: `false`
    withEnabled(enabled): { persistentVolumeClaimRetentionPolicy+: { enabled: enabled } },
    // Volume retention behavior that applies when the StatefulSet is deleted
    //
    // Default: `"Retain"`
    withWhenDeleted(whenDeleted): { persistentVolumeClaimRetentionPolicy+: { whenDeleted: whenDeleted } },
    // Volume retention behavior when the replica count of the StatefulSet is reduced
    //
    // Default: `"Retain"`
    withWhenScaled(whenScaled): { persistentVolumeClaimRetentionPolicy+: { whenScaled: whenScaled } },
  },
  podSecurityContext: {
    // Transforms each element using the function f.
    mapSupplementalGroups(f): { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } },
    // Transforms each element using the function f.
    mapSysctls(f): { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } },
    // Enable Redis&reg; pod Security Context
    //
    // Default: `true`
    withEnabled(enabled): { podSecurityContext+: { enabled: enabled } },
    // Group ID for the pods
    //
    // Default: `1001`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    // Set filesystem group change policy
    //
    // Default: `"Always"`
    withFsGroupChangePolicy(fsGroupChangePolicy): { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } },
    // Set filesystem extra groups
    withSupplementalGroups(supplementalGroups): { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set filesystem extra groups
    //
    // **Note:** This function appends passed data to existing values
    withSupplementalGroupsMixin(supplementalGroups): { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set namespaced sysctls for the pods
    withSysctls(sysctls): { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
    // Set namespaced sysctls for the pods
    //
    // **Note:** This function appends passed data to existing values
    withSysctlsMixin(sysctls): { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
  },
  podSecurityPolicy: {
    // Whether to create a PodSecurityPolicy. WARNING: PodSecurityPolicy is deprecated in Kubernetes v1.21 or later, unavailable in v1.25 or later
    //
    // Default: `false`
    withCreate(create): { podSecurityPolicy+: { create: create } },
  },
  rbac: {
    role: {
      // Transforms each element using the function f.
      mapRules(f): { rbac+: { role+: { rules: std.map(f, super.rules) } } },
      // Rules to create. It follows the role specification
      withRules(rules): { rbac+: { role+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Rules to create. It follows the role specification
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { rbac+: { role+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    // Specifies whether RBAC resources should be created
    //
    // Default: `false`
    withCreate(create): { rbac+: { create: create } },
    withRole(role): { rbac+: { role: role } },
    // **Note:** This function merges passed data with existing values
    withRoleMixin(role): { rbac+: { role+: role } },
  },
  redis: {
    containerPorts: {
      // The busPort should be obtained adding 10000 to the redisPort. By default: 10000 + 6379 = 16379
      //
      // Default: `16379`
      withBus(bus): { redis+: { containerPorts+: { bus: bus } } },
      // Redis&reg; port
      //
      // Default: `6379`
      withRedis(redis): { redis+: { containerPorts+: { redis: redis } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { redis+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { redis+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { redis+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { redis+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { redis+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { redis+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { redis+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { redis+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { redis+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { redis+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSidecars(f): { redis+: { sidecars: std.map(f, super.sidecars) } },
    // Transforms each element using the function f.
    mapTolerations(f): { redis+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { redis+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { redis+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Redis&reg; node label key to match Ignored if `redis.affinity` is set.
      //
      // Default: `""`
      withKey(key): { redis+: { nodeAffinityPreset+: { key: key } } },
      // Redis&reg; node affinity preset type. Ignored if `redis.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { redis+: { nodeAffinityPreset+: { type: type } } },
      // Redis&reg; node label values to match. Ignored if `redis.affinity` is set.
      withValues(values): { redis+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Redis&reg; node label values to match. Ignored if `redis.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { redis+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { redis+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { redis+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { redis+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    startupProbe: {
      // Enable startupProbe
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `6`
      withFailureThreshold(failureThreshold): { redis+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `300`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Path to check for startupProbe
      //
      // Default: `"/"`
      withPath(path): { redis+: { startupProbe+: { path: path } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { redis+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { redis+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    updateStrategy: {
      rollingUpdate: {
        // Partition update strategy
        //
        // Default: `0`
        withPartition(partition): { redis+: { updateStrategy+: { rollingUpdate+: { partition: partition } } } },
      },
      withRollingUpdate(rollingUpdate): { redis+: { updateStrategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { redis+: { updateStrategy+: { rollingUpdate+: rollingUpdate } } },
      // Argo Workflows statefulset strategy type
      //
      // Default: `"RollingUpdate"`
      withType(type): { redis+: { updateStrategy+: { type: type } } },
    },
    // Affinity settings for Redis&reg; pod assignment
    withAffinity(affinity): { redis+: { affinity: affinity } },
    // Affinity settings for Redis&reg; pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { redis+: { affinity+: affinity } },
    // Arguments for the provided command if needed
    withArgs(args): { redis+: { args: if std.isArray(v=args) then args else [args] } },
    // Arguments for the provided command if needed
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { redis+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { redis+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Redis&reg; entrypoint string. The command `redis-server` is executed if this is not provided
    withCommand(command): { redis+: { command: if std.isArray(v=command) then command else [command] } },
    // Redis&reg; entrypoint string. The command `redis-server` is executed if this is not provided
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { redis+: { command+: if std.isArray(v=command) then command else [command] } },
    // Additional Redis&reg; configuration for the nodes
    //
    // Default: `""`
    withConfigmap(configmap): { redis+: { configmap: configmap } },
    withContainerPorts(containerPorts): { redis+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { redis+: { containerPorts+: containerPorts } },
    // Override default liveness probe
    withCustomLivenessProbe(customLivenessProbe): { redis+: { customLivenessProbe: customLivenessProbe } },
    // Override default liveness probe
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { redis+: { customLivenessProbe+: customLivenessProbe } },
    // Override default readiness probe
    withCustomReadinessProbe(customReadinessProbe): { redis+: { customReadinessProbe: customReadinessProbe } },
    // Override default readiness probe
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { redis+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { redis+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { redis+: { customStartupProbe+: customStartupProbe } },
    // Optional default Redis&reg; configuration for the nodes
    //
    // Default: `""`
    withDefaultConfigOverride(defaultConfigOverride): { redis+: { defaultConfigOverride: defaultConfigOverride } },
    // An array to add extra environment variables
    withExtraEnvVars(extraEnvVars): { redis+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // ConfigMap with extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { redis+: { extraEnvVarsCM: extraEnvVarsCM } },
    // An array to add extra environment variables
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { redis+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Secret with extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { redis+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra volume mounts to add to the container
    withExtraVolumeMounts(extraVolumeMounts): { redis+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { redis+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to the deployment
    withExtraVolumes(extraVolumes): { redis+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to the deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { redis+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { redis+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { redis+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Host networking requested for this pod. Use the host's network namespace.
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { redis+: { hostNetwork: hostNetwork } },
    // Extra init containers to add to the deployment
    withInitContainers(initContainers): { redis+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra init containers to add to the deployment
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { redis+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // LifecycleHook to set additional configuration before or after startup. Evaluated as a template
    withLifecycleHooks(lifecycleHooks): { redis+: { lifecycleHooks: lifecycleHooks } },
    // LifecycleHook to set additional configuration before or after startup. Evaluated as a template
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleHooksMixin(lifecycleHooks): { redis+: { lifecycleHooks+: lifecycleHooks } },
    withLivenessProbe(livenessProbe): { redis+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { redis+: { livenessProbe+: livenessProbe } },
    withNodeAffinityPreset(nodeAffinityPreset): { redis+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { redis+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for Redis&reg; pods assignment
    withNodeSelector(nodeSelector): { redis+: { nodeSelector: nodeSelector } },
    // Node labels for Redis&reg; pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { redis+: { nodeSelector+: nodeSelector } },
    // Redis&reg; pod affinity preset. Ignored if `redis.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { redis+: { podAffinityPreset: podAffinityPreset } },
    // Redis&reg; additional annotations
    withPodAnnotations(podAnnotations): { redis+: { podAnnotations: podAnnotations } },
    // Redis&reg; additional annotations
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { redis+: { podAnnotations+: podAnnotations } },
    // Redis&reg; pod anti-affinity preset. Ignored if `redis.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { redis+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Additional labels for Redis&reg; pod
    withPodLabels(podLabels): { redis+: { podLabels: podLabels } },
    // Additional labels for Redis&reg; pod
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { redis+: { podLabels+: podLabels } },
    // Statefulset Pod management policy, it needs to be Parallel to be able to complete the cluster join
    //
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { redis+: { podManagementPolicy: podManagementPolicy } },
    // Redis&reg; Master pod priorityClassName
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { redis+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { redis+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { redis+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { redis+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { redis+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if redis.resources is set (redis.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { redis+: { resourcesPreset: resourcesPreset } },
    // Use an alternate scheduler, e.g. "stork".
    //
    // Default: `""`
    withSchedulerName(schedulerName): { redis+: { schedulerName: schedulerName } },
    // Enable shared process namespace in a pod.
    //
    // Default: `false`
    withShareProcessNamespace(shareProcessNamespace): { redis+: { shareProcessNamespace: shareProcessNamespace } },
    // Extra sidecar containers to add to the deployment
    withSidecars(sidecars): { redis+: { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    // Extra sidecar containers to add to the deployment
    //
    // **Note:** This function appends passed data to existing values
    withSidecarsMixin(sidecars): { redis+: { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] } },
    withStartupProbe(startupProbe): { redis+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { redis+: { startupProbe+: startupProbe } },
    // Set custom gracefull termination period for redis container.
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { redis+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for Redis&reg; pods assignment
    withTolerations(tolerations): { redis+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for Redis&reg; pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { redis+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Pod topology spread constraints for Redis&reg; pod
    withTopologySpreadConstraints(topologySpreadConstraints): { redis+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Pod topology spread constraints for Redis&reg; pod
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { redis+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withUpdateStrategy(updateStrategy): { redis+: { updateStrategy: updateStrategy } },
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { redis+: { updateStrategy+: updateStrategy } },
    // Whether to use AOF Persistence mode or not
    //
    // Default: `"yes"`
    withUseAOFPersistence(useAOFPersistence): { redis+: { useAOFPersistence: useAOFPersistence } },
  },
  service: {
    headless: {
      // Annotations for the headless service.
      withAnnotations(annotations): { service+: { headless+: { annotations: annotations } } },
      // Annotations for the headless service.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { service+: { headless+: { annotations+: annotations } } },
    },
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    nodePorts: {
      // Node port for Redis
      //
      // Default: `""`
      withRedis(redis): { service+: { nodePorts+: { redis: redis } } },
    },
    ports: {
      // Kubernetes Redis service port
      //
      // Default: `6379`
      withRedis(redis): { service+: { ports+: { redis: redis } } },
    },
    // Provide any additional annotations which may be required.
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Provide any additional annotations which may be required.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // Service Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Service external traffic policy
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra ports to expose in the service (normally used with the `sidecar` value)
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra ports to expose in the service (normally used with the `sidecar` value)
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    withHeadless(headless): { service+: { headless: headless } },
    // **Note:** This function merges passed data with existing values
    withHeadlessMixin(headless): { service+: { headless+: headless } },
    // Additional labels for redis service
    withLabels(labels): { service+: { labels: labels } },
    // Additional labels for redis service
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { service+: { labels+: labels } },
    // Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { service+: { loadBalancerClass: loadBalancerClass } },
    // Load balancer IP if `service.type` is `LoadBalancer`
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // Service Load Balancer sources
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Service Load Balancer sources
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    withPorts(ports): { service+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
    //
    // Default: `"None"`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    // Additional settings for the sessionAffinity
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // Additional settings for the sessionAffinity
    //
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    // Service type for default redis service
    //
    // Default: `"ClusterIP"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Annotations for Cassandra Service Account
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations for Cassandra Service Account
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automount API credentials for a service account.
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a ServiceAccount should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to create
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceBindings: {
    // Create secret for service binding (Experimental)
    //
    // Default: `false`
    withEnabled(enabled): { serviceBindings+: { enabled: enabled } },
  },
  sysctlImage: {
    containerSecurityContext: {
      // Enable Containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { sysctlImage+: { containerSecurityContext+: { enabled: enabled } } },
      // Run privileged as privileged
      //
      // Default: `true`
      withPrivileged(privileged): { sysctlImage+: { containerSecurityContext+: { privileged: privileged } } },
      // User ID for the containers.
      //
      // Default: `0`
      withRunAsUser(runAsUser): { sysctlImage+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { sysctlImage+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { sysctlImage+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
    },
    // Transforms each element using the function f.
    mapCommand(f): { sysctlImage+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapPullSecrets(f): { sysctlImage+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // sysctlImage command to execute
    withCommand(command): { sysctlImage+: { command: if std.isArray(v=command) then command else [command] } },
    // sysctlImage command to execute
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { sysctlImage+: { command+: if std.isArray(v=command) then command else [command] } },
    withContainerSecurityContext(containerSecurityContext): { sysctlImage+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { sysctlImage+: { containerSecurityContext+: containerSecurityContext } },
    // sysctlImage Init container digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { sysctlImage+: { digest: digest } },
    // Enable an init container to modify Kernel settings
    //
    // Default: `false`
    withEnabled(enabled): { sysctlImage+: { enabled: enabled } },
    // Mount the host `/sys` folder to `/host-sys`
    //
    // Default: `false`
    withMountHostSys(mountHostSys): { sysctlImage+: { mountHostSys: mountHostSys } },
    // sysctlImage Init container pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { sysctlImage+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { sysctlImage+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { sysctlImage+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] sysctlImage Init container registry
    //
    // Default: `"docker.io"`
    withRegistry(registry): { sysctlImage+: { registry: registry } },
    // [default: REPOSITORY_NAME/os-shell] sysctlImage Init container repository
    //
    // Default: `"bitnami/os-shell"`
    withRepository(repository): { sysctlImage+: { repository: repository } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { sysctlImage+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { sysctlImage+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if sysctlImage.resources is set (sysctlImage.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { sysctlImage+: { resourcesPreset: resourcesPreset } },
    // Default: `"12-debian-12-r51"`
    withTag(tag): { sysctlImage+: { tag: tag } },
  },
  tls: {
    // Require clients to authenticate or not
    //
    // Default: `true`
    withAuthClients(authClients): { tls+: { authClients: authClients } },
    // Generate automatically self-signed TLS certificates
    //
    // Default: `false`
    withAutoGenerated(autoGenerated): { tls+: { autoGenerated: autoGenerated } },
    // CA Certificate filename
    //
    // Default: `""`
    withCertCAFilename(certCAFilename): { tls+: { certCAFilename: certCAFilename } },
    // Certificate filename
    //
    // Default: `""`
    withCertFilename(certFilename): { tls+: { certFilename: certFilename } },
    // Certificate key filename
    //
    // Default: `""`
    withCertKeyFilename(certKeyFilename): { tls+: { certKeyFilename: certKeyFilename } },
    // DEPRECATED. Use tls.existingSecret instead
    //
    // Default: `""`
    withCertificatesSecret(certificatesSecret): { tls+: { certificatesSecret: certificatesSecret } },
    // File containing DH params (in order to support DH based ciphers)
    //
    // Default: `""`
    withDhParamsFilename(dhParamsFilename): { tls+: { dhParamsFilename: dhParamsFilename } },
    // Enable TLS support for replication traffic
    //
    // Default: `false`
    withEnabled(enabled): { tls+: { enabled: enabled } },
    // The name of the existing secret that contains the TLS certificates
    //
    // Default: `""`
    withExistingSecret(existingSecret): { tls+: { existingSecret: existingSecret } },
  },
  updateJob: {
    // Transforms each element using the function f.
    mapArgs(f): { updateJob+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { updateJob+: { command: std.map(f, super.command) } },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { updateJob+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { updateJob+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { updateJob+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { updateJob+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { updateJob+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { updateJob+: { tolerations: std.map(f, super.tolerations) } },
    nodeAffinityPreset: {
      // Transforms each element using the function f.
      mapValues(f): { updateJob+: { nodeAffinityPreset+: { values: std.map(f, super.values) } } },
      // Update job node label key to match Ignored if `updateJob.affinity` is set.
      //
      // Default: `""`
      withKey(key): { updateJob+: { nodeAffinityPreset+: { key: key } } },
      // Update job node affinity preset type. Ignored if `updateJob.affinity` is set. Allowed values: `soft` or `hard`
      //
      // Default: `""`
      withType(type): { updateJob+: { nodeAffinityPreset+: { type: type } } },
      // Update job node label values to match. Ignored if `updateJob.affinity` is set.
      withValues(values): { updateJob+: { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } } },
      // Update job node label values to match. Ignored if `updateJob.affinity` is set.
      //
      // **Note:** This function appends passed data to existing values
      withValuesMixin(values): { updateJob+: { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } } },
    },
    // Number of seconds the Job to create the cluster will be waiting for the Nodes to be ready.
    //
    // Default: `600`
    withActiveDeadlineSeconds(activeDeadlineSeconds): { updateJob+: { activeDeadlineSeconds: activeDeadlineSeconds } },
    // Affinity for update job pods assignment
    withAffinity(affinity): { updateJob+: { affinity: affinity } },
    // Affinity for update job pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { updateJob+: { affinity+: affinity } },
    // Job annotations
    withAnnotations(annotations): { updateJob+: { annotations: annotations } },
    // Job annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { updateJob+: { annotations+: annotations } },
    // Container args (using container default if not set)
    withArgs(args): { updateJob+: { args: if std.isArray(v=args) then args else [args] } },
    // Container args (using container default if not set)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { updateJob+: { args+: if std.isArray(v=args) then args else [args] } },
    // Mount Service Account token in pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { updateJob+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Container command (using container default if not set)
    withCommand(command): { updateJob+: { command: if std.isArray(v=command) then command else [command] } },
    // Container command (using container default if not set)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { updateJob+: { command+: if std.isArray(v=command) then command else [command] } },
    // An array to add extra environment variables
    withExtraEnvVars(extraEnvVars): { updateJob+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // ConfigMap containing extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsCM(extraEnvVarsCM): { updateJob+: { extraEnvVarsCM: extraEnvVarsCM } },
    // An array to add extra environment variables
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { updateJob+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Secret containing extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { updateJob+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Extra volume mounts to add to the container
    withExtraVolumeMounts(extraVolumeMounts): { updateJob+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { updateJob+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to the deployment
    withExtraVolumes(extraVolumes): { updateJob+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to the deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { updateJob+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Job Helm hook
    //
    // Default: `"post-upgrade"`
    withHelmHook(helmHook): { updateJob+: { helmHook: helmHook } },
    // Deployment pod host aliases
    withHostAliases(hostAliases): { updateJob+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Deployment pod host aliases
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { updateJob+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Extra init containers to add to the deployment
    withInitContainers(initContainers): { updateJob+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra init containers to add to the deployment
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { updateJob+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withNodeAffinityPreset(nodeAffinityPreset): { updateJob+: { nodeAffinityPreset: nodeAffinityPreset } },
    // **Note:** This function merges passed data with existing values
    withNodeAffinityPresetMixin(nodeAffinityPreset): { updateJob+: { nodeAffinityPreset+: nodeAffinityPreset } },
    // Node labels for update job pods assignment
    withNodeSelector(nodeSelector): { updateJob+: { nodeSelector: nodeSelector } },
    // Node labels for update job pods assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { updateJob+: { nodeSelector+: nodeSelector } },
    // Update job pod affinity preset. Ignored if `updateJob.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withPodAffinityPreset(podAffinityPreset): { updateJob+: { podAffinityPreset: podAffinityPreset } },
    // Job pod annotations
    withPodAnnotations(podAnnotations): { updateJob+: { podAnnotations: podAnnotations } },
    // Job pod annotations
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { updateJob+: { podAnnotations+: podAnnotations } },
    // Update job pod anti-affinity preset. Ignored if `updateJob.affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `"soft"`
    withPodAntiAffinityPreset(podAntiAffinityPreset): { updateJob+: { podAntiAffinityPreset: podAntiAffinityPreset } },
    // Pod extra labels
    withPodLabels(podLabels): { updateJob+: { podLabels: podLabels } },
    // Pod extra labels
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { updateJob+: { podLabels+: podLabels } },
    // Priority class name
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { updateJob+: { priorityClassName: priorityClassName } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { updateJob+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { updateJob+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if updateJob.resources is set (updateJob.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { updateJob+: { resourcesPreset: resourcesPreset } },
    // Tolerations for update job pods assignment
    withTolerations(tolerations): { updateJob+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for update job pods assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { updateJob+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  volumePermissions: {
    containerSecurityContext: {
      // Enable Containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { volumePermissions+: { containerSecurityContext+: { enabled: enabled } } },
      // Run container as privileged
      //
      // Default: `false`
      withPrivileged(privileged): { volumePermissions+: { containerSecurityContext+: { privileged: privileged } } },
      // User ID for the containers.
      //
      // Default: `0`
      withRunAsUser(runAsUser): { volumePermissions+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { volumePermissions+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { volumePermissions+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { volumePermissions+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Init container volume-permissions image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { volumePermissions+: { image+: { digest: digest } } },
      // Init container volume-permissions image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { volumePermissions+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { volumePermissions+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { volumePermissions+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Init container volume-permissions image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { volumePermissions+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/os-shell] Init container volume-permissions image repository
      //
      // Default: `"bitnami/os-shell"`
      withRepository(repository): { volumePermissions+: { image+: { repository: repository } } },
      // Default: `"12-debian-12-r51"`
      withTag(tag): { volumePermissions+: { image+: { tag: tag } } },
    },
    withContainerSecurityContext(containerSecurityContext): { volumePermissions+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { volumePermissions+: { containerSecurityContext+: containerSecurityContext } },
    // Enable init container that changes volume permissions in the registry (for cases where the default k8s `runAsUser` and `fsUser` values do not work)
    //
    // Default: `false`
    withEnabled(enabled): { volumePermissions+: { enabled: enabled } },
    withImage(image): { volumePermissions+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { volumePermissions+: { image+: image } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { volumePermissions+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { volumePermissions+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if volumePermissions.resources is set (volumePermissions.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { volumePermissions+: { resourcesPreset: resourcesPreset } },
  },
  withCluster(cluster): { cluster: cluster },
  // Kubernetes Cluster Domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // **Note:** This function merges passed data with existing values
  withClusterMixin(cluster): { cluster+: cluster },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed objects
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed objects
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed objects
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // Name of existing secret object (for password authentication)
  //
  // Default: `""`
  withExistingSecret(existingSecret): { existingSecret: existingSecret },
  // Name of key containing password to be retrieved from the existing secret
  //
  // Default: `""`
  withExistingSecretPasswordKey(existingSecretPasswordKey): { existingSecretPasswordKey: existingSecretPasswordKey },
  // Array of extra objects to deploy with the release (evaluated as a template)
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release (evaluated as a template)
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // String to fully override common.names.fullname template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // String to partially override common.names.fullname template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // String to fully override common.names.namespace template
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Redis&reg; password (ignored if existingSecret set)
  //
  // Default: `""`
  withPassword(password): { password: password },
  withPdb(pdb): { pdb: pdb },
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  withPersistentVolumeClaimRetentionPolicy(persistentVolumeClaimRetentionPolicy): { persistentVolumeClaimRetentionPolicy: persistentVolumeClaimRetentionPolicy },
  // **Note:** This function merges passed data with existing values
  withPersistentVolumeClaimRetentionPolicyMixin(persistentVolumeClaimRetentionPolicy): { persistentVolumeClaimRetentionPolicy+: persistentVolumeClaimRetentionPolicy },
  // DEPRECATED please use pdb instead
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // DEPRECATED please use pdb instead
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPodSecurityPolicy(podSecurityPolicy): { podSecurityPolicy: podSecurityPolicy },
  // **Note:** This function merges passed data with existing values
  withPodSecurityPolicyMixin(podSecurityPolicy): { podSecurityPolicy+: podSecurityPolicy },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withRedis(redis): { redis: redis },
  // **Note:** This function merges passed data with existing values
  withRedisMixin(redis): { redis+: redis },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  withServiceBindings(serviceBindings): { serviceBindings: serviceBindings },
  // **Note:** This function merges passed data with existing values
  withServiceBindingsMixin(serviceBindings): { serviceBindings+: serviceBindings },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  withSysctlImage(sysctlImage): { sysctlImage: sysctlImage },
  // **Note:** This function merges passed data with existing values
  withSysctlImageMixin(sysctlImage): { sysctlImage+: sysctlImage },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  withUpdateJob(updateJob): { updateJob: updateJob },
  // **Note:** This function merges passed data with existing values
  withUpdateJobMixin(updateJob): { updateJob+: updateJob },
  // Use password authentication
  //
  // Default: `true`
  withUsePassword(usePassword): { usePassword: usePassword },
  // Mount passwords as files instead of environment variables
  //
  // Default: `true`
  withUsePasswordFiles(usePasswordFiles): { usePasswordFiles: usePasswordFiles },
  withVolumePermissions(volumePermissions): { volumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { volumePermissions+: volumePermissions },
}
