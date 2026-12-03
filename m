Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A65B606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 08:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dGdu6pXG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44D3D10F841;
	Thu,  3 Dec 2026 08:07:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B22E10EA59;
 Thu,  3 Dec 2026 08:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796285257; x=1827821257;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=KGy9aYsuSogTcdGywT8csaS0F4yokmJifyXpMALUKQk=;
 b=dGdu6pXGJwpSyi4NdWUyNj9iZpa2++ymJzabPtqYfRy3CCdzXZtdNGth
 nHn+KTDV9OAhoJSlaV2IvAOV+ZZfi/EAxQ8FieVz6WuczV3UI4N3PfDi9
 dlLVRbpgubyyAIBIh04W1GjBOmSSlS9IPAFkQS/7cSmYtpOORTSDMkWk5
 gm0Z5osgTsV9kCUJma6fUC/j90SrAdbQ+3+4gilDiGXhDz0G02QOHiZhG
 UJAIprtxeiQzVr1mhQ2cfXIwkJcaSzM9VeF4IrnnQZnStclHL0Z/5Oxcr
 pdhorHfBcVDeM89H/VT0LCj9Tze7JIi1Xrz2Mim/bNaoToWcrXOqsoIxG Q==;
X-CSE-ConnectionGUID: 7/dUWqEARsePhnWg6kupQA==
X-CSE-MsgGUID: Zo+GD2JAQYSH7INX//gFQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5141882"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5141882"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 00:07:36 -0800
X-CSE-ConnectionGUID: 2kKtMEEGRBOrgCWWX2gDiw==
X-CSE-MsgGUID: K/196alDQDKjDt+da4+auA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5220915"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 00:07:35 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:07:34 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:07:34 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.22) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:07:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eTU+nDLu06qCfV4ihyIFKDS8UfLnovcdDTVgQwj2x56olVyc+2bnCxI2P4lgjanD1y1vblP5J9WUvWw3ZiT2vxUuGwMnWyTLMHK3Bl1cKaUEw7TABV2j2t8p9MFyt8OVMaNX3MuzCq0eGWJ1s9ozIcFc8jNpfDTHbmQL5cnw6pnw1JScVCZmqvAF3mUtsGpRMxsn/OIz1tyVUsQs5kHdn8u4Ru20Qg4sRU0LzQ0cCNcIK0Sb6usrNjHBMI3705EId8uitLA9l4Nr55HOKbecBxg0pHHf3Z97cDPtFbObFKK1FAh4Vwo/3QjYcAMttN72Sa4F8fVxo2M/FGPFglfsZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KGy9aYsuSogTcdGywT8csaS0F4yokmJifyXpMALUKQk=;
 b=WQxMHoQbfp8Zj2xPJmxYP/JGQd9kqjDpYZYRP1CEGwrHefaQjOgmb8UlSNZ7UFRs9QtECR8GWvciLRGH/Q2KZu495SPzsr/rnfC4F2aFBt6+1NmtiI/8zxP8rtXcw8OB1AfbKFto0g++Y3CJi0LYlxyhV0WD9M53YoHbiaImVnDPzJ2tAPr54GlPWhgTuUPdrPGvkYxqV+/B0dIW3eCtJZMrAKkVMmF6NAP8WtdUm8PL/tsUHy8XguTobh5yAR4nabFAkL/WNGKDBA6K4yhvU2tHcIc4612AcrVPjgZHWFDxxX96J2zKyT1bxvUknG3/NX4mL/jpz98AYAeqCHzhDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by LV2PR11MB9600.namprd11.prod.outlook.com
 (2603:10b6:408:379::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:07:32 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 08:07:32 +0000
Message-ID: <01065ca3-0aff-4635-aeeb-94136452a84e@intel.com>
Date: Thu, 3 Dec 2026 13:37:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Lee,
 Shawn C" <shawn.c.lee@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
 <20261203041208.583013-1-shawn.c.lee@intel.com>
 <081499f6cd9d2c0281f82d286426adae9e11ca46.camel@intel.com>
 <CH0PR11MB5378532E39FD870AF51988EDA34B2@CH0PR11MB5378.namprd11.prod.outlook.com>
 <4164b57d4669c0ed905b97ea9c36d66eacdd2de7.camel@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <4164b57d4669c0ed905b97ea9c36d66eacdd2de7.camel@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0156.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::6) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|LV2PR11MB9600:EE_
X-MS-Office365-Filtering-Correlation-Id: 009e51fa-3740-4f38-bd8f-08df51147b63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: bKgozY95Tm+Ro33oCG9WeIPiQoezWYsu/1tQbmaUOdF8mEwYIe2E9CzaC8be3ciga4bpy4b9tr4dxwG8EWkaMFJ5NZ+X7HgI6GCOPwhNcrz0ABLlNzOE1aZSDy8/wrPmoudW7XioFB/T0k9mTaIZOWivKBX3nF0Mg332CYSDIrkTUkBfgkuRZ3Otp5oaOCpSYvj/YTxMuLRnT1TXCk0A4IO/cfNizPQsbSG07d8aQCrK9NRIvCO0Na0eLqGsDOTNFgdEmQb14sSIeMv0Qpc6AG2mMZFSLv/rCqvs3l8Th7kpenzw9PlQp0lVUOv4sfyC51QdksGKTxj1lzBnkkhQw+PoOCAAsEmljhO/ahw/OjsUXezCv5SdXipE4YllA0Otww/aCn7WHoqqcs2KJuMAgf48/jvo0RudN7+ms9CMDelSzUgLlv7qMR0lDTx/FCao9lgGPsUwMR3YBktI76Pjb/MXagmTb5K3JDw2l9O9lZmb2/cAqBNyxg47k6GmYzj3PXlcSykNP+DsnaIGfASXrEZuYEUY4dRHupIW3+TFRjK7RqEkhVWS8hNOaPLiJEn3Z6DMKeYF11fuibU0AAH//lZLVjsJzRo3BRwO8N8cIu3vtG4jjoo84lMQ0qqdaUJaOf+veKK2CbJ+7vQb1dbZ+xFgvulUt304LJ5MQbRUsg8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWhMWmVaWlgwQVJMNEl1bGp5Q2pOSDZPdmUrT3UyeEUxTG91b21YZFJTLzFE?=
 =?utf-8?B?L0RQYVZzTmRuQjZuSGJzUVB4MWpzTDUwV05JdjhaQlFlVmM3TVVHYUFDaitk?=
 =?utf-8?B?bWgydXJNcGRCbjNoSm9rZnZ5cS9yMGU3MGVXczRjY1hYUkVRL1B0YnYyd1N0?=
 =?utf-8?B?OVkrcFplME8xaDJxalVOYWVkRTl3QnZxa0J3SjNJdmU2ZVhGa1hJc1l6ZHFu?=
 =?utf-8?B?c2VoNUJOZGtEM1JVdXNpMmV6SUtvdFBJd0JpOC90QkdPam9PUFJ4L1RpalJR?=
 =?utf-8?B?b3BFWFhNUVU1SXExRjd6WjRMODdaQjdYcmNwdkZBdm1JQUJBNGR0aTRlLzI5?=
 =?utf-8?B?YzVMV1RvTjNDQXRsVTZPS1BlMHNza0FxVGY4N1J6TEw3eSsyR2xTZFdtb0VU?=
 =?utf-8?B?T0xDZFR6SGJpUi9PTm1HTVJxSExNblV6K3EvT3c3WWFuazQzS2U2ZERoWmkv?=
 =?utf-8?B?Yjk5WWVCZ3Y4RHgvais2cEFrOW42RVZHT0ljUVNPMGFxVVhlOVpwUmxlQk9i?=
 =?utf-8?B?dDdtTDMyWTIxOTZRYUJKc2U5UDUzRTZ5Nm1kQ0J6Z1lQZ2NKQzRwY2pyVGhl?=
 =?utf-8?B?RHlNOGlYemlpMzRQTmRqUHhZL1ZHczErT29lTVlDbDRiTXVUQk5YQ29sZm8y?=
 =?utf-8?B?elF1U0tVb0lnei9mWmpGc3hUZlJmY25uV2xMSUsyMWhYMllOK0FlNk94UVlh?=
 =?utf-8?B?UXNTaWJtN1BDbjBhb0ZGRzFzSll3REM1UjBNSmdxMkN6VGZyOXI0c2RoMVlv?=
 =?utf-8?B?OFpKTlIzNTFIUEl5cStLQWZJYzhaYmdhMEhrWTFkdFkvR3ZpUVBsOExaV0o2?=
 =?utf-8?B?VEVJT0lOcDFvVCtTN0syRFlGSnl3cExIUzVpNkJuNnJyMkVDQmZXRExpSXJC?=
 =?utf-8?B?RmhFRTYrMlZnUzQ2aUFvZEFrenoycDdHQkRPcHpLUm1mUEpmeDY4WGdqdW9n?=
 =?utf-8?B?RENnbVFveXJMdjJTdDBvK2VMVWhQejF5YVYvMEk4ZTVMeUlmZzV6eWFRR0hy?=
 =?utf-8?B?QStQeWJKODhCL3VIL0EzeUw3ZzkxdmFwRGRmNzcxMnVneUQzbjZyOHI5K21p?=
 =?utf-8?B?SkZ4ZlpmNm5HTTRBeUZjaDRiVVZxNnVtajN3Yk1jZ2JXNVU1ckZnUWt4ZUhi?=
 =?utf-8?B?VkMxYXFibnVsWlpHb1RDRFBTMURaUXlmTFQrejlSVmsxakR0cmNiTFVTaVdX?=
 =?utf-8?B?MUh2d2V6RExKSlY2cThROTlXcUxEWGhXdE5tRC95dzhzU0V3VTVZejZLY2ho?=
 =?utf-8?B?ZGxQMzN1MlVuYVhoRUJDdCs0bGRIZ1pSa1MvTE1yMG9nVXpPd1NVd2xDcXo4?=
 =?utf-8?B?dFVUcGxSQVgzT2R2TDZEUDFVb1IzbUxwcXBVbld3Y295SnA3NTJIbzZHZU84?=
 =?utf-8?B?K2dqdDZ4RFVvWjg3NzVIS1pkZ0dFTWtUQWgzcDduSXM1QlNsYnlnbXZjUTJx?=
 =?utf-8?B?dEtXMmRBMFRvNS9oTHkzSlplZThIYkpPM0pmcTRBZGV3U3ZxV293NW9KMk1y?=
 =?utf-8?B?L1hNUUhteXdFbHlRZ1VSWDVqOTFQTXlzYlBBbkRPM0g2a0M3V3pZZ3l1UFVk?=
 =?utf-8?B?a3o5L093b0JtOUZEaXpMUzFoK003Tkk2YzBhY2FTdmF1Qk1pQUtvWWhOdzNV?=
 =?utf-8?B?QXdWd3NRTlBLWEM3MGthZXZ5L2VIT1AzMlRWNG9OUE9GL1p4SUlYdy9INjg1?=
 =?utf-8?B?OENYWE1uZ09vQ0R0U1pjTGJUOGRIZUh6R3lSVUVQcWxiYlpNRm9VR1owSkt5?=
 =?utf-8?B?MGtWdUpIalNQTE9mVGxPeGJQcTBkTFp1WWN5SHpkV285eXhQYWZCRi9sL2Zh?=
 =?utf-8?B?eFVJWUtTbU9XU3RZNjFsSTVnMExOTTZYcENId0REbzEyaEZUV2xUQkF6RmQv?=
 =?utf-8?B?dnQyd3ZwMWJBUGxudUhCelpIYzJmUkNBcTVUb3RJVVNkNDVMZFJvRFpnTVhB?=
 =?utf-8?B?YnB4OXZhT3h6ek95dkZnSDNveTN1M2o1dmpMc1RoTlJsend6SzRBWVpXdWNC?=
 =?utf-8?B?b29HUmZERHBlK3NWelQ5WlZRSUhQTlMvZHVBOVpnRWIrOTVlUXVkRlBGVWND?=
 =?utf-8?B?eDdZcFY5V3NGYnNoMGpBZ2NUSG1qRDNOTzhrLzdqUnFCUTRSMVloSzBhQTg3?=
 =?utf-8?B?MGMza092Z2F0VFVFK0FVYzdhUWRIWTBROStuelBMcjVtS0kvN1pBN1VRTW5D?=
 =?utf-8?B?NmZrZlpJQjdMb1pmUitOWXNCeG9ZZUhBRVBIZEtDZ1I5eEJsTW1XczVCMUo5?=
 =?utf-8?B?VUJYS001eTdGaWpUZzU3ckJWQ0c2cmlTVkhDcWNUTTQxVG1xVEFVRzBMVldx?=
 =?utf-8?B?TUNQVDd4RE9PZzlCQ1E3c2FpSis4NmlJRXBmSFloc25qc21ta3ViNk9OWFAy?=
 =?utf-8?Q?M/zC4d9XnwWyHy8A=3D?=
X-Exchange-RoutingPolicyChecked: oZnYaNSoHIiC8QDGNU4wiBAUVVAwn/Da/uwfvV1gh5V1zzmZ3BQ7LkC4UH6uKljMS86OoE+y/naqVUX5mJUYIShuZOwvs3SqabWEyjyuusO6Ss/F/BnXEmfjDfdVYj2PSD/ek2yRJ912t0nJwg2I/NaToTQLFPvP3v7Mz3+ew7Nlt1QZWe0qADzI4jWrRdPOQEsWVWTSoOnzu+Zu0f4a7tG9bmq912VdWIP8G2k4RuacgrzVzXHNdqmudkF3f9tCAfTExqzd2yOCmWKXN9TzyDgeeXLyalSK0dm4YRHmBRvDgXOPcU0ETNqysHQqqQyA/sbnvo26vq+s+LhqKoLOFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 009e51fa-3740-4f38-bd8f-08df51147b63
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:07:32.3703 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: joFpta8src8KR99Aqcie57V1eiGK69JzqAGlmQFN6cubDDTJ6N3SFbS8re4aY5oOprkeTkfmu1DmSYQB/JhI0fZ93Spt2ddL+7GOsLXc35g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB9600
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/3/2026 1:02 PM, Hogander, Jouni wrote:
> On Thu, 2026-12-03 at 07:00 +0000, Lee, Shawn C wrote:
>> On Thursday, December 3, 2026 2:07 PM, Thu, Hogander, Jouni wrote:
>>> On Thu, 2026-12-03 at 04:12 +0000, Lee Shawn C wrote:
>>>> eDP 1.5 Figure 5-8 shows the CDS period as 2 x t2.
>>>> Use it in the wake time calculation instead of 1 x t2.
>>>>
>>>> v2: Add Fixes tag
>>> This is a good catch. There is a "Period of CDS Phase" in sink ALPM
>>> configuration register. Have you tested if it helps to set that as
>>> 1
>>> (1xt2) instead of switching to 2*t2? I assume this is fixing the
>>> issue where increasing AUX Less waketime by 1 lines helps.
>>>
>>> BR,
>>> Jouni Högander
>>>
>> Yes, I tried setting DPCD 0x116 bit 3 to 1 (1 x t2 on sink), with the
>> wake time calculated using 1 x t2.
>> The panel still flickers on Panel Replay enter/exit.
>>
>> With the wake time calculated with 2 x t2, the flicker is gone. From
>> my point of view, 2 x t2 adds a bit more AUX-less wake time,
>> but it gives better compatibility with the panel.
> Ok, thank you for the confirmation. Lets use this one then:
>
> Reviewed-by: Jouni Högander <jouni.hogander@intel.com>


Hi Shawn, Jouni,

Great catch.

Since 2 x t2 is the default in DPCD 0x116[3], it is likely required for 
panel stability.

While this adjustment minutely increases AUX-less wake-up latency,  it 
should not impact already-working panels.

Could we please document that the value of t2 is fixing the flicker 
issues in some panels?

Perhaps makes sense to CC: <stable@vger.kernel.org> # v6.10+


Regards,

Ankit


>
>> Best regards,
>> Shawn
>>
>>>> Fixes: da6a9836ac09 ("drm/i915/psr: Calculate aux less wake
>>>> time")
>>>> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
>>>> Cc: Jouni Högander <jouni.hogander@intel.com>
>>>> Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
>>>> ---
>>>>   drivers/gpu/drm/i915/display/intel_alpm.c | 4 ++--
>>>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c
>>>> b/drivers/gpu/drm/i915/display/intel_alpm.c
>>>> index 105006ca6be7..897b24c7fafd 100644
>>>> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
>>>> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
>>>> @@ -92,7 +92,7 @@ static int get_lfps_half_cycle_clocks(const
>>>> struct
>>>> intel_crtc_state *crtc_state)
>>>>    * The tLFPS_Period, Max term is 800ns
>>>>    * The tSilence, Max term is 180ns
>>>>    * The tPHY Establishment (a.k.a. t1) term is 50us
>>>> - * The tCDS term is 1 or 2 times t2
>>>> + * The tCDS term is 2 times t2, it can be configurable
>>>>    * t2 = Number ML_PHY_LOCK * tML_PHY_LOCK
>>>>    * Number ML_PHY_LOCK = ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) +
>>>> 1)
>>>>    * Rounding up the 6.5us padding to the next ML_PHY_LOCK
>>>> boundary and
>>>> @@ -111,7 +111,7 @@ static int
>>>> _lnl_compute_aux_less_wake_time(const
>>>> struct intel_crtc_state *crtc_s
>>>>   	int tml_phy_lock = 1000 * 1000 * tps4 / crtc_state-
>>>>> port_clock;
>>>>   	int num_ml_phy_lock = 7 + DIV_ROUND_UP(6500,
>>>> tml_phy_lock) + 1;
>>>>   	int t2 = num_ml_phy_lock * tml_phy_lock;
>>>> -	int tcds = 1 * t2;
>>>> +	int tcds = 2 * t2;
>>>>   
>>>>   	return DIV_ROUND_UP(tphy2_p2_to_p0 +
>>>> get_lfps_cycle_time(crtc_state) +
>>>>   			    SILENCE_PERIOD_TIME + t1 + tcds,
>>>> 1000);
