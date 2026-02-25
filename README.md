# n8n Workflow Collection — Amjed Khaled

> A comprehensive collection of over **2,000 ready-to-use workflows** for n8n, covering AI, Cybersecurity, Marketing, Databases, and much more.

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](#)
[![Developer](https://img.shields.io/badge/Developer-Amjed%20Khaled-orange)](#)
[![Workflows](https://img.shields.io/badge/Workflows-2000%2B-blue)](#)

---

## Table of Contents

- [What is n8n?](#what-is-n8n)
- [How to Use](#how-to-use)
- [Folder Structure](#folder-structure)
- [Category Details](#category-details)
  - [1 — AI and ML (79 workflows)](#1--ai-and-ml)
  - [2 — Cybersecurity (16 workflows)](#2--cybersecurity)
  - [3 — Google Services (176 workflows)](#3--google-services)
  - [4 — Messaging (304 workflows)](#4--messaging)
  - [5 — CRM and Marketing (87 workflows)](#5--crm-and-marketing)
  - [6 — Project Management (263 workflows)](#6--project-management)
  - [7 — E-commerce and Finance (36 workflows)](#7--e-commerce-and-finance)
  - [8 — Social Media (32 workflows)](#8--social-media)
  - [9 — DevOps and Code (53 workflows)](#9--devops-and-code)
  - [10 — Database and Storage (113 workflows)](#10--database-and-storage)
  - [11 — Email (23 workflows)](#11--email)
  - [12 — File and Media (127 workflows)](#12--file-and-media)
  - [13 — Utilities and Core (811 workflows)](#13--utilities-and-core)
- [Tips and Best Practices](#tips-and-best-practices)

---

## What is n8n?

[n8n](https://n8n.io/) is an open-source automation tool that allows you to connect various services and automate complex processes. It can be self-hosted, giving you full control over your data — like Zapier, but free and under your complete control.

---

## How to Use

### Importing to n8n

1. **Open n8n Dashboard**
2. Click **Import** in the top navigation bar (or press `Ctrl + I`)
3. Choose **Upload File** or paste the JSON content directly
4. **Configure Credentials** required (API keys, service accounts)
5. Click **Activate** to start the workflow

### Important Notes

| Point | Details |
|-------|---------|
| **Credentials** | Most workflows require API keys — do not share them with anyone |
| **Sub-workflows** | Workflows starting with `Executeworkflow_` depend on other workflows — import those first |
| **Scheduled** | Workflows ending in `_Scheduled` require setting a Cron time |
| **Webhook** | Workflows ending in `_Webhook` require a publicly accessible URL |
| **Test First** | Run **Execute Workflow** before activating to ensure everything is set up correctly |

---

## Folder Structure

Each main folder is further divided into **sub-folders** by service name for easy access.

```
workflows/
├── 1_AI_and_ML/                    ← AI and Machine Learning
│   ├── OpenAI/                       (ChatGPT, DALL-E, Whisper)
│   ├── Gemini/                       (Google Gemini)
│   ├── LangChain/                    (LangChain Agents)
│   ├── OpenRouter/                   (OpenRouter API)
│   ├── Pinecone/  Qdrant/            (Vector Databases)
│   ├── Mindee_OCR/  LlamaParse/      (Document AI)
│   ├── Mistral/  DeepSeek/ ...
│   └── [loose files]                 (General / Multi-service)
│
├── 2_Cybersecurity/                ← Cybersecurity
│   ├── VirusTotal/  AbuseIPDB/       (Threat Analysis)
│   ├── TheHive/  Cortex/             (SOAR Platforms)
│   ├── DefectDojo/                   (Vulnerability Management)
│   ├── CTI/  recon/  malware-analysis/  incident-reponse/  VulnManagement/
│   └── [loose files]
│
├── 3_Google_Services/              ← Google Services
│   ├── Gmail/                        (31 workflows)
│   ├── Google_Sheets/                (62 workflows)
│   ├── Google_Calendar/              (34 workflows)
│   ├── Google_Drive/                 (13 workflows)
│   ├── Google_Docs/                  (13 workflows)
│   ├── Google_Slides/  Google_BigQuery/  Google_NLP/  Google_Books/
│   └── [loose files]
│
├── 4_Messaging/                    ← Instant Messaging
│   ├── Telegram/                     (158 workflows)
│   ├── Slack/                        (72 workflows)
│   ├── Discord/                      (15 workflows)
│   ├── Mattermost/                   (19 workflows)
│   ├── Twilio/                       (16 workflows)
│   ├── WhatsApp/  Matrix/  Pushover/
│   └── [loose files]
│
├── 5_CRM_Marketing/                ← CRM and Marketing
│   ├── HubSpot/  Salesforce/  Pipedrive/
│   ├── Mautic/  Mailchimp/  ActiveCampaign/
│   ├── Lemlist/  Hunter/  Clearbit/
│   ├── Autopilot/  GetResponse/  Emelia/
│   ├── Calendly/  Typeform/  Zendesk/
│   └── [loose files]
│
├── 6_Project_Mgmt/                 ← Project Management
│   ├── Notion/                       (18 workflows)
│   ├── Jira/                         (7 workflows)
│   ├── ClickUp/  Todoist/  Asana/
│   ├── Trello/  Monday/  Baserow/
│   ├── Calendly/  Typeform/  JotForm/
│   └── [loose files]
│
├── 7_Ecommerce_Finance/            ← E-commerce and Finance
│   ├── Shopify/  WooCommerce/
│   ├── Stripe/  PayPal/  Chargebee/
│   ├── QuickBooks/  Onfleet/  Printify/
│   └── [loose files]
│
├── 8_Social_Media/                 ← Social Media
│   ├── Twitter/                      (8 workflows)
│   ├── LinkedIn/                     (8 workflows)
│   ├── YouTube/                      (7 workflows)
│   ├── Reddit/  Instagram/  Facebook/
│   ├── Medium/  Strava/
│   └── [loose files]
│
├── 9_DevOps/                       ← Development and DevOps
│   ├── GitHub/                       (24 workflows)
│   ├── GitLab/                       (5 workflows)
│   ├── Bitbucket/  TravisCI/  CircleCI/
│   ├── Bitly/  Proxmox/
│   └── [loose files]
│
├── 10_Database_Storage/            ← Databases and Storage
│   ├── PostgreSQL/                   (18 workflows)
│   ├── Redis/                        (10 workflows)
│   ├── AWS/  AWS_S3/
│   ├── Airtable/  NocoDB/  Supabase/
│   ├── MongoDB/  MySQL/  Elasticsearch/
│   ├── Dropbox/  OneDrive/  Nextcloud/
│   ├── Odoo/  FileMaker/  Clockify/
│   └── [loose files]
│
├── 11_Email/                       ← Email
│   ├── IMAP/                         (Email Receiving Protocols)
│   ├── SMTP/  SendGrid/  Mailgun/  Mailjet/  Postmark/
│   └── [loose files]
│
├── 12_File_Media/                  ← Files and Media
│   ├── File_Extract/                 (42 workflows)
│   ├── Binary_Files/                 (18 workflows)
│   ├── Images/  PDF/  Spreadsheet/
│   ├── RSS/  Spotify/  BannerBear/
│   └── [loose files]
│
└── 13_Utilities_Core/              ← Essential Tools
    ├── Weather/  Crypto/  Bitwarden/
    ├── Uproc/  Zendesk/  Webflow/
    ├── Obsidian/  Siri_Apple/  Printify/
    ├── TOTP/  Apify/  HackerNews/
    └── [loose files]                 (HTTP, Webhooks, Schedule, Code - ~780 files)
```

---

## Category Details

---

### 1 — AI and ML

**Folder:** `1_AI_and_ML/` | **79 workflows**

Advanced integrations with AI models: ChatGPT, Gemini, LangChain, RAG, and more.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Telegram AI Chatbot.json` | Intelligent Telegram bot for continuous chat |
| `Telegram AI bot with LangChain nodes.json` | Telegram bot with long-term memory via LangChain |
| `Telegram Bot with Supabase memory and OpenAI assistant integration.json` | Telegram bot with persistent memory in Supabase |
| `RAG Chatbot for Company Documents using Google Drive and Gemini.json` | RAG bot that answers from Google Drive documents |
| `RAG_Context-Aware Chunking _ Google Drive to Pinecone via OpenRouter & Gemini.json` | Advanced RAG with Pinecone + Gemini |
| `Deep_Research_Report_Generation_With_Open_Router_Google_Search_Webhook_Telegram_and_Notion.json` | Autonomous deep research publishing reports to Telegram/Notion |
| `OpenAI assistant with custom tools.json` | OpenAI assistant with custom tools |
| `OpenAI Assistant workflow_ upload file, create an Assistant, chat with it!.json` | Create custom Assistant, upload files, and chat |
| `OpenAI examples_ ChatGPT, DALLE-2, Whisper-1 – 5-in-1.json` | 5 examples: Text, Image, Voice in one workflow |
| `Prompt-based Object Detection with Gemini 2.0.json` | Object detection in images with Gemini 2.0 |
| `Remove Personally Identifiable Information (PII) from CSV Files with OpenAI.json` | Remove personal data from CSV using AI |
| `Transcribe Audio Files, Summarize with GPT-4, and Store in Notion.json` | Audio transcription + GPT-4 summary + Notion storage |
| `Transcribing Bank Statements To Markdown Using Gemini Vision AI.json` | Convert bank statements to Markdown via Vision AI |
| `Talk to your SQLite database with a LangChain AI Agent.json` | Query database with natural language |
| `Visualize your SQL Agent queries with OpenAI and Quickchart.io.json` | Visual SQL queries via AI |
| `Qualify new leads in Google Sheets via OpenAI_s GPT-4.json` | Use GPT-4 to qualify leads |
| `Summarize Google Sheets form feedback via OpenAI_s GPT-4.json` | Summarize form feedback |
| `Survey Insights with Qdrant, Python and Information Extractor.json` | Survey analysis with Qdrant |
| `Recipe Recommendations with Qdrant and Mistral.json` | Recipe recommendations via Vector DB |
| `Smart_Chatbot_For_Companies.json` | Intelligent company bot ready for commercial use |
| `WAgentEnhancement_Secured.json` | Secure and enhanced WhatsApp AI agent |
| `TelegramMultiAgent_MCP_Text_Voice_Image.json` | Multi-agent Telegram: Text + Voice + Images |
| `generate-collaborative-handbooks-with-gpt4o-multi-agent-orchestration-human-review.json` | Generate collaborative handbooks via multi-agent orchestration |
| `Outlook_Email&Calendar-Multi-Agents_MCP.json` | Outlook agent for managing email and calendar |
| `vAssistant for Hubspot Chat using OpenAi and Airtable.json` | HubSpot Chat assistant with OpenAI |
| `Telegram AI bot assistant_ ready-made template for voice & text messages.json` | Ready-made Telegram bot for voice and text messages |
| `Translate Telegram audio messages with AI (55 supported languages).json` | Translate Telegram audio messages (55 languages) |
| `Store Notion_s Pages as Vector Documents into Supabase with OpenAI.json` | Convert Notion to Vector Store in Supabase |
| `Notion to Pinecone Vector Store Integration.json` | Sync Notion with Pinecone |
| `Personal Shopper Chatbot for WooCommerce with RAG using Google Drive and openAI.json` | Personal shopper bot for WooCommerce |

#### Tools Required
- **OpenAI API Key** (GPT-4, DALL-E, Whisper)
- **Google Gemini API Key** or **OpenRouter**
- **Pinecone / Qdrant** (for RAG workflows)
- **Supabase** (for persistent memory)
- **LangChain credentials** (for LangChain workflows)

---

### 2 — Cybersecurity

**Folder:** `2_Cybersecurity/` | **16 workflows + sub-folders**

Blue Team tools for security automation, threat analysis, and incident management.

> ⚠️ **Warning:** Intended for defensive, research, and training purposes only.

#### Featured Workflows

| File | Description |
|-------|--------|
| `virustotal-quick.json` | Instant scan on VirusTotal (Files/URLs/IPs) |
| `vt_hash_enrichment.json` | Hash data enrichment from VirusTotal |
| `abuseipd_ip_reputation.json` | IP reputation via AbuseIPDB |
| `thehive_auto_case_from_webhook.json` | Automatically create TheHive cases from webhooks |
| `jira_incident_from_alert.json` | Convert security alerts to Jira tickets |
| `discord_alert_on_malicious_ioc.json` | Discord alerts for detected IOCs |
| `Slack-Daily-Threat-Digest.json` | Daily threat digest on Slack |
| `json_normalize_ioc_list.json` | Normalize IOC lists into a unified format |
| `http_retry_backoff_subflow.json` | Retry with exponential backoff (sub-workflow) |
| `Recon - Crt.sh.json` | Subdomain reconnaissance via crt.sh |
| `defectdojo-csv.json` | Import scan results into DefectDojo |

#### Sub-folders

| Folder | Content |
|--------|---------|
| `CTI/` | Cyber Threat Intelligence |
| `incident-reponse/` | Security Incident Management |
| `malware-analysis/` | Malware Analysis |
| `recon/` | Information Gathering / Recon |
| `VulnManagement/` | Vulnerability Management |

#### Tools Required
- **VirusTotal API Key**
- **AbuseIPDB API Key**
- **TheHive** (self-hosted or cloud)
- **Cortex** (self-hosted)
- **Slack / Discord Webhook**
- **Jira Credentials**

---

### 3 — Google Services

**Folder:** `3_Google_Services/` | **176 workflows**

Comprehensive integrations with the entire Google Workspace.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Gmail_GoogleDrive_Import.json` | Move Gmail attachments to Google Drive automatically |
| `Gmail_GoogleDrive_Create_Triggered.json` | Create Drive files when Gmail arrives |
| `GoogleSheets_Gmail_Send_Triggered.json` | Send mass emails from Google Sheets |
| `GoogleSheets_Gmail_Create_Triggered.json` | Add Gmail data to Sheets |
| `GoogleCalendar_GoogleSheets_Create_Triggered.json` | Log calendar events in Sheets |
| `GoogleDrive_GoogleSheets_Automation_Triggered.json` | Sync Drive with Sheets |
| `Form_GoogleSheets_Automation_Triggered.json` | Save form responses to Sheets |
| `GoogleSheets_Slack_Send_Triggered.json` | Send Sheets updates to Slack |
| `GoogleSheets_Discord_Create_Triggered.json` | Send Sheets updates to Discord |
| `GoogleSheets_Spreadsheetfile_Create_Webhook.json` | Export Sheets as Excel |
| `GoogleSheets_Webflow_Create_Triggered.json` | Publish Sheets data to Webflow |
| `Datetime_GoogleCalendar_Automation_Scheduled.json` | Schedule calendar events automatically |
| `Mautic_GoogleSheets_Automate_Scheduled.json` | Export Mautic to Google Sheets |
| `Mattermost_GoogleSheets_Automation_Scheduled.json` | Automated Mattermost reports |
| `Summarize the New Documents from Google Drive and Save Summary in Google Sheet.json` | Summarize new Drive docs with AI and save to Sheets |
| `Screen Applicants With AI, notify HR and save them in a Google Sheet.json` | Screen applicants with AI and notify HR |
| `Send a ChatGPT email reply and save responses to Google Sheets.json` | GPT email replies + save to Sheets |
| `Send specific PDF attachments from Gmail to Google Drive using OpenAI.json` | Sort PDF attachments and send to Drive |
| `GoogleCalendar_Form_Automation_Triggered.json` | Create calendar events from forms |
| `HttpHtmlextract_Create_Webhook.json` | Extract HTML from URLs and save |

#### Tools Required
- **Google OAuth2 Credentials** or **Service Account**
- Permissions: Gmail, Drive, Sheets, Calendar, Docs, BigQuery, Slides

---

### 4 — Messaging

**Folder:** `4_Messaging/` | **304 workflows**

The largest category — covers all major instant messaging platforms.

#### Telegram (80+ workflows)

| File | Description |
|-------|--------|
| `Telegram_Schedule_Automation_Scheduled.json` | Scheduled Telegram messages |
| `Openai_Telegram_Automate_Triggered.json` | Telegram bot with OpenAI |
| `Rssfeedread_Telegram_Create_Scheduled.json` | Publish RSS to Telegram |
| `Youtube_Telegram_Send_Scheduled.json` | YouTube summaries on Telegram |
| `Telegram_Nasa_Send_Scheduled.json` | Daily NASA photo on Telegram |
| `Twitter_Telegram_Create_Triggered.json` | Repost Tweets to Telegram |
| `Openweathermap_Telegram_Automate_Triggered.json` | Weather alerts on Telegram |
| `Openai_Telegram_Automate_Triggered.json` | GPT replies on Telegram |
| `Nocodb_Telegram_Create_Webhook.json` | NocoDB notifications on Telegram |
| `Telegram_GoogleCalendar_Automation_Webhook.json` | Manage calendar via Telegram |
| `Telegram_Googledocs_Automate_Triggered.json` | Create Google Docs from Telegram |
| `Telegram_Splitout_Automation_Webhook.json` | Process and distribute messages |
| `Telegram_Redis_Create_Webhook.json` | Store Redis data from Telegram |
| `Telegram_Stickynote_Automation_Triggered.json` | Automated Telegram notes |
| `Linkedin_Telegram_Automation_Scheduled.json` | Share LinkedIn on Telegram |
| `Telegram to Spotify with OpenAI.json` | Control Spotify from Telegram |
| `Telegram chat with PDF.json` | Chat with PDFs via Telegram |

#### Slack (40+ workflows)

| File | Description |
|-------|--------|
| `Slack_Stripe_Create_Triggered.json` | Stripe notifications in Slack |
| `GitHub_Slack_Create_Triggered.json` | GitHub notifications in Slack |
| `Error_Slack_Automate_Triggered.json` | Error alerts in Slack |
| `Woocommerce_Slack_Create_Triggered.json` | WooCommerce notifications in Slack |
| `Rssfeedread_Slack_Automation_Scheduled.json` | RSS summaries in Slack |
| `Slack_Typeform_Create_Triggered.json` | Typeform responses in Slack |
| `GoogleCalendar_Slack_Create_Webhook.json` | Calendar events on Slack |
| `Lemlist_Slack_Create_Webhook.json` | Lemlist stats in Slack |
| `Mautic_Slack_Send_Triggered.json` | Mautic alerts in Slack |
| `Slack slash commands AI Chat Bot.json` | Slack bot with AI commands |
| `Sentiment Analysis Tracking on Support Issues with Linear and Slack.json` | Track sentiment of support tickets |

#### Discord

| File | Description |
|-------|--------|
| `Webhook_Discord_Automate_Webhook.json` | Discord notifications via Webhook |
| `Send daily translated Calvin and Hobbes Comics to Discord.json` | Daily translated comics on Discord |
| `Share YouTube Videos with AI Summaries on Discord.json` | YouTube summaries on Discord |
| `Graphql_Discord_Automate_Scheduled.json` | GraphQL data on Discord |
| `HTTP_Discord_Monitor_Scheduled.json` | Monitor HTTP services and notify Discord |

#### WhatsApp / Twilio

| File | Description |
|-------|--------|
| `Respond to WhatsApp Messages with AI Like a Pro!.json` | Respond to WhatsApp with AI |
| `Whatsapp_Stickynote_Automation_Webhook.json` | WhatsApp Business automation |
| `Mautic_Twilio_Update_Triggered.json` | SMS via Twilio from Mautic |
| `Openweathermap_Twilio_Automate_Webhook.json` | Weather SMS alerts |
| `Telegram AI Bot_ NeurochainAI Text & Image - NeurochainAI Basic API Integration.json` | AI bot with text and image capabilities |

---

### 5 — CRM and Marketing

**Folder:** `5_CRM_Marketing/` | **87 workflows**

Customer Relationship Management and Marketing Automation.

#### Featured Workflows

| File | Description |
|-------|--------|
| `HubSpot_Clearbit_Update_Triggered.json` | Enrich HubSpot with Clearbit |
| `HubSpot_Mailchimp_Create_Scheduled.json` | Sync HubSpot with Mailchimp |
| `Shopify_HubSpot_Create_Triggered.json` | Shopify customers → HubSpot |
| `Zendesk_HubSpot_Create_Scheduled.json` | Connect Zendesk to HubSpot |
| `Slack_HubSpot_Send_Triggered.json` | HubSpot notifications in Slack |
| `Calendly_Mautic_Create_Triggered.json` | Calendly bookings → Mautic |
| `Shopify_Mautic_Create_Triggered.json` | Shopify customers → Mautic |
| `Mautic_Woocommerce_Create_Triggered.json` | WooCommerce customers → Mautic |
| `Typeform_Airtable_Automation_Triggered.json` | Typeform responses → Airtable |
| `Mattermost_Lemlist_Automate_Triggered.json` | Lemlist campaigns from Mattermost |
| `Social Media Analysis and Automated Email Generation.json` | Social analysis + marketing email generation |
| `Qualify replies from Pipedrive persons with AI.json` | Qualify Pipedrive replies with AI |
| `Airtable_Lemlist_Automate.json` | Run Lemlist campaigns from Airtable |
| `Autopilot_Airtable_Automate_Triggered.json` | Sync Autopilot with Airtable |
| `Getresponse_Airtable_Import_Triggered.json` | Import GetResponse to Airtable |

---

### 6 — Project Management

**Folder:** `6_Project_Mgmt/` | **263 workflows**

Automating task management, projects, and work tracking.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Asana_Notion_Create_Triggered.json` | Asana tasks → Notion |
| `Zendesk_Asana_Create_Webhook.json` | Zendesk tickets → Asana tasks |
| `Zendesk_GitHub_Create_Webhook.json` | Zendesk tickets → GitHub Issues |
| `Zendesk_Jira_Create_Webhook.json` | Zendesk tickets → Jira |
| `Trello_GoogleCalendar_Create_Scheduled.json` | Trello cards → Google Calendar |
| `Clickup_Notion_Update_Triggered.json` | Sync ClickUp with Notion |
| `Calendly_Notion_Automate_Triggered.json` | Calendly bookings → Notion |
| `Typeform_Clickup_Automation_Triggered.json` | Typeform responses → ClickUp tasks |
| `Mautic_Mondaycom_Create_Triggered.json` | Leads → Monday.com |
| `Qualifying Appointment Requests with AI & n8n Forms.json` | Filter appointment requests with AI |
| `Zoom AI Meeting Assistant creates mail summary, ClickUp tasks and follow-up call.json` | Zoom summary + ClickUp tasks |
| `Turn Emails into AI-Enhanced Tasks in Notion (Multi-User Support) with Gmail, Airtable and Softr.json` | Emails → Notion tasks with AI |
| `Use AI to organize your Todoist Inbox.json` | Organize Todoist with AI |
| `Notion knowledge base AI assistant.json` | AI assistant from Notion knowledge base |
| `Notion AI Assistant Generator.json` | Notion AI tools generator |
| `Suggest meeting slots using AI.json` | Suggest meeting slots with AI |
| `Jira_Stickynote_Sync_Triggered.json` | Sync Jira with notes |
| `Stickynote_Notion_Create_Webhook.json` | Save notes to Notion |
| `Calendly_Filter_Create_Triggered.json` | Filter Calendly bookings |
| `Trello_Googlecloudnaturallanguage_Automate_Triggered.json` | Analyze Trello cards with NLP |

---

### 7 — E-commerce and Finance

**Folder:** `7_Ecommerce_Finance/` | **36 workflows**

Ecommerce automation and payment processing.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Shopify_Onfleet_Create_Triggered.json` | Shopify orders → Onfleet for delivery |
| `Shopify_Zendesk_Create_Triggered.json` | Shopify complaints → Zendesk |
| `Shopify_Twitter_Create_Triggered.json` | Shopify products → Twitter |
| `HTTP_Stripe_Create_Webhook.json` | Process Stripe events |
| `HTTP_Stripe_Sync_Webhook.json` | Sync Stripe data |
| `Woocommerce_Slack_Create_Triggered.json` | WooCommerce notifications → Slack |
| `Mautic_Woocommerce_Create_Triggered.json` | WooCommerce customers → Mautic |
| `Quickbooks_Onfleet_Create_Triggered.json` | QuickBooks + Onfleet |
| `Reconcile Rent Payments with Local Excel Spreadsheet and OpenAI.json` | Reconcile payments with AI |
| `Personal Shopper Chatbot for WooCommerce with RAG using Google Drive and openAI.json` | WooCommerce personal shopper bot |
| `Upload to Instagram and Tiktok from Google Drive.json` | Publish Drive content to Instagram/TikTok |
| `Optimize & Update Printify Title and Description Workflow.json` | Optimize Printify products with AI |
| `Monthly Spotify Track Archiving and Playlist Classification.json` | Monthly Spotify archiving |

---

### 8 — Social Media

**Folder:** `8_Social_Media/` | **32 workflows**

Automating posting and analysis on social media platforms.

#### Featured Workflows

| File | Description |
|-------|--------|
| `OpenAI-powered tweet generator.json` | Generate tweets with AI |
| `Twitter Virtual AI Influencer.json` | Virtual AI influencer on Twitter |
| `Post New YouTube Videos to X.json` | Post YouTube to X/Twitter |
| `Twitter_Slack_Automation_Scheduled.json` | Monitor Twitter → Slack |
| `Twitter_Strava_Create_Triggered.json` | Post Strava to Twitter |
| `Linkedin_Telegram_Automation_Scheduled.json` | LinkedIn → Telegram |
| `Linkedin_Wordpress_Automation_Webhook.json` | WordPress → LinkedIn |
| `Scrape Trustpilot Reviews with DeepSeek, Analyze Sentiment with OpenAI.json` | Scrape + analyze Trustpilot reviews |
| `Reddit AI digest.json` | Daily Reddit digest with AI |
| `Summarize YouTube Videos from Transcript.json` | Summarize YouTube from transcripts |
| `Schedule_Youtube_Create_Scheduled.json` | Schedule YouTube content |
| `Form_Youtube_Update_Triggered.json` | Update YouTube from forms |
| `HTTP_Medium_Automation_Webhook.json` | Medium posting automation |

---

### 9 — DevOps and Code

**Folder:** `9_DevOps/` | **53 workflows**

CI/CD automation, code monitoring, and developer operations.

#### Featured Workflows

| File | Description |
|-------|--------|
| `GitHub_Slack_Create_Triggered.json` | GitHub notifications → Slack |
| `GitHub_Slack_Automation_Triggered.json` | Comprehensive GitHub + Slack automation |
| `Travisci_GitHub_Automate_Triggered.json` | TravisCI → GitHub |
| `GitHub_Cron_Create_Scheduled.json` | Scheduled GitHub tasks |
| `Gitlab_Code_Create_Triggered.json` | GitLab automation |
| `Stopanderror_GitHub_Automate_Webhook.json` | Handle GitHub Webhook errors |
| `Executecommand_Localfile_Automation_Triggered.json` | Execute Shell commands |
| `Code_Executecommand_Automation_Webhook.json` | Shell commands via Webhook |
| `Proxmox AI Agent with n8n and Generative AI Integration.json` | AI agent to manage Proxmox |
| `UTM Link Creator & QR Code Generator with Scheduled Google Analytics Reports.json` | UTM links + QR codes |
| `Using External Workflows as Tools in n8n.json` | Use sub-workflows as tools |
| `Bitbucket_Automate_Triggered.json` | Bitbucket automation |
| `Bitly_Datetime_Update_Webhook.json` | Bitly link shortening |

---

### 10 — Database and Storage

**Folder:** `10_Database_Storage/` | **113 workflows**

Integrations with cloud/local databases and storage services.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Postgres_Code_Automation_Webhook.json` | PostgreSQL via Webhook |
| `Code_Postgres_Automate_Triggered.json` | PostgreSQL automation |
| `Airtable_Mindee_Automate_Webhook.json` | Invoices → Airtable via Mindee OCR |
| `Airtable_Lemlist_Automate.json` | Airtable → Lemlist campaigns |
| `Awss3_GoogleDrive_Import_Triggered.json` | AWS S3 → Google Drive |
| `Awss3_Compression_Automate_Triggered.json` | Automatically compress S3 files |
| `Supabase Insertion & Upsertion & Retrieval.json` | Basic Supabase operations |
| `Upsert huge documents in a vector store with Supabase and Notion.json` | Huge docs → Supabase Vector |
| `MongoDB AI Agent - Intelligent Movie Recommendations.json` | AI movie recommendations from MongoDB |
| `Clockify_Webhook_Sync_Webhook.json` | Clockify sync |
| `Odoo_Code_Import_Scheduled.json` | Import Odoo data |
| `Parse PDF with LlamaParse and save to Airtable.json` | PDF → Airtable via LlamaParse |
| `Vector Database as a Big Data Analysis Tool for AI Agents [1_3 anomaly][1_2 KNN].json` | Big Data analysis with Vector DB |
| `Autopilot_Airtable_Automate_Triggered.json` | Autopilot → Airtable |
| `Elasticsearch_Cron_Create_Webhook.json" | Elasticsearch automation |
| `Redis_Code_Create_Scheduled.json` | Scheduled Redis tasks |

---

### 11 — Email

**Folder:** `11_Email/` | **23 workflows**

IMAP/SMTP protocols and email sending services.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Emailreadimap_Nextcloud_Send.json` | IMAP → Nextcloud |
| `Emailreadimap_Markdown_Send.json` | IMAP → Markdown |
| `HTTP_Emailreadimap_Create_Webhook.json` | IMAP via Webhook |
| `Manual_Sendgrid_Create_Triggered.json` | Send with SendGrid |
| `Manual_Mailgun_Automate_Triggered.json` | Send with Mailgun |
| `Manual_Mailjet_Automate_Triggered.json` | Send with Mailjet |
| `Mautic_Gmail_Send_Triggered.json` | Mautic → Gmail |
| `Cortex_Emailreadimap_Send.json` | Email security analysis |
| `Modular & Customizable AI-Powered Email Routing_ Text Classifier for eCommerce.json` | Intelligent email routing with AI |
| `Summarize your emails with A.I. (via Openrouter) and send to Line messenger.json` | Summarize emails + send to Line |
| `Mailjet_Gmail_Create_Triggered.json` | Mailjet → Gmail |
| `Emailsend_Code_Automation_Webhook.json` | Programmatic email sending |

---

### 12 — File and Media

**Folder:** `12_File_Media/` | **127 workflows**

Processing files, images, PDFs, RSS, and media conversion.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Code_Editimage_Automation_Webhook.json` | Edit images automatically |
| `Code_Readpdf_Send_Triggered.json` | Read PDF and send content |
| `Code_Extractfromfile_Automate_Triggered.json` | Extract data from files |
| `Writebinaryfile_Spreadsheetfile_Automate.json` | Write data to Spreadsheets |
| `Readbinaryfile_Spreadsheetfile_Create.json` | Binary → Spreadsheet |
| `Rssfeedread_Htmlextract_Create_Scheduled.json` | RSS + HTML extraction |
| `Googleslides_Extractfromfile_Create_Triggered.json` | Extract from Google Slides |
| `Narrating over a Video using Multimodal AI.json` | AI voiceover for video |
| `Transform Image to Lego Style Using Line and Dall-E.json` | Convert images to LEGO style |
| `Speed Up Social Media Banners With BannerBear.com.json` | Automatic social media banners |
| `Monthly Spotify Track Archiving and Playlist Classification.json` | Monthly Spotify archiving |
| `Obsidian Notes Read Aloud using AI_ Available as a Podcast Feed.json` | Obsidian notes as a podcast |
| `Translate audio using AI.json` | Translate audio with AI |
| `Siri AI Agent_ Apple Shortcuts powered voice template.json` | Siri AI voice agent |
| `Visual Regression Testing with Apify and AI Vision Model.json` | Visual testing for websites |
| `Airtable_Mindee_Automate_Webhook.json` | Mindee OCR invoices → Airtable |

---

### 13 — Utilities and Core

**Folder:** `13_Utilities_Core/` | **811 workflows**

The largest category — core utilities in n8n.

#### Featured Workflows

| File | Description |
|-------|--------|
| `Bitwarden_Automate.json` | Bitwarden password automation |
| `Openweathermap_Cron_Automate_Scheduled.json` | Periodic weather data |
| `Coingecko_Cron_Update_Scheduled.json` | Crypto prices |
| `Code_Schedule_Create_Scheduled.json` | JavaScript/Python code on a schedule |
| `Webhook_Respondtowebhook_Automation_Webhook.json` | Receive and respond to Webhooks |
| `Splitout_Code_Automation_Webhook.json` | Split and process data |
| `Wait_Code_Automation_Webhook.json` | Delay workflow execution |
| `Stopanderror_Code_Automation_Triggered.json` | n8n error handling |
| `Filter_Summarize_Automation_Triggered.json` | Filter and summarize data |
| `Datetime_Schedule_Automation_Scheduled.json` | Date and time operations |
| `HTTP_Schedule_Automation_Webhook.json` | Scheduled HTTP requests |
| `Executeworkflow_Summarize_Send_Triggered.json` | Execute external workflow + summary |
| `Executeworkflow_Hackernews_Create_Triggered.json` | Fetch Hacker News articles |
| `Query n8n Credentials with AI SQL Agent.json` | Query credentials with AI |
| `Simple Expense Tracker with n8n Chat, AI Agent and Google Sheets.json` | Personal expense tracker |
| `Organise Your Local File Directories With AI.json` | Organize files with AI |
| `Open Deep Research - AI-Powered Autonomous Research Workflow.json` | Autonomous deep research |
| `Use OpenRouter in n8n versions _1.78.json` | Use OpenRouter in n8n ≤1.78 |
| `Ultimate Scraper Workflow for n8n.json` | Comprehensive scraping tool |
| `Crypto_Airtable_Update_Webhook.json` | Crypto prices → Airtable |

#### Trigger Types

| Type | Description |
|------|-------------|
| `_Scheduled` | Runs on a Cron schedule |
| `_Triggered` | Runs on a specific event |
| `_Webhook` | Called via HTTP POST |
| `Manual_*` | Started manually with a button click |
| `Error_*` | Runs when an error occurs in another workflow |

---

## Tips and Best Practices

### Before You Start
1. **Setup Credentials First** in Settings → Credentials in n8n
2. **Read the Sticky Notes** inside each workflow — they contain important instructions
3. **Use Test Mode** (Execute Workflow) before activating

### Error Management
- Add an **Error Workflow** to every important workflow to receive failure notifications
- Workflows named `Error_*` are specifically designed for error handling
- Use `Stopanderror_*` workflows as reference

### Performance
- Large workflows benefit from `Splitout` and `SplitInBatches` for big data
- Use `Wait` nodes to avoid hitting API Rate Limits
- `Executeworkflow` allows splitting logic into reusable sub-workflows

### Security
- **Do not** put API keys directly in nodes — use Credentials
- **Do not share** JSON files containing real credentials
- Enable **Two-Factor Authentication** on your n8n instance

---

## Requirements

| Requirement | Recommended Version |
|-------------|:-------------------:|
| **n8n** | v1.40+ |
| **Node.js** | v18+ |
| **Docker** (for self-hosting) | v20+ |

---

*Maintained by **Amjed Khaled***
