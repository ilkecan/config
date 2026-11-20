local googleAddr(name) = name + '-noreply@google.com';

local googleServices = {
  ads: [ 'ads-account', 'googleads-research', 'googleads' ],
  analytics: [],
  businessprofile: [ 'googlemybusiness' ],
  cloud: [ 'CloudPlatform' ],
  payments: [],
  sc: [],
  workspace: [ 'googleworkspace' ],
};

local google(service, extra) =
  local addrs = [googleAddr(n) for n in [service] + extra];
  {
    filter:
      if std.length(addrs) == 1 then { from: addrs[0] }
      else { or: [{ from: a } for a in addrs] },
    actions: {
      labels: ['google-' + service],
      archive: true,
    },
  };

{
  version: 'v1alpha3',

  labels: [
    { name: 'alerts' },
    { name: 'ca-notice' },
    { name: 'dmarc' },
    { name: 'github' },
    { name: 'gog' },
    { name: 'hetzner' },
    { name: 'spamdigest' },
    { name: 'steam' },
    { name: 'tls-rpt' },
  ] + [{ name: 'google-' + s } for s in std.objectFields(googleServices)],

  rules: [
    {
      filter: {
        or: [
          { from: 'alerting-noreply@google.com' },
          { from: 'google-workspace-alerts-noreply@google.com' },
          { from: 'googleworkspace-alerts-noreply@google.com' },
          { from: 'no-reply@accounts.google.com' },
        ],
      },
      actions: {
        labels: ['alerts'],
        archive: true,
      },
    },
    {
      filter: {
        or: [
          { replyto: 'expiry@letsencrypt.org' },
          { replyto: 'noreply@letsencrypt.org' },
        ],
      },
      actions: {
        labels: ['ca-notice'],
        archive: true,
      },
    },
    {
      filter: {
        or: [
          { replyto: 'dmarc-noreply@linkedin.com' },
          { replyto: 'dmarc_support@corp.mail.ru' },
          { replyto: 'dmarcreport@microsoft.com' },
          { replyto: 'noreply-dmarc-support@google.com' },
        ],
      },
      actions: {
        labels: ['dmarc'],
        archive: true,
      },
    },
    {
      filter: {
        or: [
          { from: 'marketing@github.com' },
          { from: 'no-reply@github.com' },
          { from: 'noreply@github.com' },
          { from: 'notifications@github.com' },
        ],
      },
      actions: {
        labels: ['github'],
        archive: true,
      },
    },
    {
      filter: {
        or: [
          { from: 'do-not-reply@email.gog.com' },
          { from: 'no-reply@email.gog.com' },
          { from: 'notice-noreply@email3.gog.com' },
        ],
      },
      actions: {
        labels: ['gog'],
        archive: true,
      },
    },
    {
      filter: {
        or: [
          { from: 'announcement@hetzner.com' },
          { from: 'billing@hetzner.com' },
          { from: 'info@hetzner.com' },
          { from: 'noreply-status@hetzner.com' },
          { from: 'noreply.billing@hetzner.com' },
          { from: 'noreply@hetzner.com' },
          { from: 'notification@hetzner.com' },
          { from: 'support-cloud@hetzner.com' },
          { from: 'support@hetzner.com' },
        ],
      },
      actions: {
        labels: ['hetzner'],
        archive: true,
      },
    },
    {
      filter: {
        replyto: 'noreply-spamdigest@google.com',
      },
      actions: {
        labels: ['spamdigest'],
        archive: true,
      },
    },
    {
      filter: {
        from: 'noreply@steampowered.com',
      },
      actions: {
        labels: ['steam'],
        archive: true,
      },
    },
    {
      filter: {
        replyto: 'noreply-smtp-tls-reporting@google.com',
      },
      actions: {
        labels: ['tls-rpt'],
        archive: true,
      },
    },
  ] + [google(s, googleServices[s]) for s in std.objectFields(googleServices)],
}
