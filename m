Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33424606A33B
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QiABbkS8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB3A710FA98;
	Tue,  1 Dec 2026 16:22:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BC8910FA98
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142166; x=1827678166;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=+7y+VjK44+rM6dUFgDWSe/ObmVT20pmSugZ+z9PP6WQ=;
 b=QiABbkS8kpBDudPXDEvm3BuwTD1TllXqJqZIx9rWZkdoxF2aHIyWuFTG
 ESfpuilFGalqcx/GnGJaFCjkBoWUa71eBiI2V4MiiqZyOADominpDnzy4
 BQhANqze2QvXZRbGEBBo/H9AS9DwhFS1rpHPsPONKqwr3bbsv2r9KVZ7s
 qytCbSWpKPeHZRm2SpgjimIRVAxVVcbWgwODJFXsQGd2UsmcJ0bNB/gF3
 9rDwhXJhrzAEIGnRvnzrb7C72DCH1vAp44FdmLnNuiLNnW2oVMAlvMKzR
 nXcCBlDmhX7nw41oUrQXWzCIX5msKZsLtXP6j2jiWVlYLyVWdACJ9CBMq g==;
X-CSE-ConnectionGUID: YAScKvlCQMCf1INKKjiObQ==
X-CSE-MsgGUID: Kg45Y9NxT5WZV28PMj4gRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5020937"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5020937"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:41 -0800
X-CSE-ConnectionGUID: c+R1DRPJRLON4HYVSX8gnw==
X-CSE-MsgGUID: +Lgqfov6Qg+igkNbPIsAqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13444826"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:39 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:22:39 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F3u7ofUFavsTN89pOhTGii+IRWYSRJMlSw2cFcZ4dmqYAG1s1+QP1PijpFN2piX9jJjI6eEssNkWRCK85EzSTd8AYGYWOVCX8kYDzTZoLVfGG7p0yBeHwrl/uYQE3xaDakwJOfjkdxbcGLh2n0YmyxSj/8YNO8yREdjMIij0Wp8j6yu7d1u+Ec9LBEu70ia3bole+iCkE/urFfdQBs66cxNrLKRMuaIY8bWdLkNFZkpsvD1QfI4myqu21SLwIRO74d2jPf2rXwrvRPJuZW2aLuXimATVymqY5kAnwuFCgrL3CvowLulYle3OrWUfGfF7JXjcCAkDDDa7ETwigoWDvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+7y+VjK44+rM6dUFgDWSe/ObmVT20pmSugZ+z9PP6WQ=;
 b=gpQU4W6Ivt5ZkRBwixa0Spfg0e0ztFdp3e4PuxOo12STmd/1ry/Yp6e7GkZfvtD2+9VRHkcUeq+f20G40NrZZGHlE+/gBEe513u0/74bAkVMbZjynvC1PAj8YDa6cQA5ZrwGQ/rJQguxX8VAObmEiRbs8fqf0IU/WhydJg4ZJLEnhA4HfToKoD7M2s1zbopJXc7K614s8PEmlyuX9pnNtuhbgMdLi/liLpma+wwNl6welHxtswBj9LySgRJrdZSXF4gjWJuBujwmqZY+AYNowBmeT9Jw/nDBFJZiF7WU9tBE3XlFikqnRx0+arc6FAkN3yCPenn4s1ifTIb4/FAH5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CO1PR11MB5041.namprd11.prod.outlook.com (2603:10b6:303:90::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:22:26 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:22:26 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 0/4] Add helpers for VGPU profiles provisioning
Date: Tue,  1 Dec 2026 17:22:15 +0100
Message-Id: <20261201162219.22723-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA1PEPF00005B7E.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::606) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CO1PR11MB5041:EE_
X-MS-Office365-Filtering-Correlation-Id: 92663090-9e83-4b19-835b-08df4fc74987
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|10067099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: +Ss2jP9bLObVHx6mFNLl/vQy0wtNRJaxMfyy5P1OxSb8IX9FQR0rS94bFP0in4o25jnDPQ1b+6GCzbiz6IZzn6ZatGB2hEU1bw5KW3ebQNhESDU2YhaPa11cA74hM/80wy2kTVJXPqudjxUEfnqB1sye7WRL+P2885w/CRF6C13i0kuqW11eaJ7zb/8kBdfB0SV4nFap2RZpU9TYX2cZCYMQ5vGOCM79Z4dwVoVK5zl7LGSTYBwxYaqmxFU/HIMrz3ffByJM1vVc2QSfvZvpMgL8cxAisJLnFo7kEMSJ67GVHRafYKFeUeCA4fad9b6anEw+pJ6YLq9ecuz7yE9lRIcq3RvqrhYkmWspiZ33Bg07KbdQE7aBVIh22nK5gvWYODRGBhSrTBH0RS/O4zpcwSqcmHleh4FIMVg9hz3p2U0bkh6b7fvCESucXQ30edtzCq5KgZgff0B5I4gAjCK0lzYVFlDkYltwPX6E00X/iOLdrkyqlvKRFduNKBnxhVbQqNJZCywomFQTX/DTmyDKz7MRqfucwa8ki8kF6ZVsRrjx2nM8sR9wTY+ic1hHia1etiCb28aUpHNasB2FFDqjxMgQ8+m7B5pCJxdsHOrg3eZMOzyoPhxHtHERWshzUSCY6cZaqar1E/XH+aei8WSUr1Q63Z7g7mA7ELItBlPKzl4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UkhXemFHVFRuVlM3SXRMVU9TVG1tRkZlMXEwTkRRMUFXczVHa2N0UHh1aEl0?=
 =?utf-8?B?U3JEZkV6dU9kMlZZSHNRdzM1VWNubnlzblMzd25DNndOOFNxaUh1bm8yNXZC?=
 =?utf-8?B?RjNWYWtIM0IwMVpDQjl6VXNVNHNML2U3NE4zYjB4cVVEQ0xNU0ltb1MwVWo3?=
 =?utf-8?B?RjYybzJpa085a1BvcUZpVVJUM0V0bFNWS0RWZE40WDlFd0hSNlNlNTVya2dx?=
 =?utf-8?B?OHJ2ZjZ4NUx3Y0pDeXpCRkdhL0Z3M0VDVzMwOExpck1GdElEUm9tWVUvRnY3?=
 =?utf-8?B?bk9yaVg3OHQ0Qm9YMVpUOStFRFdjY2pvMFFZUzBjcjhiKytXWnY1Tk0vV3Vo?=
 =?utf-8?B?aXVJL2FyMjB0Y09IVW1KSmdpTVE2c3VKU1paSi9sZklxOW1EWWh3ejQ5NVdH?=
 =?utf-8?B?bUZkSkJTSGd5MlFtWUtRc1lodjMzbXAyd3psOXhnbGxmSEJXNXdpZGlPcVo4?=
 =?utf-8?B?aUxuMnFUVWpEOE4wVmJyZ0hoWWlXR0hiR3dsUk1mNlJ2b3lDcVMrMGhYaGcr?=
 =?utf-8?B?cEFQNVBNZEFsL3k4c0hWSkxwQW45c3JhbzFqaGJxSW90eGRmUXR1M0UyNyts?=
 =?utf-8?B?eHAyTEo0RnZqTk1wd05Cd3Iyd1Q2Rk56aUxacXlHOHliTWVmUmVnUjU0TERv?=
 =?utf-8?B?aS9POXlEUjVTSVpKeFQ5SlYvQ0JabE1QZElwWFB1SnpoeXhxRzFHR1EybDY3?=
 =?utf-8?B?MU1qV0drUlBjY0JLWU1CY241cG1RZ1p0SWVIaW5VK3N3R1RXS3c4TU9Odm1H?=
 =?utf-8?B?Q1MrOHBZcWZlTUZQcHFCYWcxTVFXMUJhenEzL01lUW5PQ050L0Vyd05jNU01?=
 =?utf-8?B?ek5FUmcvZ2lUL0FKczhCaDdkQU1YaFYyZ1M5VFJhL3ZyaGJpa0Eva2t3SHBH?=
 =?utf-8?B?WTNQNDhMR01BbExSVUt3am5sWjNNTVJBajhZT2MveHBHbzZZQSs0dGE3T1F2?=
 =?utf-8?B?WFhtVExGWDhldDQxVFlPQzg1aCtjbVcwOWFNSlpwM1NZaVVFVTJBcTlaUitV?=
 =?utf-8?B?MDc2Nng2WUMvSWJBelg1cmdFZXpCcEVobjlpajZGK25aU2g0NUdQR2I3Uzlm?=
 =?utf-8?B?bnNJcjlQT0Z1QVNKem9aS21zR0VQUDh3RGZNZDJCNldQZ2xKZGRJU240VVQv?=
 =?utf-8?B?TGxoajhweWZGVkdPTTZPcVVnSG8rR2xSQVU5bEYraU5kd3E5Y1NiaWxKZmtj?=
 =?utf-8?B?dndDUTJ6R1Z5azZsaWJZN0hpSUVkVy8wRitjNmhyeVFZTElidnRCakM2bHZk?=
 =?utf-8?B?YnN5c3BSbjQ1enBwSkxOK1R4bWNOWXlvYlcvTnZQYXNtTmNkSXJJY0ZzbU5R?=
 =?utf-8?B?RFpHVkdYdUUwVUh6ZzRBem1ZSEF0NEhXemxVN0VDSVlHaTRLRGtiK2RwNFFx?=
 =?utf-8?B?SXRuMGNnd3FLRzR0ZEIyVU80R2wzZGIrd0lMcU1BQU5lY0w3aVViWDcwLzYv?=
 =?utf-8?B?cStZS2RYZDdrbGxmQnppUEJjV3FyQ1lnakpNTVBsVDU4OFlEYzJ6YmNsVHpU?=
 =?utf-8?B?eHh5YmdVS2VRSkQzdWx4MG53SDkzN3BVcWxFQ2czdi8xR0xNaXhPMEZOUnAr?=
 =?utf-8?B?K2pvRERyeUcyYnRxcS9UK0VRL2FuRkk2K3ZJbzhQU2lGVUwrUFdzc0VXT3ds?=
 =?utf-8?B?RUdxbWcrclpiOE1BSzNRY2lrV0NYTmFSWEpFMUF0a002L0p5emFIWE1xV2FV?=
 =?utf-8?B?T1dNUkpYTFJ2OVhKcWhMRnI3ZWZ5eDg4RGVGSDJJM1NTUHVHQXJ0Z202V0pN?=
 =?utf-8?B?TU91TDkxRkVSeGI0Ui92eHNIcUJMQ0pobHFTYXJpOG5yeHVOVk43WTN4NnFE?=
 =?utf-8?B?L3JjOVU2ZVI2a045WkxNMk1NSWFzQzF5UlJwL1ZiaGMxeEV3VzFGbDVQRDRx?=
 =?utf-8?B?RnBEblJnQlRqL1AxTHFpcHdhUE1rNVFSWEFhNjN6ckNNM2V2enZ4djliNUtC?=
 =?utf-8?B?ZVF6R3Q2NnJRR2d1ZWtYVkRQc0d4aFBGSEFzSEgyTEg4UXZna0pmS1JGWmpR?=
 =?utf-8?B?a25oc05HNFYrNE8xVEptU0d1NW5HaHFGVjd5UmdlbnE0ZkxLNjk4YmNEcDFU?=
 =?utf-8?B?TmhpTjR5ci9MMlZlZE5hZFExdUY0cHQ3dE55WEdlcE9pSk0yQTN3YWRDUkRB?=
 =?utf-8?B?VXFjSHY4SDVRSm1rUHVtNkJtdXFvbzhCOWhnU1dZcjRnSkRFazE1MWtHTDRI?=
 =?utf-8?B?NVY5WVNuZ0pPRGROa28wc1lmUDcwbEJIY3ZMazVuMU45Sk54cURHTTZxc1d5?=
 =?utf-8?B?cjFaNmorN1JnS1B6YUwzaHFBa3RxRCtaTm5JRHZpNXdHMUZvdjlkR00rNFda?=
 =?utf-8?B?TlpRQ0p0eTJJMzJFeFh5KzhvYTJHZnc1Mk5iOEN0MG5IbnlseHN4a2EvTGU0?=
 =?utf-8?Q?Qpj78FybwudnOjzM=3D?=
X-Exchange-RoutingPolicyChecked: FakwCLscRhhB/ItJZLqNRpCBuEpXFaCY9E3bkUJS6naYOuqsYNW4WgyZamkFVRVxyy6/87PC8DSMtdLkxWQ9DzqDmd/mR+snVq327/6B8iz1MESt6jOpBClEOTZT3J0jaM8Ahwal6EAWz+Ub43LdMvY59BKgcePfaPV5Ke1+T3w0wnz5HUCyYzqGwfu76hUNxLdaB9UVpfWA4DOFuf/QKAB8rXUgvWoUB8UF9nROd5dvESkAqMhawbSAtMXQWMYsicKOgG6nusxQ9VZS+CGK5Sif0kaWD5+SUtWIdp0qS4eQHldN2sm/1QYZB2yLMAla113SWd4czrXiVZs474GLrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 92663090-9e83-4b19-835b-08df4fc74987
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:22:26.1716 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eNd4KaUrNsrEdcK7F+37Nilgg+H8qHj5rCdUR0qZqmwFJGart1z3iBBLd3no3RE0jMcluWVifkZPfjItoe26Qot6yThZAkJ4C1k30AFc0dM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5041
X-OriginatorOrg: intel.com
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

This series adds a few PF helpers needed by the upcoming VGPU profiles
support, which will allow to provision the PF and VFs using predefined
configurations, but which are also usable on their own.

It shares the helpers that print the units of the scheduling configs,
so they can be reused when printing the VGPU profiles, adds variants
of the execution quantum and preemption timeout bulk configuration
that only apply to the given range of VFs, and extracts the code that
resets the VFs provisioning and restores the PF defaults, done when
changing to the auto mode, into a separate helper.

Piotr Piórkowski (4):
  drm/xe/pf: Share SR-IOV config unit helpers
  drm/xe/pf: Allow to configure execution quantum for range of VFs
  drm/xe/pf: Allow to configure preemption timeout for range of VFs
  drm/xe/pf: Extract helper to reset VFs provisioning

 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 80 +++++++++++++++-------
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |  5 ++
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h   | 37 ++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 24 ++++---
 4 files changed, 111 insertions(+), 35 deletions(-)

-- 
2.34.1

