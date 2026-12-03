Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AEC2606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zx+Nf3ub
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57DD710E0CB;
	Thu,  3 Dec 2026 07:07:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8E4010E0CB
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796281632; x=1827817632;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HxIrKQZ3Ue0ZcfArIhjOwbMrgWdfQyeSF741gunUoPY=;
 b=Zx+Nf3ubJKsCCyTtnBg3xBTGruWUlw68VGxW94YPACIXn+wfUR3wxnQV
 uPeIhrEpECTybGsnxk2OgBgTQ5Tp7q/66slDO6LuriWUxWtFNEkeV1prY
 zt9qov6lzI/Vx2roI45zpOj8wwx8+SGl0Mb+7Kj9wYM4tax2/GKWxn1Mq
 VVaPw2KHRgr8n8hfzGFeb62RNjDmA8gc2RaF9vSsWEgMybjXm8kAh3ANV
 7fdrvC/WafWwr+2L49l18boRz08ITdTd/2vZnc5mwAAiqR3X8p8Lmd5H6
 bNhVeDHouyXGHIcVKtBmByFJ8yyCl9KCxoivTj1JJpMXZfemqG37tG/RA g==;
X-CSE-ConnectionGUID: ASfikg95RwOgOThMjhmPZA==
X-CSE-MsgGUID: 4ZCPFGmSTE6+HI4s++m6/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5242199"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5242199"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:07:12 -0800
X-CSE-ConnectionGUID: dk2tcfmcQzacRTYhZUNnsQ==
X-CSE-MsgGUID: uLwjVyNqQFSEJolvTqAFkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13603684"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:07:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:07:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:07:11 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.45) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:07:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y8qVxminGNTvePh4Zi9z3dFIkyswwDytY0pWI3VyXWXpdgVEpcf6Ik1oMCsKPtLS/oMpcmo9gTRChBw/wmNzq7NvWJukFQFeUakJsIxre+xTH1kgshqlGW1ZRLAfcGR1BB/owhndCmpkQ80LSlHMSJsUENQp9x3W5rrikDfwwnGfOG2smAg5nDNwM/CQnugStxX39HjTkNxqBnn9pEVTcIDZ0BK/ACPtPWnZnwufvv4XY9kjueRC+RlUdLRz5+A5RQqmtgw8b/jOmf3okdZJlAU4LP5C9XmzZIs2yOtRG1oByVXhyPpM8v+XMXCun7iSkf67yK0cE3pI1MjPundspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HxIrKQZ3Ue0ZcfArIhjOwbMrgWdfQyeSF741gunUoPY=;
 b=rwnAsW0MpsNqY8bOesESvG0hR66YC+IU6G6DRZRqnOFNbVFUxqvN5JEpAP+ujwVnD2axTPjoBt+muUVC2CCUZnQk6cZkESYRJ8sjAES2rQ3Uh3eRv34KxRHUwB6x29Zgtf+vZEDt5Qac7sACYvWbuUjTEDMPMG4mCJwflxm+SfuK2t24X3TP86Xe4/3baGB4XujM1dVNvFadrC4j1GIkkSV8sPMCzzzICDBkLXgRjiIsz7U4Pqhvt+dz8O6t4naCDQX6e6YB2t/9AbQdp/s3bA6IHva9FqC9duMiuJ7DbKuEqiuShMcet/du0sUmjiXOxT8HVh6AgiYvF+nY45//8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SA2PR11MB4795.namprd11.prod.outlook.com (2603:10b6:806:118::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 07:07:08 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:07:08 +0000
Message-ID: <7194924e-5dc1-4a04-aac3-1d36998b0b8d@intel.com>
Date: Thu, 3 Dec 2026 12:36:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 4/4] drm/xe/ras: Avoid duplicate logging for recurrent
 DB-ECC errors
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-10-mallesh.koujalagi@intel.com>
 <323ecd49-d53e-49ac-b127-c66fcbd8c12f@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <323ecd49-d53e-49ac-b127-c66fcbd8c12f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0235.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::17) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SA2PR11MB4795:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fba9138-b60d-4125-2706-08df510c0b48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: tDp3KU0frdCHi+ZVgQDsrusBL8uCKbyB5cpKW5SsI+gB+NZg3tdOlSZsUh4Xw8r1cYomUPCx9yaZrY38g8X45nfENUlk27PcU/k1Eug89DDls2KuDocHuFFXeVgG1Vbdkrr77dnlTgoVXoRy7ZGYPTJrMhSq9LwCbomscppL/8oReVQOC/B1xBpn8yOUxqAOX8GjQN+MGGK/Um/utafYmkUnz83CM+x7CztkwLXiXrdyN5ZR/gDODLeR5CHxK59Eu0XgWRL2C2A4z61AyRfSeTfU+klZbFLB28/kcVbgObwGPUrxNqW5KtnHIUGP6uwVAdMRWvxF47a9+UNErQ1D8Fefl5qHLqFxefxdnEkKjqvzqqOkH4Cc0cqrXeX57kAGHNC/q/khZ527HJm7JrfsKvv9xrTyfNPB+b2hbG5XeDuRG18W2fSHYPQUSqjLEhZUgrwhYDx+gHt3LI24n5TYADxzBnh6A+fIl1lNgLkwcngr3Y19BepPHqgyXbaMaJnJdF0M40v+zugc7dz2a4s7ZKHqM9SvzXutDSxRUVZ6tv9S2xnCAluRxC2prF/npwLggULp9DPVFRBybfC/rXuekRZyzPUgM9TEHzmA/h4Ht3N6UDZKpuwWHrdChqRdQf+yWZL42vqdmxz1FT80Q3o1gCWHZIgEO6ra5ahMGLeKnl0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWl2MmxyUEhlQzBXQlFhOWY0aGJycHVGU0NlWEp6TDhJN1F1dTNReTIrME5a?=
 =?utf-8?B?eENXMzg4WlB4RkJTbjE3bkVMUCs4OFNHY1RrcG1ra0lYNWNwYXI3OVZheUdC?=
 =?utf-8?B?ZmFKd1NYcWgzWjJQS3cxd3JadjJ2a09HcTl4ejVLRjBETUprK0ZCRGwzOW5j?=
 =?utf-8?B?VnVVaERFS0lmWTVXU2gvbUREVHlSSFU0SDFHYm9Ydyt6WkdpVlhHZ0RhSmtU?=
 =?utf-8?B?cXJnbjRDNnc1OFZ0YzJ3U05KVE5Tb1RPRUdjN3RyMDAxTmxoWlBUUmE5RlZr?=
 =?utf-8?B?S3RlcVlaKzluK25rNVJkS0lVbExQMnJ2QlFOUTlXT2IwaG45U2dwYXYrc09s?=
 =?utf-8?B?emg5Y0s2eGtGTTRjcEJTb2tDV1p2SW5CMW5ncXNHNUI2eUswcE8xaWtTRUcz?=
 =?utf-8?B?UzV1WlRkYnNlNnNOcXNvZ2hwYWh1cEtOQkw1cG8zV3JJQ3ZtKzJ2VW8zY1Jw?=
 =?utf-8?B?L2JnU1pzRVFYRXVLMnpDVGN3VU9pem9ncGhtVml4bWZMTE9QMTBBQ2FSTUJB?=
 =?utf-8?B?T1BnZ3FNOGM5aWwreHZvL0lORlJLK0swVXJvb29hZVVPK3J0WU1Sd3NqSCtp?=
 =?utf-8?B?NHBCVFZxSnNtQkNZQ0VsWTBrWE5rOStWNC8xTkpKVmJiZGtBcEVWeHJra0Rx?=
 =?utf-8?B?SllBMWIySG5MZkI5WkMwZUhPbzJBSVgrdDdTNS9ZaFFpeDFPV1pZNkxBTjlt?=
 =?utf-8?B?SjJOanlHS082eW5jK2FSa3dYVzA5MXVaa3NOTXBQUTBleTV5OUF0bDNLcyt4?=
 =?utf-8?B?VEtSVGhvNnUyVUk1RUtiOEh4OFlLQkFyTC9Lc3hibHI5bWlhN3c4OVNGZmkr?=
 =?utf-8?B?MFFHN1NvY3luK0ZQVWN1NXE3RjNRVVZPQ1JaZk84bS8zMW5YU0MvR25QVE5a?=
 =?utf-8?B?SGh4S2hnSVI3SEdPc1Z0SWVSNDJtTkExMU03WjlkVS9HNCtGZFFWR05iaGRv?=
 =?utf-8?B?UWJ0Q1o5Y1ZnUXlNZGZLeUM0Y1lDbURVTmZ2cTBJaWdhSXg3bXBicHZqUFNS?=
 =?utf-8?B?ZzRPeCsyZFJ0UmQ2akVKMTU0L0hFdWRTZjJpK2ROMENsZFd1MVl4TllKWnls?=
 =?utf-8?B?R01tRk9FL1Z0SXFtQUpnRXBxS3F5QXB6UExqRE84OHpHVlpMWThOUElVTDJj?=
 =?utf-8?B?clNsOHFvWXhReGJsbG5nRU5wQ3ZEY1pudkFFaUR2T2FCemNQMSthZDFzaVFQ?=
 =?utf-8?B?dnMreENaMUdvRXpMa3QzZWI3dENLN3dlLzF0Q3VRaWhJNStaWXNLK0hwb0Rm?=
 =?utf-8?B?cVhtWitzbE9DYTZjbkt1NzJtVGxCSDczMVR5bTkrbng1ZURQcnNhaUNLUXNL?=
 =?utf-8?B?T2YyTnA3OE1jeDlxbi9Gc2E0Rk9zVkZUMGdoL3QvVFllY1hlTUFJRlRrait3?=
 =?utf-8?B?aGJLSTEzQm1sSkNLMFJXeXFiZGU5a1BMOGNUWnBJYWhSak52N0N2RTBEajBn?=
 =?utf-8?B?WVNmaG04d09INjYycjhTWUJmbmF6bmF4UDFwTEhhclNZbWg4R2NObTZieEdX?=
 =?utf-8?B?R1ZnR2pvQWpVTUhXOTB6ZG0vMXdJL3poZTUwSmlYbVdncWNoZ2RDOUo0T2Zv?=
 =?utf-8?B?SGZNd0ZqQlRScFFjcW1KVUxUYmhBOWdzaXMvVnh3TGZuM2d5cjl4SDhjRU05?=
 =?utf-8?B?bUYybDJMOHZnTnIvZGdXWTgzRVZoWXRtME96ZGkwemxQY1M5VGpiem40RXdp?=
 =?utf-8?B?ZUxEdlMyZ0UwTEZMbTB2QzM0eVU4WXd4MnJtR1c4eEg1cUNudFM5UjY5cnht?=
 =?utf-8?B?OXA3aTZGUTBac2g1cXZtUllXc2NadkJZd3Z6L2xlQ1JUS3RpdW5XM01USEtn?=
 =?utf-8?B?cEdibVZ2a0pNV0JsR0dvOVkrekxZTXpJc1N1TThnem5na3pZd0piRE82R2U4?=
 =?utf-8?B?VzJEc0Zpcy9tQUxmdGhFaERMRFBxSGxuUTNJc29mNHRGYkwyNlJCZHArOTRh?=
 =?utf-8?B?OS9BSlVEalF3YWF3b2lGRGZ2V2M4SEE1RE5UaEI2RzlDSEdmMnB2b3pRdDlR?=
 =?utf-8?B?bXBOTXRETG85em5UR0tsT0JuQUFVNmlxcnFHZ0dseWNMWExmK01MVTM3Tm9F?=
 =?utf-8?B?QURZTzNrMU14TEJ6ZXpHU05GMnVLajJaWmMyL1YwdkpybTNYOWZDQUJXTDRm?=
 =?utf-8?B?U3c5QzNrd1B5bFBjd1FPZW40YjQ5a0dwTDRCNUJBeHJtLzBEWlRuRmVwbmg2?=
 =?utf-8?B?VkZEd0xSUVYwT3JMZmdKWG9DUUxVeG9lV214blhiMjY5SUlzNzY2cEFMVENx?=
 =?utf-8?B?cDU4UlQwcnRSSWNoTlMrMWxSUzhPOGx0THBFZ0hJTG5TMnVSTWdqampRUCsv?=
 =?utf-8?B?VXIyVnBhVW1YRTU4TmFzdUlFYlN5NVVDMHUwMXQrb0N2VXJ2S2J2dkFWbWk3?=
 =?utf-8?Q?FLkv5/h1smU/PoVo=3D?=
X-Exchange-RoutingPolicyChecked: DdZ383ef9viKVodlOvtwS+M5LSZOAP9YFMw0iV40ZfHpRL7iplmepAsNCNiE6hvOK/gnrBLrc4YlxrJFgR22bF7QixxQIv1bPmO69WZ59Gn6/H1VYw8s8UYzGAwgYC2e6C1WXCGhoyNBkv2EV5eVrdr7b7wSa12AHCMftw6Cv4WrTJlmYMFrcSQw2SDxbMjdP7/Q8t/9+ERplMpMnHkuubnwFvYXhrBsOb40/AbNKbR9hfm5HkhUIhUnisWh4zlX9kmd48WUXtN4C51geX3R9ErpmRR4lQ5BCH8NFCRdQIkdT7rtGoElwyfcTtVLX1VyI7Nk5J89CbonEBku7Wk/Kg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fba9138-b60d-4125-2706-08df510c0b48
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:07:08.2991 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5/MS73yqFe68OM40PbLXSyTcSlKMo2T9UrJ9QV0y2nymzqGUJ9+PY8FswjCFkZhrOrURZd9GfT7VCCfmaJK9K9WVict3aYa5TMXF44dGLf8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4795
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03-12-2026 11:03 am, Tauro, Riana wrote:
>
> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>> Repeated DB-ECC errors on already hard-offlined pages can generate the
>> same log message and CPER record multiple times even though no new
>> action is required.
>>
>> Suppress log and CPER emission when the repeated error is handled
>> successfully. Continue to report failures as before.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 11 +++++++----
>>   1 file changed, 7 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index b92295539499..a36d3ca95fbd 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -655,6 +655,7 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>   {
>>       struct xe_ras_memory_error *info = (void *)arr->details;
>>       u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
>> +    bool recurrent;
>>       int ret;
>>         /*
>> @@ -691,11 +692,13 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>               break;
>>           }
>>   +        recurrent = is_recurrent_db_ecc(xe, arr);
>>           ret = handle_page_offline(xe, info->sw_address, true);
>> -        xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> -                DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> -                "Double-bit ECC error detected at sw address 0x%llx\n",
>> -                info->sw_address);
>> +        if (ret || !recurrent)
>> +            xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> +                    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> +                    "Double-bit ECC error detected at sw address 
>> 0x%llx\n",
>> +                    info->sw_address);
>
> Move this to switch case.
>
> is_recurrent_db_ecc will not be needed
>
> You can squash patches.
>
Sure!, I'll do it in next revision.

Thanks

-/Mallesh

> Thanks
> Riana
>
>>           /*
>>            * Wedge the device with a bus reset for errors that 
>> require SBR to recover.
>>            * TODO: Trigger SBR using pci_reset_bus
