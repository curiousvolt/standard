# Security Policy

<table width="100%">
  <thead>
    <tr>
      <th width="896" align="left">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="./assets/icon-tip-dark.svg" />
          <source media="(prefers-color-scheme: light)" srcset="./assets/icon-tip-light.svg" />
          <img alt="" src="./assets/icon-tip-light.svg" width="14" align="absmiddle" />
        </picture>
        &nbsp;Responsible Disclosure
      </th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>
        Please <strong>do not open public GitHub issues</strong> for suspected security vulnerabilities. Report them privately so a patch can be prepared before disclosure.
      </td>
    </tr>
  </tbody>
</table>

---

## Supported Versions

Security patches are actively backported to the latest minor release line:

<table width="100%">
  <thead>
    <tr>
      <th width="180" align="left">Version</th>
      <th width="140" align="center">Supported</th>
      <th width="576" align="left">Notes</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><code>1.4.x</code></td>
      <td align="center"><img src="https://img.shields.io/badge/supported-5a8f69?style=flat" alt="Supported" /></td>
      <td>Current release — receives security and bug fixes</td>
    </tr>
    <tr>
      <td><code>1.3.x</code></td>
      <td align="center"><img src="https://img.shields.io/badge/eol-cf5c55?style=flat" alt="End of life" /></td>
      <td>Upgrade to <code>1.4.x</code></td>
    </tr>
    <tr>
      <td><code>&lt; 1.3</code></td>
      <td align="center"><img src="https://img.shields.io/badge/eol-cf5c55?style=flat" alt="End of life" /></td>
      <td>End of life</td>
    </tr>
  </tbody>
</table>

---

## Reporting a Vulnerability

1. **Private Advisory (Preferred):** Submit a report via [GitHub Security Advisories](https://github.com/curiousvolt/standard/security/advisories/new).
2. **Include Details:** Provide affected version/commit, reproduction steps or a minimal proof of concept, and potential impact.

### Response Timeline

<table width="100%">
  <thead>
    <tr>
      <th width="340" align="left">Milestone</th>
      <th width="556" align="left">Target Window</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Initial acknowledgment</td>
      <td>Within <strong>48 hours</strong></td>
    </tr>
    <tr>
      <td>Triage &amp; severity confirmation</td>
      <td>Within <strong>5 business days</strong></td>
    </tr>
    <tr>
      <td>Patch &amp; coordinated advisory</td>
      <td>Within <strong>14–30 days</strong></td>
    </tr>
  </tbody>
</table>

---

## Scope

* **In scope:** Build-time AST sanitization, Markdown/HTML rendering XSS vectors, CLI path traversal, and official packages under `@vellum/*`.
* **Out of scope:** Third-party plugins, user-authored custom scripts, or vulnerabilities requiring local physical access.
