Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323EE606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BzaE/fqK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EAA0410E716;
	Tue,  8 Dec 2026 13:07:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3CDA10E716
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 13:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735255; x=1828271255;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=PlkPI1dCXJ+a8Co5x8/55E3tl7/ap4+rL75jURkK/pw=;
 b=BzaE/fqKugUqCtdI8VKAawiKqXy64xxiIXAuLic8Qzb4zO9RmChuMvYD
 OX7y7zBVeuQvtcPXla2+oscxGhLHjRHnnUtud5d54Ef76A9QzRakbGLbd
 SIH785vDkCgTvuY4mU0gDGGnc3I8TMAIaafarddtqEcbkjzvLe3EMquQA
 4WzsIDRE1u9CtdThIbX8IXQeXKe57f0wkNs0wTgBdbmcINGWHe3J5xv12
 Hg8bm9tQhzjFTwb0WXwoGzC+DHnu9izc0la2Q2yOaQEAMgBV7jPfG1UeG
 vMLEpvxa+esAbBzy5FrFaJHU0s1lJHUErGqUbo17PHVG35/9zP2GEKtgP A==;
X-CSE-ConnectionGUID: ZRtHLT7lSimeqvdU+6WK6A==
X-CSE-MsgGUID: h+QSnK0PTiqJofHPz3UYFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5679060"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5679060"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:07:34 -0800
X-CSE-ConnectionGUID: jyAaVReZSTmkR9CzyCEnsw==
X-CSE-MsgGUID: 8eeTBNTcSXO5Yk+qW2z1cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15454463"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:07:35 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:07:34 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:07:34 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.48)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:07:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CU5U734+peiGItPEydgbytPiF0BTOMNLMB4WTrz/wmh5Yeb3KbFD9ro37FRW3hd5POt1dd1RPqe1qqE7/85uSBFNGrBVAZr7KC+FlL39/5Cf+JspA7gJmbgpEG28F9vL9ipMCjECRyR5JQNidNaUmk/8CvIVNyFWTouZ9b/OlEIaXcQYR0AJNvLPHfS2mUvCRN9u+13tIeLTNq/JEMon0o3Bg8il4kGzef9znzb98zj5BmWnpesWUd096OGyslbiG77867cFwet15VE/e2Y3qJ8jEcAqMPYiHwOoMlzAQK8bXfXDxYPTTnTzdZ+SQHczihMbvyCTYgYNd21k0m53FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PlkPI1dCXJ+a8Co5x8/55E3tl7/ap4+rL75jURkK/pw=;
 b=k3hnkDTmUh1z4pkfTUBt3zz1c8Yyz+ecXjVFHvPhANGcNJqi6Np9n055bE/Nd3onqdGt49UDINMaYW4lT/hOLqvWn4Dhw2V1P2O6boBJbCbFhjgiMVcbOHIXXt62u0cL4tFERSlwEZVAqaA5nmiL5CgPkZIkYVm1UASRQre480l0J5U18hIxgXhdsGiwkwX4u81pQZLfM1QOkmUTOD7OOE/SgCiyYPq8CTDrqpL8kDqfhcQfH88MV22kGxpIoKDa8V/ooub7oKz0vUczscWUTRyGwZTLYfwQK7Hc1HF0t8JXD2Guoa58kLWq+eFIDkPfouy6O+ktmaQRdbf2Q47aaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SA3PR11MB9488.namprd11.prod.outlook.com
 (2603:10b6:806:465::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:07:31 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:07:31 +0000
Message-ID: <a902cc53-4104-40f1-9154-76c0192e3320@intel.com>
Date: Tue, 8 Dec 2026 18:37:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/15] drm/xe/debugfs: Use xe_pmt_read() for the
 residencies
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-22-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-22-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0278.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::9) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SA3PR11MB9488:EE_
X-MS-Office365-Filtering-Correlation-Id: 986a0e2e-22ed-46b9-bcd4-08df552c37bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261009223027099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: hRNgafAseYaw8cacUILr2+DGRgQoB7YyWoBk0XppHSjj9oNlL3i8WMZY2LZsyCFcHhDWRgvFqYXpRS7mZhpLJyXG2J4lfRu9fTFiZyICToUR3yax6D/wMW8ru/sTaYCT5PQo/jzjvUu9Rzlpys1FoXsEwDtOTwZXCPFkVwYvyUR5/SxWO9o9yhpK/x37pgsIYF0xL4RLWV8lXeoU/BGAwELP/KEIOq8gNORAo1xzoEr4Nr16f4zufe/YqNPHu3FYTxqQ/Guov2alcXsL9cE4AgVL2t5h70eOc63SkvG/Ehz+1MKb0/AVy9jgB2cSv1yU4ixjoIqTNzz1NrdG1KAWFFYJpVs3X50pfEl/fjuW7E1fofq8fMaPxxpyZqds0T0s7c7+okKKrQ2+F8tYFgMebkSeW+jZFj32HKS0uriTAEDWDjz6ydazRxE4kEM6KOKzdU9f+NrDEjOVHT/ofz867W6EqT2/4VNLd6I1UIuvPPmGHJd3p51fddGniVL473xABblcURpHkg6tFf3WfXU1qCfNGeZAqYXl0LGLq/jwWL7XJnVdo/fmfioeVH1ERZcO/hau1jp0XJcmo9a0PGSqCVlnYf36vAZzD61ll0EtTjoYPx9tnr2GNBj2LX81vzmW9lvFbUXQ7mO5ikm4sulILEXbmZ9ameQQiKxP5dMfoS4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDV4UXVKQVpUZjNKdHN2a0doSjZ2Rks4Y2lIL1QyZ3BuekFhOXVOSkJUS2Nj?=
 =?utf-8?B?MDltNWQxeExqbnIxL3NOOXF3a1ZpK0tXMDhjbWdCTVVqZUlFWlNZa1l5bnNy?=
 =?utf-8?B?b2FJWHQ1NEZKY1ZBanltTjhSVzl5NmxBYXVzNVdoYncrY1hZUEx0cXptcUxD?=
 =?utf-8?B?bnZ3SVhVcFBWQmhrNmlMRGwzcFhaalhLOU45UFFpOXlJVjYrR3hWQURnTVZR?=
 =?utf-8?B?SHliUGtTSHI2L2VZZEtPRTJkd1F5eDhZSXJQQjVwWEhWV0xiWk8yU2s2Mkx5?=
 =?utf-8?B?cWI1N2Uzb09lU3crUXk0Y0IvR2o0bUVoaTkrYnJtRUZ2cWRDVW5HaVVya3d0?=
 =?utf-8?B?eFcxeUl2cGRleFhJQWV5c2d6ejY1bkh6bEYwMkRzNGFMcmVxelFRT1cvemFs?=
 =?utf-8?B?R28zY1JrQytwZXoyQnJTd1lQR0xoc3RDa0hJYndnQTczWkQ0NzArYnU4czB0?=
 =?utf-8?B?dmFyeUY3SGN1bkptNnNWeWluSE5IYWpMUWdYYjdYU0QwU256aXl2YkNQTDYv?=
 =?utf-8?B?VmFKMU45ZkpsT1B1YTNFLzQ2VVJSM3ljSlRXZm5kMkJiRktyaXJzNFY5cndx?=
 =?utf-8?B?ZTZaNC9IQlBFVm5UYWFXSmhxQStxM0ZnR3Z2eTJXd21mSnNXSEZkaTNLbmtY?=
 =?utf-8?B?Y0FYaS9ncEkrT0NCd3dybENtNEpDQW9MRzR6Tmc1MlhpUmQ1SnpvN3A4d0VC?=
 =?utf-8?B?UnJrUUxNZzM0UG4vaUVSVEc3RXBQcWVxNnVDcW1ORjhrT056bURNV01uZGlo?=
 =?utf-8?B?UzB2ZWFVVE4zM2s3Q3JaVFEraE1pYTlzMnFxVm9sZmVpd3I2ZkR1Z3ZBRFRI?=
 =?utf-8?B?SEFQVVhnSHd3NVdydEZ2VDlKM1NPaXNGMDdCVk8yQW9aY2pBZ05ZWXdrZEdF?=
 =?utf-8?B?amFvU3QrMm5MUndaUlpOQWtvK2VUdzBQSWNhdTRwT1Jvak81aFpHNG9tRStP?=
 =?utf-8?B?QmljL2dzZnR4VkdyaDFzaEJZWWpHUzkyTExQMzYwWWtsdXdMN3J3ZWtiQ3Ba?=
 =?utf-8?B?MWlrci9UaE80a3NMWmNILzJDeTZqL3plYTB2Zi9mQWFUV2ZidEQvZUNWRU5x?=
 =?utf-8?B?V3VFaE5aNkxnMis3RFZtMXJYWVJEUG13RU1IWlVRNi9QQ282U0NPVzJnaXNO?=
 =?utf-8?B?anlaZXdadXNzSVBpQTIvN0hnNG42cTdsZGRnRTJqeE1JNjRpWXJMZlJwaHJu?=
 =?utf-8?B?Y0FML0tYdVNZbmFOODNQZUVBRGQ3blFCdFRoMVVkZVBvbGVHMWtxRGkyb0xH?=
 =?utf-8?B?OHlPS1RqUXQ4bXZPRmIwQmlFajhtcXVvby8rR0hvZjV1dHB5RTJMUUhKeDNE?=
 =?utf-8?B?M2VDVGRlVlBScjJBOTMrTHJUdzFhUDNicGI0eURXUGJXbVI0RzZoK0Jjc1BW?=
 =?utf-8?B?cTdEbW1BcjJOU0VLLzNLRWlRNnhwWHE5aW9ubGxVTXhDaXFaYW9GMzhjRkxW?=
 =?utf-8?B?dlNtU1lCZVVlanpIVWFXT0VXQ2pNNytQZ252MnhlRHhsNXYwMGduUmxpY2F5?=
 =?utf-8?B?b3NkZXljaDBUZkxIQnMwd3lHMm5ZSzRocnNMMVEwd1dVUm9mR011LzBpeUhN?=
 =?utf-8?B?R0Foa2RlbElhWGpSdkdHNnpESXlYL2U3WkdmY0FXVVQzZnJvVWU2S2R3YmxP?=
 =?utf-8?B?Y2QwYU9pYnhMTUpzdElUNVptZ2E3V0pZeFMzZENGa1A1TFZNVWt5N2o4Z1lX?=
 =?utf-8?B?TmFvdG5TMGhsczdyWXBWQkNFNmdTbStSbXNnL1VtbDEzcTNHaXZHNy9qMmd5?=
 =?utf-8?B?NU1vcjYwN1Q5SjF2ODdhY1U1K0tYemZZWTh2azQ1d0JoazdVTDZaaTVPUXI0?=
 =?utf-8?B?dlVqaEdaQUg5ZHptQm1qaTQ5VkFGdGpITmxheE1WY3JxZUtGZmVxUXRTck5M?=
 =?utf-8?B?eks4QWMrWGt0QnB4T09pZ0RkemFUL3hIbUJSa2svZkI2cFd6TlRUdnFjVlhs?=
 =?utf-8?B?YXg4VzIvcTZGVmxTZ2d5WnQweXErNDk0T05SZHc2bkRWbmc4cGlvOExNc3h3?=
 =?utf-8?B?dlZlK1o4RVRvemJxb0Q5VUFoaERtcmZJamJsdzhZK0RVZkpnWFFVd1pSWjBs?=
 =?utf-8?B?dnBBTlZXSDRLRVdZbjBJS0lUTTZpa0hVS1Z3RElleGxFeis2Wit6WWQvcENW?=
 =?utf-8?B?K0NCdG14cURLTEhBMlZyRDIxckNoZUV4ZmxmM3YvWnNERm50LzNlSjNYR2d2?=
 =?utf-8?B?Sm9qWi9CWklHN28yODJ2Wml5Vy85ZW1HQzB1VkxJVjVUOWhzTWM4cC9LQmcy?=
 =?utf-8?B?b0lCRmkzc0FmTHRqSExuN2htQXI5Q3ZqRXcxM1JqOEF5NVcrVHNiR1BRRHlC?=
 =?utf-8?B?VDRBWlBsRXIyNlhabERpZncvOXhqKzE0d3pHcXN0clBmSVNQZFY1UT09?=
X-Exchange-RoutingPolicyChecked: ZC4DnNiR4fLTh7fk1wMm9oK3+xCrxvwCHXN4GYbWfX6WKKGDwIdvpybIDErrkgIsWE+Npw85gEXokE2CywVFnIp7+SBNefF2Ts8IiS0vDJjRdrs1Fb/KiUYm2bZw06UI88k945A8TjQukGBNhqTX/Nl2IBrRafRh6dc0yOMsHshk32okfAOzUNyORfFcCyENsmxcSn/j4OLS2P5RV9bP0hEAGcC+0Gn0RM36fnvrgDd/NofxxbMRb7TiD3rNfFKGy2qwrEWfuFfIqfG9Pvmn33UPK+NZt16ZdyOJLTQN/OFemL1Dxh8Tq/ZZhfSTE7BweosXPlF1XmwDniuZU7RsjA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 986a0e2e-22ed-46b9-bcd4-08df552c37bb
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:07:31.4888 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M/AWnmwcC3q+OTebK4yQPR2m7su7rZEwKxreXvtQQPAFm4XlItq7TTr1HwDpU/n3AN+n2D4rrj4Je2uHhbQHsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB9488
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04-12-2026 01:40, Rodrigo Vivi wrote:
> Read the package and PCIe link residencies from the PUNIT telemetry with
> xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
> and then calling xe_pmt_telem_read().
>
> No functional change.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_debugfs.c | 9 +--------
>   1 file changed, 1 insertion(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index 52c50496fa35..8b7f6d3d7cd0 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -153,16 +153,9 @@ static void read_residency_counter(struct xe_device *xe, u32 offset, const char
>   				   struct drm_printer *p)
>   {
>   	u64 residency = 0;
> -	u32 guid;
>   	int ret;
>   
> -	ret = xe_vsec_get_guid(xe, &guid);
> -	if (ret) {
> -		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
> -		return;
> -	}
> -
> -	ret = xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset, sizeof(residency));
> +	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, offset, &residency, sizeof(residency));
>   	if (ret != sizeof(residency)) {
>   		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
>   		return;
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
