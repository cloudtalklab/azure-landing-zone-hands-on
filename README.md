# Azure Landing Zone: Hands-On

Cloud Talk Lab, Episode 7: Azure Landing Zone Hands-On, a governed foundation in your lab.

**Based on the article by Eric Lucas: https://www.linkedin.com/pulse/azure-landing-zone-hands-eric-lucas-icwfc**

Video: https://youtu.be/J2C-yPtaacQ

## What an Azure Landing Zone is

An Azure Landing Zone is a pre-configured Azure environment with the guardrails already in place. The Enterprise-Scale architecture (also called ALZ) gives prescriptive guidance aligned with Azure best practices. It is modular, supports designs with more than one subscription, and builds in five areas from the start: security, governance, networking, identity, and logging.

Before you deploy, note the warning from Eric's article: there is an issue with the ELZ template in the portal, so use the latest build provided by Microsoft.

Where to start (three starting points that work together):

- New greenfield deployment: the ALZ IaC Accelerator with Azure Verified Modules (AVM), in Bicep or Terraform.
- Policy and library updates: pull the latest from the Azure Landing Zones Library.
- Architecture and design areas: the Cloud Adoption Framework pages.

## What the script does

`provider_registration.sh` is Eric's script, exactly as published in the article. It:

1. Lists 25 Azure resource provider namespaces (Microsoft.Insights, Microsoft.Network, Microsoft.KeyVault, Microsoft.PolicyInsights, and more).
2. Loops over **every** subscription that `az account list` returns.
3. For each subscription, checks each provider's `registrationState`.
4. Prints a check if it is already registered; otherwise starts registration (asynchronous, so it may take a few minutes).
5. Prints a final message when all subscriptions are processed.

**Important:** it touches every subscription your sign-in can see. Run it in a lab, or only where those are the subscriptions you intend to touch.

## Prerequisites

- Azure CLI installed: https://learn.microsoft.com/cli/azure/install-azure-cli
- Signed in: `az login`
- Permission to register resource providers on the subscriptions you target.
- For a full landing zone deployment (from the article): elevated permissions such as Owner at tenant root scope, registered resource providers, and ideally separate platform subscriptions (Management, Connectivity, Identity). Review the official prerequisites first.

## How to run it

```bash
az login
chmod +x provider_registration.sh
./provider_registration.sh
```

Watch for any provider that was not already registered and give those a few minutes. You are done when the script prints that all providers have been processed.

Check a provider later with:

```bash
az provider show --namespace Microsoft.PolicyInsights --query registrationState -o tsv
```

## Hands-on training guide

1. **Pause and try this: check the latest build.** Open the official changelog (https://azure.github.io/Azure-Landing-Zones/whats-new/) and confirm you are on the latest build provided by Microsoft.
2. **Pause and try this: name your platform subscriptions.** Write down which lab subscription will be Management, which will be Connectivity, and which will be Identity, before you deploy anything.
3. **Pause and try this: run the script in a lab.** Sign in with `az login`, save the script, and run it. Come back when it says all providers have been processed.

### Quick quiz

1. Did you ever build the subscription first and add policy, logging and the network later? (The reason landing zones exist.)
2. Can you name the five areas a landing zone builds in from the start?
   *Answer: security, governance, networking, identity, logging.*
3. Where do you assign guardrails so new subscriptions inherit them?
   *Answer: at a management group.*

## Episode chapters

0:00 Intro: based on the article by Eric Lucas
0:54 What an Azure Landing Zone is
1:29 Portal warning and official sources
2:03 Try it yourself 1: check the latest build
2:15 What changed in 2026
3:02 Where to start
3:34 Prerequisites
3:58 Try it yourself 2: name your platform subscriptions
4:12 Platform subscriptions
4:44 Register resource providers (the script)
6:06 Try it yourself 3: run the script
6:28 Costs
6:58 Policy-driven governance
7:26 Recap checklist
8:09 Subscribe

## Official sources (from the article)

- What's new (changelog): https://azure.github.io/Azure-Landing-Zones/whats-new/
- Documentation: https://azure.github.io/Azure-Landing-Zones/
- Azure Landing Zones Library: https://github.com/Azure/Azure-Landing-Zones-Library/releases
- Cloud Adoption Framework: https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/
- Roadmap: https://aka.ms/ALZ/Roadmap
- Enterprise-Scale repo (legacy, portal ARM): https://github.com/Azure/Enterprise-Scale

## Disclaimer

Education only, not security or compliance advice. Cloud Talk Lab is not affiliated with Microsoft. The video host, Elsa, is an AI presenter with an AI-generated voice.
