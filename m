Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D544606A332
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 10:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvVwPdAR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA46810E209;
	Mon, 30 Nov 2026 10:34:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BD9710E08B
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 10:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796034845; x=1827570845;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TSR4VljAubM3x/49w5aT88GC99d3z+BfrSqJaxPIfDg=;
 b=mvVwPdARzDyhPw6SeK4cCXaP0uiEr3ljCL4P9uOfrrb0Bj9MRjsI+2uK
 CWH3OaVgCK8FcwOp5Sg6WHBAPIGACuJnnQRhAa3b25ZVrhjBkTde3Xgc2
 wKlocqtYOgDT4izYLzgmDknpu7vbKiDupGvkGPhxO1QZdYjFt9bgVb3SC
 u1DjMjH61YYxbff3FXPuiFXbjktLUnE3YiDgIuzUAAoU2EiycJN5iywWb
 XYgkMoxQc/tuNU8pd0KSj1yyS2ffm+5pDvPs/eiEhfCfGSaiy1zH7ScYK
 pQ3ysnqVUypVKknUpugJRy9s6qDAILhtVxV6wo+25DceZScya6vXmL21H w==;
X-CSE-ConnectionGUID: WAfW5Sv+TpSdXE6sAXVyUQ==
X-CSE-MsgGUID: ZVfFEdlsTdCoFDjO+0GjxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4747803"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4747803"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:33:48 -0800
X-CSE-ConnectionGUID: v1LrST5jTISxaULS+RpTig==
X-CSE-MsgGUID: Y+8WdbSLRdig49hJGfREUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12931487"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:33:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:33:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 02:33:47 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.57) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 02:33:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jxh7BzocYY18Zvhsy81f7jxuR1Z9waV06vDguOxzq/NiRz1xCfGWt0MdbPClVLFoNi2a1x2jl6LX7VmzuhPNC4fHZcUCmHPuTf+KcHf67/EI692bm3uProBiUmLmI3dBI135C0MI/0hqEdaw0VoDwoUjs1kONxJIc7z2ZaPoqDkikV0xCCNya4rO/I+0GgY7QlpI6Ea6akHSIUgNNJYDb7b1HuNs/Phg2r+0pZsMzDXgJsOpbuucTehNDOhYa1A7b+VWsmO16tJp9Bf+diXBpkIi8WGCuAlMvLtQoCVB0/kd5hct7Om+m0q1kvYtLk3NXU/W1scfWPc25v3IFESp9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TSR4VljAubM3x/49w5aT88GC99d3z+BfrSqJaxPIfDg=;
 b=XI4qXxVLs6YLFuTwbOsljP1TDU5pP36sxH9w+T+P6kj6rGDpAmlqU8RlsbcTEvzDgrmxgYDDu61aj4iDD/FA+PsP9+ehDXlS4lHO1tJ4D01d5AKh7DvJVs3Bi8hZgqcVn6WgrJ3NhIXMPESTGKMA7GOYa+NaMgdMcb5rz96Pv9q/P3V5FIuoXBo7sJbiV7wByFfSRHPlyflKSOLpG4Lu5sKcHmxm2lsuJFoRJ9+EzGB5CvitcE8/en5KBEd/p8zcgHZzwjvIWZlteWqRyeTD5MJU/2xgiad6yL3Av8gpD5reob8pHVsP4/bTmnUdXRfq2lMvWaWwkMKKA6H4FJR56w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by DS7PR11MB8825.namprd11.prod.outlook.com (2603:10b6:8:255::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:33:45 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:33:45 +0000
Message-ID: <e09f3582-2502-4459-a37c-dd5a465f7978@intel.com>
Date: Mon, 30 Nov 2026 16:03:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 03/10] drm/xe/pcode: Add ordered write batch helper
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261128055923.3316956-1-karthik.poosa@intel.com>
 <20261128055923.3316956-4-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261128055923.3316956-4-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0132.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d5::9) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|DS7PR11MB8825:EE_
X-MS-Office365-Filtering-Correlation-Id: 2262a2ba-24c5-47ce-6583-08df4ecd691b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Xn9UFwl/iJEZNVcE4oi2nC/JE3HrskrOlrfCuSFqXYgI30/knaPekp7dRH1/TKcBxnaBhOh2ev/FiRG1yFz8ZCHS18+Z7Pt3oxgq9+DOk64GEcOzoFnqWmDzR1tAodc9kgcXDSm2a6Sw2Yjtt7wopfz3EjZMVAV/emsg5vXUsWas2H618QWBM74lYZT9n1wzK4dK7GrqKFtaHRLlruKjC5cLTJgnxsQOMZLOLn0pQRS667ACbyIFZTHPQpZLHOmN+KbOVhpFcZml/wpdFRQORjbDWQ8vri+B+0s4VgXHVCVOWxccx8PVwurJM/vCfCIetylsEx4VzIchkuxMg93esE9d9/YWfAfvHdKKiKleM+UNlmuF1Z363y2GLoYTGpbKYhkMlwy/CkJ4dMHXHfWmJZ5yB9qdfZLE0gfhtQe43o+5XSMt6crEIt3pWEZHHQZX0BIzg6NSt10PjwbiE8A8+0cBHEa/IqEuQbCFgezqsUq+AMNwbDs6cHzZ3+YggqK/dLAMtqko5FJXgz8QIhZWqbnuEmedQQyMTqD0rWsaoBnGnlVSPusK9wq50OIZ31L1iz3UJjoeGsPHNItN5M2vBxEt6f93g1FMASnSIGXPTW6yfKG9H4VFmgdfZV2ZiAf3wijcZlIshQvHoEmo5OE6CqjQJkak86BuvmLF/7NJF5Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?amZ4cFJndDNMc2w5NjV0NWYvaS8xSUJXVzBkSUhDSktVRnZFaWlmRWtCTE9B?=
 =?utf-8?B?VkVVNVdHenQ1VnVOU2F5YW9BTS9BRXVqc1M4VWpXYkNnc2hsd05MVWQ2MnBM?=
 =?utf-8?B?d0M2NjcxQUdzaytqeERDTmFFUmV2OHduZ1Z4OW0yRERQUnpJcGg0NE1qWGFP?=
 =?utf-8?B?NkhvQ2RxM2hSVjNsMGNuTHJaSlpIeFhubnZNRHBEZDJveXQweWRnbFd3Smov?=
 =?utf-8?B?SzdGSGF2M0NZaFJkNmxqcDNoN3U5b3Ywa3Y5RzVxM0RqNlNPSWpGMXVpaFo5?=
 =?utf-8?B?azZldVZjUytndnFXaU5pMkNDT3lNSnNneWVjVURWd3UzalBFUFVSS1dBSGlm?=
 =?utf-8?B?NXpmcUk4MjlVNGdnUUoxc280MHprY1NVQ096ZWdiQlM0UVB2V09zbFVBdExJ?=
 =?utf-8?B?ZG9RVG5mVTlXK2JSdHpmSmxCY3J2WWNLVkpndkhyNW1KYkNSaERJeGxTaVM4?=
 =?utf-8?B?TE5LaktnaW1vdXhmNERwRzY5WFlNU0gwM0pwR2NXQ0FlTDZHdGFicmxmSTR3?=
 =?utf-8?B?MlRvc1Z0SWxaNEliN2FrWDlWcGRYSlpWbllpNlAvYnZ2NG5zOENhemY2YjRR?=
 =?utf-8?B?TGQrTVFCYW8wekxvVit1a3R6QXhHenhEVHlkS1p0UTBZYjgxSlh0Rk15REpR?=
 =?utf-8?B?UEJKL3F0ZksvSFN6MnFBZEcrckJyUlhFWFFySWFNV2JsVHZ5NXR6RHZiZTYr?=
 =?utf-8?B?WjJybjR5d3B6WVlWV1RvcEErYXdDdGx1OXQ1K2creGkzbVBBcCtCOUdYbFZM?=
 =?utf-8?B?OUlsNGZEUUxrRnVRdUdXQW1aVVRNZ3phMk00anRGeFMyYVRaWjN5bUE1Yi9W?=
 =?utf-8?B?a0ZZNnJndkd3NEcyNmVyZlU3ZEZFMVIwRGxHYlJDZFpKcXM3eXRVYkxGVXJK?=
 =?utf-8?B?eXFBV0pHM0FkMVNOM1Q1MDdJb3dnR0hGRG8vbi84OWVicHpUenVaRndLdEJU?=
 =?utf-8?B?QVN6V3JYMkVLRFZsc0dQM2dPSlFyc1JoVTFjbUFReWtUWWlwdFZRUlY5VGNx?=
 =?utf-8?B?V0Z0VU45UE0vVzVWbTJheE9IOHZVRU9FZ0ptYUs3SmdEMC92bjdOMFhnbmd6?=
 =?utf-8?B?eXcyUXdncTBOS3ZDcTdXZURGRTVYN3ozd29VYWpxV1Naa00vcDJaaCtlM0JD?=
 =?utf-8?B?SDRkREw2T284VjJVT1FCOGtjSStMK1ZEaFVFOG5tMUNER1dtZmVBTFFiNW9D?=
 =?utf-8?B?cGJsYU1PdGI4VWhMUjdJVTBwdXJ5c2RYSUtWcnppVnZ0dEZscnU2SjczMVFC?=
 =?utf-8?B?VjhUd2NWeDlMa2d3VHRHemZmbjRxMlZqNGFpMExmRHNWUGp2UmtscjdxNW9l?=
 =?utf-8?B?MUhid2gxUEVJSFJEVkExT3M3MWFMUjZPSEpIWXVra2VqZWN2VzJVRForYjZR?=
 =?utf-8?B?d25lTjdlWWVOZVdySUIwTFZPUEIzbkRGTm84dUdjNlMxeDFBL1NZclNmRnk1?=
 =?utf-8?B?bjVsVlhkMTMvVTBJNDRNSlFlb0Zzb09sQ1NvWVlaTTdGdDYxdzFtU3Q5ZlVT?=
 =?utf-8?B?cWxnUXRhWnVDQS9TcHd2T1VKV0szMER3Qmp4aFE5d0d0a0VYTkp2MkRQVUlH?=
 =?utf-8?B?Qk5COFd2TFVqeGdxRWh4WWY2YjZleXFEV0VBcThpVGJHeVl0UVRnY0dsckV6?=
 =?utf-8?B?aUU4eW12YVV6NEtWOGVOa0FqOUZsdW84aXhYRkVPWHBsSGxLc2p0T0hUK3BG?=
 =?utf-8?B?L0p1b3VFczZ1Ky9leERXanB6UkRhTHlwVHYzZWRFUEpXYW03WFJvdnVLQjA1?=
 =?utf-8?B?TkNZMmdqU2o0TGt4SFBTMjhoZDRQYlJ4ekZHVDFHQ3ZsUE9NeUQrTHR2aExN?=
 =?utf-8?B?dHBxaVhNTThVeHdHUUtCUHlldFRxM3dpVS9zRldaU2NERi9xNE93YjV1OW80?=
 =?utf-8?B?cWp4amp2eGN2dGhlM0gyTXQrazlBMHl3eXBUZGxvbVRPM1lxTVpFMURlV2Fr?=
 =?utf-8?B?RHBEVDVxNG9EWkpKUGx1UXlNdG1yVWZWR1N4LzI4TmNtYndqQTZYK2J5am1I?=
 =?utf-8?B?Q01NRURweEdvM0ZXLzdHRFAzd2YyZytCWEd5WFJpbmhVVHgvaE5MNis1LzFr?=
 =?utf-8?B?MUM3S1JWUHBQMlUxK3lTbjg4Rm9aSE1KeWNHRm8rVmUwUjJzK2xKaVZCT3Ra?=
 =?utf-8?B?S1pQSDNPazFPcXE4OHVhN0IzZjJXTUdtVnk5WkdoL1pFc3JYZHNOMWZONmFF?=
 =?utf-8?B?YXFqdi9xcDZteXVGUG1hMCs5Zk9LbDNmR2ZZckE1eHZXT3BYVTh3YlZTMFBr?=
 =?utf-8?B?b1pwMlRiZE9GcGVvdU82eWRzRFg2aDhnZUZYSjlOVVI5cDBGRmFLMFJSSEZU?=
 =?utf-8?B?ZSszYlg5d3NpSkVXbjZ1cHRlRDMxQ2NYK3cwQmpTQVFEVFQrTDUxdVhBYVV1?=
 =?utf-8?Q?LIMIFBbVFOm2hnqg=3D?=
X-Exchange-RoutingPolicyChecked: SmzR20LYcSbimyw4/wmAf6wHG5kKyU7QmOA1g8qOdtkOQFV8MMrF5T14ijDh9ZoKg1Palp8Mfujn6C0E3VgeAXsYVr7Ln97BBz00U7WPKu9GQ93Bo48XitpZ+kbKjk3bw4nToyxgw/6A1UWmmfiJ5gR+c009W1AEVR1nuTqsgqseeInU/AprAigCxDzs/9MczId5LQ3HUJATIH81Di7CtFkmpMtdcwE8H5ua6LBj+V4R3F7Gf3Xel5Rb9atjYv+ifukHplPLG4TMXGemY+faFiy/i2q2gJEOch5o4n4WVJqL7DRfitMEgHxN022ug88KUf3GZmqIbPm5yWR+q4M6Hw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2262a2ba-24c5-47ce-6583-08df4ecd691b
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:33:45.2000 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B3ERMp5iKQJNGoIovjHdeq78BvQEmY5JIfReJnHVFFMdGYiAqffgdMqrnNdb5Np8ETstON/P2YU1Um15Qpj6aA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB8825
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

Hi Karthik,

On 28-11-2026 11:29, Karthik Poosa wrote:
> Add a pcode helper that issues an ordered sequence of mailbox writes
> while holding the pcode lock, so no other mailbox command can be
> interleaved.
But why pcode needs that here ? kindly do mention the same here.
>
> This will be used to write fan tables atomically with respect to other
> pcode users.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_pcode.c | 39 +++++++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_pcode.h | 12 +++++++++++
>   2 files changed, 51 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
> index fa9f45d565cb..409b9ff372e9 100644
> --- a/drivers/gpu/drm/xe/xe_pcode.c
> +++ b/drivers/gpu/drm/xe/xe_pcode.c
> @@ -124,6 +124,45 @@ int xe_pcode_write_timeout(struct xe_tile *tile, u32 mbox, u32 data, int timeout
>   	return err;
>   }
>   
> +/**
> + * xe_pcode_write_batch - issue pcode writes in order under the mailbox lock
> + * @tile: tile
> + * @writes: mailbox/data pairs to write
> + * @count: number of entries in @writes
> + *
> + * Holds the pcode lock across all writes so no other mailbox command can be
> + * interleaved; the lock may be held for up to @count * PCODE_DEFAULT_TIMEOUT_MS.
Ditto.
> + * Stops at the first failure; earlier writes are not reverted.
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_pcode_write_batch(struct xe_tile *tile, const struct xe_pcode_write *writes,
> +			 unsigned int count)
> +{
> +	unsigned int i;
> +	int err = 0;
> +
> +	if (!count)
> +		return -EINVAL;

Any log required to mention the specific reason ?

Regards,
Soham

> +
> +	mutex_lock(&tile->pcode.lock);
> +	for (i = 0; i < count; i++) {
> +		u32 data = writes[i].data;
> +
> +		err = pcode_mailbox_rw(tile, writes[i].mbox, &data, NULL, PCODE_DEFAULT_TIMEOUT_MS,
> +				       false, false);
> +		if (err) {
> +			xe_err(tile_to_xe(tile),
> +			       "pcode batch write %u/%u failed: mbox 0x%08x data 0x%08x, ret %pe\n",
> +			       i + 1, count, writes[i].mbox, writes[i].data, ERR_PTR(err));
> +			break;
> +		}
> +	}
> +	mutex_unlock(&tile->pcode.lock);
> +
> +	return err;
> +}
> +
>   int xe_pcode_write64_timeout(struct xe_tile *tile, u32 mbox, u32 data0, u32 data1, int timeout)
>   {
>   	int err;
> diff --git a/drivers/gpu/drm/xe/xe_pcode.h b/drivers/gpu/drm/xe/xe_pcode.h
> index 7e43792b0037..c601a12baba6 100644
> --- a/drivers/gpu/drm/xe/xe_pcode.h
> +++ b/drivers/gpu/drm/xe/xe_pcode.h
> @@ -18,6 +18,16 @@ struct xe_pcode_version {
>   	u32 engg;
>   };
>   
> +/**
> + * struct xe_pcode_write - single pcode mailbox write
> + * @mbox: mailbox command
> + * @data: value written to PCODE_DATA0
> + */
> +struct xe_pcode_write {
> +	u32 mbox;
> +	u32 data;
> +};
> +
>   #define PCODE_DEFAULT_TIMEOUT_MS	10
>   
>   int xe_pcode_init_early(struct xe_tile *tile);
> @@ -28,6 +38,8 @@ int xe_pcode_init_min_freq_table(struct xe_tile *tile, u32 min_gt_freq,
>   int xe_pcode_read(struct xe_tile *tile, u32 mbox, u32 *val0, u32 *val1);
>   int xe_pcode_write_timeout(struct xe_tile *tile, u32 mbox, u32 val,
>   			   int timeout_ms);
> +int xe_pcode_write_batch(struct xe_tile *tile, const struct xe_pcode_write *writes,
> +			 unsigned int count);
>   int xe_pcode_write64_timeout(struct xe_tile *tile, u32 mbox, u32 data0,
>   			     u32 data1, int timeout);
>   int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version);
