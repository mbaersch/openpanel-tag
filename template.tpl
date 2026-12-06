___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "OpenPanel (unofficial)",
  "categories": [
    "ANALYTICS",
    "SESSION_RECORDING"
  ],
  "brand": {
    "id": "mbaersch",
    "displayName": "mbaersch",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABABAMAAABYR2ztAAAAMFBMVEV0nPKUs/XT4Puxx/dFe+4tauwAAAAkZOwRcvckZOsAAP8lZOv9/v4YW+lShO/l7PyE38DwAAAAEHRSTlP//////+gAqgRXAf7/////V9N0PQAAAeZJREFUeNrtlb9rU1EUxz/vvAiS/tK0ta3a8PIQQXGI9cdYgkK3QujgICJBV/E/UIqgoIOKQ10zdXZoBynBgFN/UDqUCg7JpaCgYq1WE3mNtw7vvYamN3fUpXe6550P555zvufd60y/TeVotxrVVfeS296P9PyWqsUPiQ25iHVddbuzVmDbmbNHQDgA/jEgPr4Xbz0A3w8Fjz46l3uc9TUFkLkQrCiCU8Ml1QR6b7wGcmUFMjpXe3ATvUhhsnnEnSLATArofUVyGXkMjzwgnIf68ZD7eUIxEIB0vR8AvsUR5EmUamcKvgI/OAPwIgb6nsdFjZrL/AJwGmDKMwFSAG7NfwC6lTHCEXCf0ZmHPyMmQBfhexo9BWRNwFDUsEw7LZLRXgNxku8A7lrUPJyHX54F0C/hurLNQ7J/omwdGN14o+J5qBmJSrMKJ6pEAGMnP2ZhC+QTsGnUIgcdI/7gJLDvQkoArAAzR/sWoPZUmbSYBjoqC1EzDWqe2zXvmeWu5iOrdt8cQc9G1m0PtvYC4VTLRAmgHmg4tg07my2/nl4aA+pnNfC5AFdaygQ1f+j8zniYwcNrJ5dVyxGA3+x+Wir7Iux6Aa0OrsH/Arja/iwGkrMHSMiSHShJpmzzN1KS3ihaMqiu/wVZcoAziPByFwAAAABJRU5ErkJggg\u003d\u003d"
  },
  "description": "Unofficial OpenPanel tag: loads OpenPanel with optional consent check, mirrors events to dataLayer. Uses OpenPanel JS API (track, screen view, identify, groups, revenue).",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize OpenPanel (load script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Fire once per page, e.g. on \u0027Initialization - All Pages\u0027. Firing it again is safe: script is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "clientId",
        "displayName": "Client ID",
        "simpleValueType": true,
        "valueHint": "e.g. 2d5b4c1a-...",
        "help": "Dashboard: project settings \u003e clients.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "TEXT",
        "name": "apiUrl",
        "displayName": "API URL (self-hosted only)",
        "simpleValueType": true,
        "valueHint": "https://api.openpanel.dev",
        "help": "Leave empty for OpenPanel Cloud. Self-hosted: URL of your API, e.g. https://analytics.example.com/api"
      },
      {
        "type": "TEXT",
        "name": "scriptUrl",
        "displayName": "Script URL",
        "simpleValueType": true,
        "valueHint": "https://openpanel.dev/op1.js",
        "help": "Leave empty to load op1.js from openpanel.dev, also for self-hosted instances. A different URL requires adding it to permission \u0027Injects scripts\u0027 of this template, otherwise tag fails."
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM\u0027s built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Without consent no script is loaded."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on same page, OpenPanel is loaded via consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{OpenPanel Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on a CMP\u0027s consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "stopOnRevoke",
            "checkboxText": "Stop sending data when consent is revoked",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "Drops all further events. If consent is granted again on same page, tracking resumes.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "none",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "trackingGroup",
        "displayName": "Automatic tracking",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "trackScreenViews",
            "checkboxText": "Track screen views (incl. history changes in SPAs)",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "trackScreenViews"
          },
          {
            "type": "CHECKBOX",
            "name": "trackHashChanges",
            "checkboxText": "Use hash changes instead of history changes",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "trackHashChanges",
            "enablingConditions": [
              {
                "paramName": "trackScreenViews",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "trackOutgoingLinks",
            "checkboxText": "Track outgoing links (event link_out)",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "trackOutgoingLinks"
          },
          {
            "type": "CHECKBOX",
            "name": "trackAttributes",
            "checkboxText": "Track clicks on elements with data-track attribute",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "trackAttributes"
          },
          {
            "type": "CHECKBOX",
            "name": "debug",
            "checkboxText": "Debug output in browser console",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "debug"
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "replayGroup",
        "displayName": "Session replay",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "replayEnabled",
            "checkboxText": "Record session replays",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "sessionReplay.enabled. Recorder script op1-replay.js is loaded by OpenPanel from same location as op1.js."
          },
          {
            "type": "TEXT",
            "name": "replaySampleRate",
            "displayName": "Sample rate",
            "simpleValueType": true,
            "valueHint": "1",
            "help": "Share of sessions to record, 0 to 1.",
            "valueValidators": [
              {
                "type": "REGEX",
                "args": [
                  "^\\s*(0(\\.\\d+)?|1(\\.0+)?)?\\s*$|^\\s*\\{\\{.+\\}\\}\\s*$"
                ],
                "errorMessage": "Please enter a number from 0 to 1."
              }
            ],
            "enablingConditions": [
              {
                "paramName": "replayEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "replayMaskAllInputs",
            "checkboxText": "Mask all inputs",
            "simpleValueType": true,
            "defaultValue": true,
            "enablingConditions": [
              {
                "paramName": "replayEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "replayMaskAllText",
            "checkboxText": "Mask all text",
            "simpleValueType": true,
            "defaultValue": true,
            "enablingConditions": [
              {
                "paramName": "replayEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "replayUnmaskTextSelector",
            "displayName": "Unmask text selector",
            "simpleValueType": true,
            "valueHint": "[data-openpanel-unmask]",
            "help": "Elements whose text is not masked.",
            "enablingConditions": [
              {
                "paramName": "replayEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "replayBlockSelector",
            "displayName": "Block selector",
            "simpleValueType": true,
            "valueHint": ".no-replay",
            "help": "Elements not recorded at all.",
            "enablingConditions": [
              {
                "paramName": "replayEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "replayIgnoreSelector",
            "displayName": "Ignore selector",
            "simpleValueType": true,
            "valueHint": "input.secret",
            "help": "Inputs whose changes are ignored.",
            "enablingConditions": [
              {
                "paramName": "replayEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "eventsGroup",
        "displayName": "Events to dataLayer",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "eventsEnabled",
            "checkboxText": "Push OpenPanel events to dataLayer",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "One dataLayer event per OpenPanel track event (incl. screen_view, link_out and data-track clicks) with parameter openpanel_event. Properties are not pushed."
          },
          {
            "type": "TEXT",
            "name": "eventName",
            "displayName": "Event name",
            "simpleValueType": true,
            "valueHint": "openpanel_track",
            "help": "Do not fire this tag\u0027s Track action on this event: that creates a loop.",
            "enablingConditions": [
              {
                "paramName": "eventsEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "defaultValue": "openpanel_track"
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "identifyEnabled",
        "checkboxText": "Identify",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027identify\u0027). Name and email are sent to OpenPanel, not to dataLayer."
      },
      {
        "type": "TEXT",
        "name": "identifyProfileId",
        "displayName": "Profile ID",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identifyFirstName",
        "displayName": "First name",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identifyLastName",
        "displayName": "Last name",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identifyEmail",
        "displayName": "Email",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "identifyAvatar",
        "displayName": "Avatar URL",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "identifyProperties",
        "displayName": "Profile properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "globalPropertiesEnabled",
        "checkboxText": "Set global properties",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027setGlobalProperties\u0027): added to all following events on this page."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "globalProperties",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "globalPropertiesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "upsertGroupEnabled",
        "checkboxText": "Create / update group",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027upsertGroup\u0027)"
      },
      {
        "type": "TEXT",
        "name": "groupId",
        "displayName": "Group ID",
        "simpleValueType": true,
        "valueHint": "e.g. org_acme",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "upsertGroupEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "groupType",
        "displayName": "Group type",
        "simpleValueType": true,
        "valueHint": "e.g. company",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "upsertGroupEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "groupName",
        "displayName": "Group name",
        "simpleValueType": true,
        "valueHint": "e.g. Acme Inc",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "upsertGroupEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "groupProperties",
        "displayName": "Group properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "upsertGroupEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "setGroupsEnabled",
        "checkboxText": "Assign groups",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027setGroups\u0027): following events of this page belong to these groups."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "setGroupIds",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Group ID",
            "name": "id",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "newRowButtonText": "Add group",
        "enablingConditions": [
          {
            "paramName": "setGroupsEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "screenViewEnabled",
        "checkboxText": "Screen view",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027screenView\u0027): virtual pageview. A path equal to last tracked path is ignored by OpenPanel."
      },
      {
        "type": "TEXT",
        "name": "screenViewPath",
        "displayName": "Path or URL",
        "simpleValueType": true,
        "valueHint": "{{Page URL}}",
        "help": "Empty: current URL.",
        "enablingConditions": [
          {
            "paramName": "screenViewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "screenViewProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "screenViewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "trackEnabled",
        "checkboxText": "Track event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027track\u0027)"
      },
      {
        "type": "TEXT",
        "name": "trackName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. signup",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "trackProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "trackEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "counterEnabled",
        "checkboxText": "Increment / decrement profile property",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027increment\u0027) / op(\u0027decrement\u0027)"
      },
      {
        "type": "RADIO",
        "name": "counterAction",
        "displayName": "Action",
        "radioItems": [
          {
            "value": "increment",
            "displayValue": "Increment"
          },
          {
            "value": "decrement",
            "displayValue": "Decrement"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "increment",
        "enablingConditions": [
          {
            "paramName": "counterEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "counterProfileId",
        "displayName": "Profile ID",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "counterEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "counterProperty",
        "displayName": "Property",
        "simpleValueType": true,
        "valueHint": "e.g. logins",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "counterEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "counterValue",
        "displayName": "Value",
        "simpleValueType": true,
        "valueHint": "1",
        "help": "Empty: 1.",
        "valueValidators": [
          {
            "type": "REGEX",
            "args": [
              "^\\s*-?\\d+(\\.\\d+)?\\s*$|^\\s*\\{\\{.+\\}\\}\\s*$"
            ],
            "errorMessage": "Please enter a number."
          }
        ],
        "enablingConditions": [
          {
            "paramName": "counterEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "revenueEnabled",
        "checkboxText": "Revenue",
        "simpleValueType": true,
        "defaultValue": false
      },
      {
        "type": "GROUP",
        "name": "grpRevenue",
        "displayName": "Revenue",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "SELECT",
            "name": "revenueAction",
            "displayName": "Action",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "revenue",
                "displayValue": "Send revenue (op(\u0027revenue\u0027))"
              },
              {
                "value": "pendingRevenue",
                "displayValue": "Store pending revenue in sessionStorage (op(\u0027pendingRevenue\u0027))"
              },
              {
                "value": "flushRevenue",
                "displayValue": "Send pending revenue (op(\u0027flushRevenue\u0027))"
              },
              {
                "value": "clearRevenue",
                "displayValue": "Discard pending revenue (op(\u0027clearRevenue\u0027))"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "revenue",
            "help": "Pending revenue survives page loads until it is sent or discarded.",
            "enablingConditions": []
          },
          {
            "type": "TEXT",
            "name": "revenueAmount",
            "displayName": "Amount",
            "simpleValueType": true,
            "valueHint": "{{Order Value}}",
            "help": "Amount in currency units without currency, e.g. 42.42, 42,42 or 1.234,56. OpenPanel expects integer cents: template converts and rounds (42,42 is sent as 4242).",
            "valueValidators": [],
            "enablingConditions": [
              {
                "paramName": "revenueAction",
                "paramValue": "revenue",
                "type": "EQUALS"
              },
              {
                "paramName": "revenueAction",
                "paramValue": "pendingRevenue",
                "type": "EQUALS"
              }
            ],
            "defaultValue": 0
          },
          {
            "type": "CHECKBOX",
            "name": "revenueInCents",
            "checkboxText": "Amount is already in cents",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "Amount is sent as is (rounded to an integer), without multiplying by 100.",
            "enablingConditions": [
              {
                "paramName": "revenueAction",
                "paramValue": "revenue",
                "type": "EQUALS"
              },
              {
                "paramName": "revenueAction",
                "paramValue": "pendingRevenue",
                "type": "EQUALS"
              }
            ]
          }
        ],
        "enablingConditions": [
          {
            "paramName": "revenueEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "revenueProperties",
        "displayName": "Properties",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add property",
        "enablingConditions": [
          {
            "paramName": "revenueEnabled",
            "paramValue": true,
            "type": "EQUALS"
          },
          {
            "paramName": "revenueAction",
            "paramValue": "flushRevenue",
            "type": "NOT_EQUALS"
          },
          {
            "paramName": "revenueAction",
            "paramValue": "clearRevenue",
            "type": "NOT_EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "clearEnabled",
        "checkboxText": "Clear profile (logout)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "op(\u0027clear\u0027): resets profile ID, groups and session."
      }
    ],
    "help": "Actions run in this order: identify, global properties, groups, screen view, track, increment / decrement, revenue, clear. They are buffered until OpenPanel has loaded."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromWindow = require('copyFromWindow');
const createQueue = require('createQueue');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const logToConsole = require('logToConsole');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Math = require('Math');
const Object = require('Object');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const dataLayerPush = createQueue('dataLayer');

const LOG_PREFIX = '[OpenPanel tag]';
const DEFAULT_SCRIPT_URL = 'https://openpanel.dev/op1.js';

// templateStorage is shared by all tags of this template on a page. It keeps
// loading state, consent state and buffered calls across tag executions.
const KEY_REQUESTED = 'scriptRequested';
const KEY_LOADED = 'loaded';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';
const KEY_PENDING = 'pendingCalls';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value).trim() !== '';
}

function isTruthyConsent(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

// Returns a number or undefined for empty or invalid input.
function toNumber(value) {
  if (!isSet(value)) return undefined;
  const n = makeNumber(value);
  return n === n ? n : undefined;
}

// Accepts 42.42, 42,42, 1.234,56 and 1,234.56: with both separators the last one is
// decimal; a single separator occurring more than once is a thousands separator.
function parseAmount(value) {
  if (getType(value) === 'number') return value;
  const chars = str(value).trim().split('').filter(function (c) {
    return '0123456789,.-'.indexOf(c) >= 0;
  });
  let s = chars.join('');
  if (s === '' || s === '-') return undefined;
  const comma = s.lastIndexOf(',');
  const dot = s.lastIndexOf('.');
  let decimal = '';
  if (comma >= 0 && dot >= 0) {
    decimal = comma > dot ? ',' : '.';
  } else if (comma >= 0 && s.indexOf(',') === comma) {
    decimal = ',';
  } else if (dot >= 0 && s.indexOf('.') === dot) {
    decimal = '.';
  }
  const thousands = decimal === ',' ? '.' : (decimal === '.' ? ',' : '');
  s = s.split(thousands === '' ? ',' : thousands).join('');
  if (thousands === '') s = s.split('.').join('');
  if (decimal === ',') s = s.split(',').join('.');
  return toNumber(s);
}

// OpenPanel rejects revenue that is not an integer number of cents.
function toCents(value, inCents) {
  const amount = parseAmount(value);
  if (amount === undefined) return undefined;
  return Math.round(inCents ? amount : amount * 100);
}

// Values from variables keep their type (number, boolean, object).
function tableToObject(rows) {
  const result = {};
  (rows || []).forEach(function (row) {
    const key = str(row.key).trim();
    if (key === '') return;
    result[key] = row.value === undefined || row.value === null ? '' : row.value;
  });
  return result;
}

function tableToList(rows, name) {
  return (rows || [])
    .map(function (row) { return str(row[name]).trim(); })
    .filter(function (s) { return s !== ''; });
}

/* ---------- OpenPanel calls ---------- */

function isReady() {
  if (templateStorage.getItem(KEY_STOPPED)) return false;
  if (templateStorage.getItem(KEY_LOADED)) return true;
  // Detects OpenPanel loaded outside of this template.
  return !templateStorage.getItem(KEY_REQUESTED) &&
    getType(copyFromWindow('openpanel.ready')) === 'function';
}

// window.op is a Proxy without apply(), so callInWindow('op', method) throws.
// op.<method> returns the SDK method bound to the OpenPanel instance.
function invokeOp(method, args) {
  const a = args || [];
  const path = 'op.' + method;
  if (a.length === 0) {
    callInWindow(path);
  } else if (a.length === 1) {
    callInWindow(path, a[0]);
  } else {
    callInWindow(path, a[0], a[1]);
  }
}

function callOp(method, args) {
  const a = args || [];
  if (isReady()) {
    invokeOp(method, a);
    log('op(\'' + method + '\') called', a);
    return;
  }
  // Buffering after revocation would send these calls once consent is granted again.
  if (templateStorage.getItem(KEY_STOPPED)) {
    log('op(\'' + method + '\') dropped: consent revoked', a);
    return;
  }
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  pending.push({ method: method, args: a });
  templateStorage.setItem(KEY_PENDING, pending);
  log('op(\'' + method + '\') buffered until OpenPanel is loaded', a);
}

function drainPendingCalls() {
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  if (pending.length === 0 || !isReady()) return;
  templateStorage.setItem(KEY_PENDING, []);
  pending.forEach(function (call) {
    invokeOp(call.method, call.args);
    log('buffered op(\'' + call.method + '\') called', call.args);
  });
}

/* ---------- initialization ---------- */

// OpenPanel calls filter() for every payload before sending it. Returning
// false drops it, which stops all data transfer after consent is revoked.
function filterPayload(item) {
  if (templateStorage.getItem(KEY_STOPPED)) return false;
  if (data.eventsEnabled && getType(item) === 'object' && item.type === 'track' &&
      getType(item.payload) === 'object') {
    const ev = {
      event: isSet(data.eventName) ? str(data.eventName).trim() : 'openpanel_track',
      openpanel_event: str(item.payload.name)
    };
    dataLayerPush(ev);
    log('dataLayer push', ev);
  }
  return true;
}

function buildConfig() {
  const cfg = {
    clientId: str(data.clientId).trim(),
    trackScreenViews: data.trackScreenViews === true,
    trackOutgoingLinks: data.trackOutgoingLinks === true,
    trackAttributes: data.trackAttributes === true,
    trackHashChanges: data.trackHashChanges === true,
    filter: filterPayload
  };
  if (isSet(data.apiUrl)) cfg.apiUrl = str(data.apiUrl).trim();
  if (data.debug) cfg.debug = true;
  if (data.replayEnabled) {
    const replay = {
      enabled: true,
      maskAllInputs: data.replayMaskAllInputs !== false,
      maskAllText: data.replayMaskAllText !== false
    };
    const rate = toNumber(data.replaySampleRate);
    if (rate !== undefined) replay.sampleRate = rate;
    if (isSet(data.replayUnmaskTextSelector)) replay.unmaskTextSelector = str(data.replayUnmaskTextSelector).trim();
    if (isSet(data.replayBlockSelector)) replay.blockSelector = str(data.replayBlockSelector).trim();
    if (isSet(data.replayIgnoreSelector)) replay.ignoreSelector = str(data.replayIgnoreSelector).trim();
    cfg.sessionReplay = replay;
  }
  return cfg;
}

function scriptUrl() {
  return isSet(data.scriptUrl) ? str(data.scriptUrl).trim() : DEFAULT_SCRIPT_URL;
}

function onScriptLoaded() {
  templateStorage.setItem(KEY_LOADED, true);
  // Fallback if filter() is not applied: queue instead of sending.
  if (templateStorage.getItem(KEY_STOPPED)) setInWindow('openpanel.options.disabled', true, true);
  drainPendingCalls();
}

// op1.js reads window.op.q once: the first entry must be init, later
// entries are replayed as op(method, ...args).
function load(done) {
  const url = scriptUrl();
  if (!templateStorage.getItem(KEY_REQUESTED)) {
    if (getType(copyFromWindow('openpanel.ready')) === 'function') {
      log('OpenPanel was already loaded by other code: init skipped');
      drainPendingCalls();
      done(true);
      return;
    }
    const queue = [['init', buildConfig()]];
    (templateStorage.getItem(KEY_PENDING) || []).forEach(function (call) {
      queue.push([call.method].concat(call.args));
    });
    if (!setInWindow('op', { q: queue }, false)) {
      fail('window.op already exists: OpenPanel not loaded');
      done(false);
      return;
    }
    templateStorage.setItem(KEY_PENDING, []);
    templateStorage.setItem(KEY_REQUESTED, true);
    log('init queued', queue);
  }
  // Cache token: script is only injected once per page.
  injectScript(url, function () {
    log('script loaded', url);
    onScriptLoaded();
    done(true);
  }, function () {
    log('ERROR: script could not be loaded', url);
    done(false);
  }, url);
}

function grantConsent(done) {
  if (templateStorage.getItem(KEY_STOPPED)) {
    templateStorage.setItem(KEY_STOPPED, false);
    if (templateStorage.getItem(KEY_LOADED)) {
      // Drops anything queued while consent was missing, then resumes sending.
      setInWindow('openpanel.queue', [], true);
      invokeOp('ready');
      drainPendingCalls();
    }
    log('consent granted again: tracking resumed');
    if (done) done(true);
    return;
  }
  load(done || function () {});
}

function revokeConsent() {
  if (!data.stopOnRevoke || templateStorage.getItem(KEY_STOPPED)) return;
  if (!templateStorage.getItem(KEY_REQUESTED)) return;
  templateStorage.setItem(KEY_STOPPED, true);
  if (templateStorage.getItem(KEY_LOADED)) setInWindow('openpanel.options.disabled', true, true);
  log('consent revoked: tracking stopped');
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthyConsent(data.manualConsent);
  return true;
}

function startInit(done) {
  if (!isSet(data.clientId)) {
    fail('client ID is missing');
    done(false);
    return;
  }
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        grantConsent();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    grantConsent(done);
  } else {
    log('no consent: OpenPanel not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- actions ---------- */

function runActions() {
  if (data.identifyEnabled) {
    if (isSet(data.identifyProfileId)) {
      const profile = { profileId: str(data.identifyProfileId).trim() };
      if (isSet(data.identifyFirstName)) profile.firstName = str(data.identifyFirstName);
      if (isSet(data.identifyLastName)) profile.lastName = str(data.identifyLastName);
      if (isSet(data.identifyEmail)) profile.email = str(data.identifyEmail);
      if (isSet(data.identifyAvatar)) profile.avatar = str(data.identifyAvatar);
      const props = tableToObject(data.identifyProperties);
      if (Object.keys(props).length > 0) profile.properties = props;
      callOp('identify', [profile]);
    } else {
      fail('identify skipped: profile ID is required');
    }
  }

  if (data.globalPropertiesEnabled) {
    const props = tableToObject(data.globalProperties);
    if (Object.keys(props).length > 0) callOp('setGlobalProperties', [props]);
  }

  if (data.upsertGroupEnabled) {
    if (isSet(data.groupId) && isSet(data.groupType) && isSet(data.groupName)) {
      const group = { id: str(data.groupId).trim(), type: str(data.groupType).trim(), name: str(data.groupName) };
      const props = tableToObject(data.groupProperties);
      if (Object.keys(props).length > 0) group.properties = props;
      callOp('upsertGroup', [group]);
    } else {
      fail('upsertGroup skipped: ID, type and name are required');
    }
  }

  if (data.setGroupsEnabled) {
    const ids = tableToList(data.setGroupIds, 'id');
    if (ids.length > 0) callOp('setGroups', [ids]);
  }

  if (data.screenViewEnabled) {
    const props = tableToObject(data.screenViewProperties);
    if (isSet(data.screenViewPath)) {
      callOp('screenView', [str(data.screenViewPath).trim(), props]);
    } else {
      callOp('screenView', [props]);
    }
  }

  if (data.trackEnabled) {
    if (isSet(data.trackName)) {
      callOp('track', [str(data.trackName).trim(), tableToObject(data.trackProperties)]);
    } else {
      fail('track skipped: event name is required');
    }
  }

  if (data.counterEnabled) {
    if (isSet(data.counterProfileId) && isSet(data.counterProperty)) {
      const counter = { profileId: str(data.counterProfileId).trim(), property: str(data.counterProperty).trim() };
      const value = toNumber(data.counterValue);
      if (value !== undefined) counter.value = value;
      callOp(data.counterAction === 'decrement' ? 'decrement' : 'increment', [counter]);
    } else {
      fail('increment / decrement skipped: profile ID and property are required');
    }
  }

  if (data.revenueEnabled) {
    const action = data.revenueAction || 'revenue';
    if (action === 'revenue' || action === 'pendingRevenue') {
      const amount = toCents(data.revenueAmount, data.revenueInCents === true);
      if (amount !== undefined) {
        callOp(action, [amount, tableToObject(data.revenueProperties)]);
      } else {
        fail(action + ' skipped: amount is not a number', data.revenueAmount);
      }
    } else {
      callOp(action);
    }
  }

  if (data.clearEnabled) callOp('clear');
}

/* ---------- main ---------- */

runActions();

if (data.initEnabled) {
  startInit(function (success) {
    if (success && !hasError) {
      data.gtmOnSuccess();
    } else {
      data.gtmOnFailure();
    }
  });
} else {
  drainPendingCalls();
  if (hasError) {
    data.gtmOnFailure();
  } else {
    data.gtmOnSuccess();
  }
}


___WEB_PERMISSIONS___
[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "dataLayer"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.identify"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.setGlobalProperties"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.upsertGroup"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.setGroups"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.screenView"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.track"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.increment"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.decrement"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.revenue"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.pendingRevenue"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.flushRevenue"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.clearRevenue"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.clear"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "op.ready"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "openpanel.ready"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "openpanel.options.disabled"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "openpanel.queue"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://openpanel.dev/op1.js"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]

___TESTS___

scenarios:
- name: Init queues config and loads script
  code: |-
    runCode(initData);

    assertThat(injected).isEqualTo(['https://openpanel.dev/op1.js']);
    assertThat(initConfig.clientId).isEqualTo('client-1');
    assertThat(initConfig.trackScreenViews).isEqualTo(true);
    assertThat(initConfig.trackHashChanges).isEqualTo(false);
    assertThat(initConfig.apiUrl).isEqualTo(undefined);
    assertThat(initConfig.sessionReplay).isEqualTo(undefined);
    assertApi('gtmOnSuccess').wasCalled();
- name: API URL, script URL and replay options
  code: |-
    initData.apiUrl = 'https://analytics.example.com/api';
    initData.scriptUrl = 'https://analytics.example.com/op1.js';
    initData.replayEnabled = true;
    initData.replaySampleRate = '0.5';
    initData.replayMaskAllText = false;
    initData.replayBlockSelector = '.no-replay';

    runCode(initData);

    assertThat(injected).isEqualTo(['https://analytics.example.com/op1.js']);
    assertThat(initConfig.apiUrl).isEqualTo('https://analytics.example.com/api');
    assertThat(initConfig.sessionReplay).isEqualTo({enabled: true, maskAllInputs: true, maskAllText: false,
      sampleRate: 0.5, blockSelector: '.no-replay'});
- name: Script load error fails tag
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertApi('gtmOnFailure').wasCalled();
- name: Missing client ID fails tag
  code: |-
    initData.clientId = '';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Actions of init tag are replayed after init in documented order
  code: |-
    initData.trackEnabled = true;
    initData.trackName = 'signup';
    initData.trackProperties = [{key: 'plan', value: 'pro'}, {key: 'seats', value: 3}];
    initData.identifyEnabled = true;
    initData.identifyProfileId = 'u-1';
    initData.identifyEmail = 'jane@example.com';
    initData.globalPropertiesEnabled = true;
    initData.globalProperties = [{key: 'app', value: 'web'}];

    runCode(initData);

    assertThat(opCalls).isEqualTo([
      ['identify', {profileId: 'u-1', email: 'jane@example.com'}],
      ['setGlobalProperties', {app: 'web'}],
      ['track', 'signup', {plan: 'pro', seats: 3}]
    ]);
- name: Actions after load call op directly
  code: |-
    runCode(initData);
    runCode({screenViewEnabled: true, screenViewPath: '/checkout', screenViewProperties: []});
    runCode({screenViewEnabled: true, screenViewProperties: [{key: 'step', value: '2'}]});

    assertThat(opCalls).isEqualTo([['screenView', '/checkout', {}], ['screenView', {step: '2'}]]);
- name: Actions without init are buffered until init
  code: |-
    runCode({setGroupsEnabled: true, setGroupIds: [{id: 'org_1'}, {id: 'org_2'}]});
    assertThat(opCalls).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    runCode(initData);
    assertThat(opCalls).isEqualTo([['setGroups', ['org_1', 'org_2']]]);
- name: Track events reach dataLayer without properties
  code: |-
    initData.eventsEnabled = true;

    runCode(initData);
    const sendTrack = initConfig.filter({type: 'track', payload: {name: 'link_out', properties: {href: 'x'}}});
    const sendIdentify = initConfig.filter({type: 'identify', payload: {profileId: 'u-1', email: 'a@b.c'}});

    assertThat(sendTrack).isEqualTo(true);
    assertThat(sendIdentify).isEqualTo(true);
    assertThat(dataLayer).isEqualTo([{event: 'openpanel_track', openpanel_event: 'link_out'}]);
- name: Invalid input is skipped and fails tag
  code: |-
    runCode(initData);
    runCode({identifyEnabled: true, identifyProfileId: '', revenueEnabled: true, revenueAction: 'revenue',
      revenueAmount: 'abc', trackEnabled: true, trackName: 'ok', trackProperties: []});

    assertThat(opCalls).isEqualTo([['track', 'ok', {}]]);
    assertApi('gtmOnFailure').wasCalled();
- name: Revenue, counter and clear
  code: |-
    runCode(initData);
    runCode({revenueEnabled: true, revenueAction: 'pendingRevenue', revenueAmount: '49,99',
      revenueProperties: [{key: 'currency', value: 'EUR'}], counterEnabled: true, counterAction: 'decrement',
      counterProfileId: 'u-1', counterProperty: 'credits', counterValue: '2', clearEnabled: true});
    runCode({revenueEnabled: true, revenueAction: 'flushRevenue'});

    assertThat(opCalls).isEqualTo([
      ['decrement', {profileId: 'u-1', property: 'credits', value: 2}],
      ['pendingRevenue', 4999, {currency: 'EUR'}],
      ['clear'],
      ['flushRevenue']
    ]);
- name: Revenue amount formats are converted to cents
  code: |-
    runCode(initData);
    const amounts = [42.42, '42.42', '42,42', '1.234,56', '1,234.56', '1.234.567', '19,9 EUR', '0', '-5,50'];
    amounts.forEach(function (a) {
      runCode({revenueEnabled: true, revenueAction: 'revenue', revenueAmount: a, revenueProperties: []});
    });
    runCode({revenueEnabled: true, revenueAction: 'revenue', revenueAmount: '4242', revenueInCents: true,
      revenueProperties: []});
    runCode({revenueEnabled: true, revenueAction: 'revenue', revenueAmount: 99.6, revenueInCents: true,
      revenueProperties: []});

    assertThat(opCalls.map(function (c) { return c[1]; })).isEqualTo(
      [4242, 4242, 4242, 123456, 123456, 123456700, 1990, 0, -550, 4242, 100]);
- name: GCM without consent does not load, consent granted later loads
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();

    listener('analytics_storage', true);
    assertThat(injected).isEqualTo(['https://openpanel.dev/op1.js']);
- name: Manual consent false does not load
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'false';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
- name: Revoked consent drops events, granted again resumes
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', false);
    assertThat(initConfig.filter({type: 'track', payload: {name: 'x'}})).isEqualTo(false);
    assertThat(win.openpanel.options.disabled).isEqualTo(true);

    runCode({trackEnabled: true, trackName: 'later', trackProperties: []});
    assertThat(opCalls).isEqualTo([]);

    listener('analytics_storage', true);
    assertThat(win.openpanel.queue).isEqualTo([]);
    assertThat(opCalls).isEqualTo([['ready']]);

    runCode({trackEnabled: true, trackName: 'after', trackProperties: []});
    assertThat(opCalls).isEqualTo([['ready'], ['track', 'after', {}]]);
    assertThat(initConfig.filter({type: 'track', payload: {name: 'x'}})).isEqualTo(true);
- name: Consent revoked while loading drops events
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    let finishLoad;
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });
    mock('injectScript', function (url, onSuccess) {
      injected.push(url);
      finishLoad = function () {
        simulateLoader();
        onSuccess();
      };
    });

    runCode(initData);
    listener('analytics_storage', false);
    finishLoad();

    assertThat(initConfig.filter({type: 'track', payload: {name: 'x'}})).isEqualTo(false);
    assertThat(win.openpanel.options.disabled).isEqualTo(true);
- name: OpenPanel loaded by other code is used directly
  code: |-
    win.openpanel = {ready: function () {}};
    initData.trackEnabled = true;
    initData.trackName = 'signup';
    initData.trackProperties = [];

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertThat(opCalls).isEqualTo([['track', 'signup', {}]]);
    assertApi('gtmOnSuccess').wasCalled();
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();

  let win = {};
  let dataLayer = [];
  let injected = [];
  let opCalls = [];
  let initConfig;

  const initData = {
    initEnabled: true,
    clientId: 'client-1',
    consentMode: 'none',
    stopOnRevoke: true,
    trackScreenViews: true,
    trackHashChanges: false,
    trackOutgoingLinks: true,
    trackAttributes: true,
    replayEnabled: false,
    replayMaskAllInputs: true,
    replayMaskAllText: true,
    eventsEnabled: false,
    eventName: 'openpanel_track'
  };

  const getPath = function (path) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length; i++) {
      if (obj === undefined || obj === null) return undefined;
      obj = obj[parts[i]];
    }
    return obj;
  };

  // Mimics op1.js: init from first queue entry, replay of all others.
  const simulateLoader = function () {
    if (win.openpanel) return;
    const queue = win.op.q;
    initConfig = queue[0][1];
    for (let i = 1; i < queue.length; i++) opCalls.push(queue[i]);
    win.openpanel = {options: {}, queue: ['queued'], ready: function () {}};
  };

  mock('setInWindow', function (path, value, override) {
    const parts = path.split('.');
    let obj = win;
    for (let i = 0; i < parts.length - 1; i++) {
      if (obj[parts[i]] === undefined) return false;
      obj = obj[parts[i]];
    }
    const last = parts[parts.length - 1];
    if (!override && obj[last] !== undefined) return false;
    obj[last] = value;
    return true;
  });

  mock('copyFromWindow', function (path) {
    return getPath(path);
  });

  mock('callInWindow', function (path, a, b) {
    const call = [path.split('.')[1]];
    if (a !== undefined) call.push(a);
    if (b !== undefined) call.push(b);
    opCalls.push(call);
  });

  mock('createQueue', function (name) {
    return function (obj) {
      dataLayer.push(obj);
    };
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    simulateLoader();
    onSuccess();
  });


___NOTES___

Source: https://github.com/mbaersch/openpanel-tag


