Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0787F606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 21:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E+omz0fj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C145610E384;
	Tue,  1 Dec 2026 21:48:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 976F710E384
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 21:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796161728; x=1827697728;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kG5uI8RoV+pPUjMEvR7Weav98sfBgydxGaChRkrdFYQ=;
 b=E+omz0fjJxL71UrL4ugbQWvZ786kn2/L0K2mCpsBZhkhFAFf6dYd0fPl
 vU1BkHgx4VoB64HL/XdS4qoeBdbC/h+6jasEWp+exJYl9dqYJ9P+LQHha
 sO6QDmBWfMNrbQ8zKIQXWXBlSNC3QnUheL70k4odIKalN8g0zez7MbwCX
 CpFEqrkxNCf2nswsHJgznWcbiWdhdtcmpkp24JNlEJzDYQ4puJIpXI4rt
 e20gVMB6V5yq0thmQefdJZPx/6WKkrjjq/vz+gspCP4Fjhq6HvbY4U+Tg
 zjhEDdGyt2O9Lqaof99xWbHHHJJjWLM8KI2mQz1mNkFxQkAablbvJNyNO w==;
X-CSE-ConnectionGUID: NwO3goIbQtSV0qDkXw4I5g==
X-CSE-MsgGUID: 4/5sM+4wSbaIfvp9ONazYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5058295"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5058295"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:48:44 -0800
X-CSE-ConnectionGUID: 3Z1juasaRRGltwKbPBnLeA==
X-CSE-MsgGUID: TRobQNIUQ/iMStL8Z6TrYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13905767"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:48:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:48:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 13:48:43 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.65) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:48:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hi3L/z8V4cOSS/s3VkAlSG64jmMpfQbAy2gT6LPsgog937/BS4J01pnolrdSWmf9cwxyg5flQtobtCrAs8g+EWFFCjHUq78MwfZGyNQd89GAX1Z0f06FE/p6mbfJXWsxcznMkjuNZzzMCccatOtOPD/L2UPt2db2zNUIyVmhj/DZmbx1xAypF/+x3t6nGdKRWhOBo0xUTr1jIbDLQhSzRZh1TI3+KGfXZgvQgGxBTMW1Sb5f3/5g6LGgDJE7ZYAdo+lhTYoS//OqFQnmcK98vetWHCr4QqvYptU03rUKzCrJpOF9IkqWkidkTimDvUWGRLDr12Qpj62pwkX3WQxjxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kG5uI8RoV+pPUjMEvR7Weav98sfBgydxGaChRkrdFYQ=;
 b=fl+eyULYnikOJ56R6/P5f52+CX3JpW52Og3sMJbALlpiFQPTg7v4FnzxKWXtqoCSbW1YReffTZFvChq8eWBF2XvzIsvbEWZgbBwMe4nnYipza65BqxFFecJP5KEfx8zla97octd3hs4RIRi/mhsWvf1QVW7e5OY1pxQr29Dy7r8adjXU+52sF3mA4UzicQk3TckzTw/hoi5sQ64IhtfHvYv7DwcuX6lOvoZnLSwNhZ38md+CpQqEVtSOUpaFakYr7WFWAO4Kvg/e2pVu6WuF2q3N9hByrpxurVl4f6RSbFP1C6GrGHu+KGMSwtNEJpIIHBnLJFJ1chMEAzBxzgXgCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 (2603:10b6:208:548::8) by LV2PR11MB9539.namprd11.prod.outlook.com
 (2603:10b6:408:378::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 21:48:40 +0000
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2]) by IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:48:40 +0000
Message-ID: <0e74a116-5108-435e-96f9-22ce4a9280d9@intel.com>
Date: Tue, 1 Dec 2026 13:48:38 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] drm/xe/forcewake: flush delayed release at power
 and teardown boundaries
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261017031856.2723986-1-zongyao.bai@intel.com>
 <20261117002819.535438-1-zongyao.bai@intel.com>
 <20261117002819.535438-3-zongyao.bai@intel.com> <aw3vpMnsONPcn_pf@intel.com>
Content-Language: en-US
From: "Bai, Zongyao" <zongyao.bai@intel.com>
In-Reply-To: <aw3vpMnsONPcn_pf@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR03CA0027.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::32) To IA3PR11MB013943.namprd11.prod.outlook.com
 (2603:10b6:208:548::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB013943:EE_|LV2PR11MB9539:EE_
X-MS-Office365-Filtering-Correlation-Id: 92288177-0c81-42b7-8958-08df4ff4dcdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|261026140227099003|56012099006|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009221727099003|261009220027099003|261009221227099003|261009223327099003|22082099003|18002099003|5023799004|4143699003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: B/RUT2khn8adUgZXMP/qQxOsLpSENblHS/yyKAfZoB3ZWLsXU5iJWvDkQhF9QyUHUWizvPBc9bRMxLIgM2R07E9swzIKG5BDg1tVgE1U/c3z2GXuxBojbPl/wGiu3NsYBy1putubWLmK2tOPnvoy2iz55+RdkLW2QthpGqHQFTz9pMCuGn41jhf3pKSJ2ZhcxWis5e7I3SQJzy/FWWDYpfkplTAoJ5V3Q4UwhLbMe7bBauh09DlXJJIOgb3iX1GCpISETkHhxbg3MUmLd+z+RG4HiF38LHZeJCBErAVjJs9mSmxgxOY7DcjWQYT1j3w5aR6QD+1MMBKqu83lazTFgMmTjBykmPj5E6f95rWxs99+HjrAteQsC4p0EZaYss57xKOqpJ5M8fThRzpvuNxUU14LXz7hlb45wgODvPXHx5odyhZwrAtxFVWvMCf+MMd2qxUC/UL3dfgDnfAHozunc95HDHsbAJcxdrQ3cErzSIFNUoWIyaMOEXl9r+WC+WDM1xee0CUgos1gHGpOdvRfWdQNNMDvkV2MJz8zaam4N+oMngUsbCA/aGxEJ0Zl5/PUVOMzVUeua8tbEUXusWugZDR9aAxGhUb7j44CX2hV8Arq1DJFRvqqfKuPjFhw55TSl2kMLMJFum1O/IPvYOsTmd3WEosOTu4Ij9/cYm5c0zg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB013943.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(261026140227099003)(56012099006)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009221227099003)(261009223327099003)(22082099003)(18002099003)(5023799004)(4143699003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OFB5bHR3clFwVFgwOGIzUFBUVEVsRVpoR013MGFZL3lDR3MrK0NqY01ka1Fq?=
 =?utf-8?B?Wkx2aHl1d0Z2d0lOMyt3Q2QwVGk1NVdxUUNZRXNleDk0dFNMU3hXT0VVN0di?=
 =?utf-8?B?bHl1NG84bmNMc1RRTHAyTnFienB3Q0l1ejk1UGtiUHpSOEVkVDBYTmdxVWNG?=
 =?utf-8?B?VmRVa1VJZTZ4MmhrL1NiTFVQeUVBMDB2Y3FxWEx5dW93L08zeTZXQ2FKWXZR?=
 =?utf-8?B?RGZESGpuTjRMREJtWGNXV3ArWFI4dWRPN3ZlMTUzSFlNVWxrL1FuTkV5c0NH?=
 =?utf-8?B?RSsxMklrWC81RGc1V3Q3cWh2Z0hWU0xpVU5nQ2lZcTJiRzdydjZtTzYyOHFk?=
 =?utf-8?B?blBBUDRUZmRDUTF2MWpYYlNKMXljT0JqbDE1MEJLYWYxaXp5Rmc5RHV1djk1?=
 =?utf-8?B?UHlMQnZYMkZCWG51K3Q2OEx5RFVZWE5OVnlweVUxVjE2VXMwR1M0V2swUDRq?=
 =?utf-8?B?b0wyRmc3TzVLQ004RTB5RDAyQUE4ODFwR2YwcDZ0dDh0OHNaUmx5V0p6dUtZ?=
 =?utf-8?B?TDhWaGVMSTdYa1Q1NnJSdVNmZE14N3dPalBwVC9tZ0FxL1NkcVVHZDY2akpE?=
 =?utf-8?B?bnBONm15cXlUNHNFOGxWb3NWSkRDRFlsRVJQK0xXYnlkWndJU2ZrME9PampZ?=
 =?utf-8?B?aE9ReE9aTUZmZk9jRnZPRHVHRWt3TWxScTUza2hOaHhMNFkyVWNDOXpBMDBK?=
 =?utf-8?B?Szc0dis2YitibVMwY3NUWUV3WTlXQldsVEJnTEpTR2cvc1BBR04rZUpYeVFR?=
 =?utf-8?B?SERxUGhVRDdIa1JwWldMRUZWQWNMOUdUWjFLc2wzRXdOYlZmdE44d1Bvdmhm?=
 =?utf-8?B?dUdLcHdmWC9ZWEd0RXR4M0YwSXlod1daWVgvZlArZUE1aVVSYTFFNzJMcEQ2?=
 =?utf-8?B?T2pCU3pzWE12N2Vtd0JKWXNPQzJJWlhacTJqVmllOEk5eDV4WDdwNk9MYVVM?=
 =?utf-8?B?VEVFU2xER0JMQlhMUDBZbENwb085Y0EvT2JBNCtvb2FVb2pkRzlUY290clNG?=
 =?utf-8?B?ZldaYXU5Qy95UXFMMG41VDJ2UXZGMnVNSWFPTDJLR3ZaY1ZzMW5HVWJQam42?=
 =?utf-8?B?NEZWQUI5aHh1aFNCbUg3NSs2RmpLVjN4Mlpya0tvSWd5V3BnbXRrTEpOa2NX?=
 =?utf-8?B?OWpoemdZdjJtSXJUaHhmajJnUHViTVViQlFLZ1k4STZOaXlUb2FqSU9QYWZ4?=
 =?utf-8?B?V3hOZU9iemxTa050Zng2ZXpuRXBhK3dIZU1GQllIbjdHTjc1Y09rUTgxYWE0?=
 =?utf-8?B?S08yTUdMdWN5am02YklUd2Q3dlJWbXFSWTNZVXViRnlQYzc4bDNNa3FHQWdl?=
 =?utf-8?B?eXlmSnBBTysyajVlVGpHMTVVWnc0QXoxZHVMQjJVSjRzUFFiR2lsbmdYNmVw?=
 =?utf-8?B?VllsaVdlSUhqM0Z4NnhSekFXTkpCNXpoZkJVeFJzWGhIb3ZwMURwTk4zYXE0?=
 =?utf-8?B?emFhV0pwZ0xmYVRubk1rcEdQTWk4ZENGckdYd3daYWZ0TWYvNnZzQkxMbjc1?=
 =?utf-8?B?Q3FvMkJTK1U4TWdNRm0vd2NiNjR6KzZkUWQ2NVpleW5VaWJaLzRZQ29YVlRv?=
 =?utf-8?B?TUFnbC9LWHg5aEsrdElUTm03c2hoalREd3MzbG1sWE8vb1VjTGR1ZERjblBz?=
 =?utf-8?B?NGNnK252eHZrRVQ1SGxFeUtNS1BtNmZENEFCNTB1eExOM2s5UFd2QThTT2FV?=
 =?utf-8?B?RVA0d2NaUERLK0NkN01rWmcvRGUzYm5EbXNiM2JHZ0hrUTRkYWZGVnVlUDBH?=
 =?utf-8?B?OFlTUnBuSnNzc3YvdjBuZ3lDZlJ1UXcxOGlGT29SNk0vZzFzcnA5bW1DUHN0?=
 =?utf-8?B?bi84Yy95bTRuem5NNHRpekZQRkpxS1dvcC9VcmhtckdTaXQ3UzVwTzhEWXBU?=
 =?utf-8?B?SGlkTWRvUUVpemRadFAxSFVYQWgvYVF2dHlGdXFMMzRGYTZ4UkRON3p6YU5w?=
 =?utf-8?B?dXhveDJRb3hxQ0kzdTdxSHpOaDFWM2QzUGVTbmUzRUpHcGVmUVp3ZXRkTllJ?=
 =?utf-8?B?VWd5RDM0TC9jQzdVRWtPL25QaXVQL2ZzaDBlbW1vRHR5MjREQmt0NUxhRC9L?=
 =?utf-8?B?bWw2MDNEaDFYMW5SVzRiZnFBSDNld2xIelk2TlRwNFU5d3BDYU5LLzR4cHlq?=
 =?utf-8?B?WGdER0R5NllyZGcxQzQxRmVCaEtkQ0dsSHU0dEhycEY0N2R6UVdDZ1p0dE4z?=
 =?utf-8?B?MXpxTlNMVlZNSUlmaEJ5a1lmUURjcDB1MHZzMTJEL2FKMmoyc0RGMndCeXVn?=
 =?utf-8?B?dEtaeGtHOGNuL0lFU0JFcFZMOWxKZDZMN3U5cFduWjhyMzhjeDBwVWtKUWo4?=
 =?utf-8?B?SzhQVFBOQ3I3NzVpQk1DR29QeXBRWUs4cWQwaU9yaXQrWFNLTlFldz09?=
X-Exchange-RoutingPolicyChecked: MI7Hy9M9psqY5iu4A8UpOubf1OJpYXMsXVCr51lf0UG6YvY2VT2RyDBvy1fhfrqMFvr6mq0VA9U8ucLNKusRw1+TUWQXYX1TUAiX5jTSsBntFHlbxvRrnc/cdDirNEJee8h91BrReSuntIGHlWYzUH4lbBRzpPzs5Sv9k/bTLtOaObH7W4OrEf8aBHT4iBMJFy5iu1VSSHMmmY3HPTrau+JswThpBAzF+hnrnek1FG+mj0/j3+CYPkqdzDD5qQle/+fnlCTx4N2of6WW7iUvijAIis2l2vfWhjd+CFZj32cJwa2mfJxk2ZLq83aA1wU/Kx/FRbzgqZZ+GqBnr7IlBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 92288177-0c81-42b7-8958-08df4ff4dcdd
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB013943.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:48:40.7663 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ty598ArQLkl+hUYXmKP0iUJGW19yDaDWz1jMlv03CmNoJ8Tk3pjpUJmhZkLWRt3kF6EHKbM+Tj9mVmVDf0E5/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB9539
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


On 11/30/2026 1:50 PM, Rodrigo Vivi wrote:
> On Tue, Nov 17, 2026 at 12:28:18AM +0000, Zongyao Bai wrote:
>> Add xe_force_wake_flush(), which cancels the delayed release work and
>> puts the domains it was holding to sleep. Use it, through a scoped class
>> that flushes after the final put, in system suspend and runtime suspend,
>> before the device is powered off. Delayed release stays enabled for use
>> after resume.
>>
>> Add xe_force_wake_stop(), which also disables the work for good. Use it
>> in GT shutdown, after the reset, and on device removal and
>> post-registration probe failure. A put_delay() after the stop puts the
>> domain to sleep right away, so nothing is left awake after the stop.
>>
> Please add what changed from v2 to v3 somewhere in the patch, then
> resend as a new series, not a reply... CI didn't run on this final revision.
>
> But everything looks good to me... I just want to double check on the
> changes and ensure CI and sashiko both runs cleanly on that. Then I put
> my rv-b and we get this merged.
>
> Sorry for the delay.
> Thanks,
> Rodrigo.

Hi Rodrigo,

Thank you for reviewing.

I put all the changes of V2/V3 to the cover letter.
Recently, I just know there is a know issue about the parameter " 
--in-reply-to=xxxxxx" while send patches.
That may not be recognized by CI system.

Let me re-send V3 patch with changes in commits and go though the CI verify.

Thank you very much.

>
>> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_device.c           | 11 ++++++
>>   drivers/gpu/drm/xe/xe_force_wake.c       | 44 ++++++++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_force_wake.h       | 18 ++++++++++
>>   drivers/gpu/drm/xe/xe_force_wake_types.h | 29 ++++++++++++++++
>>   drivers/gpu/drm/xe/xe_gt.c               | 10 +++---
>>   5 files changed, 108 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>> index 273e2c45fea9..f6d769900e43 100644
>> --- a/drivers/gpu/drm/xe/xe_device.c
>> +++ b/drivers/gpu/drm/xe/xe_device.c
>> @@ -897,6 +897,15 @@ static void xe_uid_probe(struct xe_device *xe)
>>   		xe->device_uid = xe_mmio_read64_2x32(xe_root_tile_mmio(xe), CRI_DEVICE_UID);
>>   }
>>   
>> +static void xe_device_force_wake_stop(struct xe_device *xe)
>> +{
>> +	struct xe_gt *gt;
>> +	u8 id;
>> +
>> +	for_each_gt(gt, xe, id)
>> +		xe_force_wake_stop(gt_to_fw(gt));
>> +}
>> +
>>   int xe_device_probe(struct xe_device *xe)
>>   {
>>   	struct xe_tile *tile;
>> @@ -1112,6 +1121,7 @@ int xe_device_probe(struct xe_device *xe)
>>   err_unregister_display:
>>   	xe_display_unregister(xe);
>>   	drm_dev_unregister(&xe->drm);
>> +	xe_device_force_wake_stop(xe);
>>   
>>   	return err;
>>   }
>> @@ -1121,6 +1131,7 @@ void xe_device_remove(struct xe_device *xe)
>>   	xe_display_unregister(xe);
>>   
>>   	drm_dev_unplug(&xe->drm);
>> +	xe_device_force_wake_stop(xe);
>>   
>>   	xe_bo_pci_dev_remove_all(xe);
>>   }
>> diff --git a/drivers/gpu/drm/xe/xe_force_wake.c b/drivers/gpu/drm/xe/xe_force_wake.c
>> index 1b69e8e1e8eb..e5dcfcdf6605 100644
>> --- a/drivers/gpu/drm/xe/xe_force_wake.c
>> +++ b/drivers/gpu/drm/xe/xe_force_wake.c
>> @@ -414,6 +414,50 @@ static void xe_force_wake_delayed_release_work(struct work_struct *work)
>>   		xe_pm_runtime_put(xe);
>>   }
>>   
>> +static void xe_force_wake_settle_delayed(struct xe_force_wake *fw)
>> +{
>> +	unsigned int ack_fail;
>> +	unsigned long flags;
>> +
>> +	spin_lock_irqsave(&fw->lock, flags);
>> +	ack_fail = xe_force_wake_sleep_locked(fw, fw->delayed_domains);
>> +	fw->delayed_domains = 0;
>> +	spin_unlock_irqrestore(&fw->lock, flags);
>> +
>> +	xe_force_wake_warn_sleep_fail(fw->gt, ack_fail);
>> +}
>> +
>> +/**
>> + * xe_force_wake_flush - Put all delayed domains to sleep now
>> + * @fw: Pointer to the force wake structure
>> + *
>> + * Cancel the pending delayed release and put the domains it was holding awake
>> + * to sleep right away. Delayed release stays enabled, so it can be used again
>> + * after resume.
>> + *
>> + * Used before powering the device off, once no forcewake reference is held
>> + * and no new delayed release can start.
>> + */
>> +void xe_force_wake_flush(struct xe_force_wake *fw)
>> +{
>> +	cancel_delayed_work_sync(&fw->delayed_release_work);
>> +	xe_force_wake_settle_delayed(fw);
>> +}
>> +
>> +/**
>> + * xe_force_wake_stop - Stop delayed release for good
>> + * @fw: Pointer to the force wake structure
>> + *
>> + * Like xe_force_wake_flush(), but also disable delayed release, so it cannot
>> + * start again. Used on device removal and shutdown, once no forcewake
>> + * user that may release with xe_force_wake_put_delay() is left.
>> + */
>> +void xe_force_wake_stop(struct xe_force_wake *fw)
>> +{
>> +	xe_force_wake_disable_delayed(fw);
>> +	xe_force_wake_settle_delayed(fw);
>> +}
>> +
>>   const char *xe_force_wake_domain_to_str(enum xe_force_wake_domain_id id)
>>   {
>>   	switch (id) {
>> diff --git a/drivers/gpu/drm/xe/xe_force_wake.h b/drivers/gpu/drm/xe/xe_force_wake.h
>> index fc504af9d219..481416bd6c60 100644
>> --- a/drivers/gpu/drm/xe/xe_force_wake.h
>> +++ b/drivers/gpu/drm/xe/xe_force_wake.h
>> @@ -19,6 +19,8 @@ unsigned int __must_check xe_force_wake_get(struct xe_force_wake *fw,
>>   					    enum xe_force_wake_domains domains);
>>   void xe_force_wake_put(struct xe_force_wake *fw, unsigned int fw_ref);
>>   void xe_force_wake_put_delay(struct xe_force_wake *fw, unsigned int fw_ref);
>> +void xe_force_wake_flush(struct xe_force_wake *fw);
>> +void xe_force_wake_stop(struct xe_force_wake *fw);
>>   
>>   const char *xe_force_wake_domain_to_str(enum xe_force_wake_domain_id id);
>>   
>> @@ -105,6 +107,22 @@ DEFINE_CLASS(xe_force_wake, struct xe_force_wake_ref,
>>   #define xe_with_force_wake(ref, fw, domains) \
>>   	__xe_with_force_wake(ref, fw, domains, __UNIQUE_ID(done))
>>   
>> +/*
>> + * Same as the xe_force_wake class, but flush the delayed release after the
>> + * domains are put. For paths that power the device off.
>> + */
>> +static inline void xe_force_wake_put_and_flush(struct xe_force_wake *fw,
>> +					       unsigned int fw_ref)
>> +{
>> +	xe_force_wake_put(fw, fw_ref);
>> +	xe_force_wake_flush(fw);
>> +}
>> +
>> +DEFINE_CLASS(xe_force_wake_flush, struct xe_force_wake_ref,
>> +	     xe_force_wake_put_and_flush(_T.fw, _T.domains),
>> +	     xe_force_wake_constructor(fw, domains),
>> +	     struct xe_force_wake *fw, unsigned int domains);
>> +
>>   /*
>>    * Same as the xe_force_wake class, but the domains are released with
>>    * xe_force_wake_put_delay().
>> diff --git a/drivers/gpu/drm/xe/xe_force_wake_types.h b/drivers/gpu/drm/xe/xe_force_wake_types.h
>> index 95bcc9ec2d74..5ad289670319 100644
>> --- a/drivers/gpu/drm/xe/xe_force_wake_types.h
>> +++ b/drivers/gpu/drm/xe/xe_force_wake_types.h
>> @@ -99,6 +99,35 @@ struct xe_force_wake_domain {
>>    * Currently only used for GT power domains (where the term "forcewake" is used
>>    * in the hardware documentation), although the interface could be extended to
>>    * power wells in other parts of the hardware in the future.
>> + *
>> + * Delayed-release state flow of a domain, protected by @lock:
>> + *
>> + *  +------------+                                  +--------------+
>> + *  |   ASLEEP   | ------- get: wake -------------> |  REFERENCED  |
>> + *  |  ref == 0  | <------ final put: sleep ------- |   ref > 0    |
>> + *  +------------+                                  +--------------+
>> + *        ^                                           |         ^
>> + *        |                         final put_delay   |         |
>> + *        |                                           |         | get: reuse
>> + *        |                                           |         | no MMIO
>> + *        |                                           v         |
>> + *        |                                         +--------------+
>> + *        |                                         | DELAYED HOLD |
>> + *        +---- worker after @hold_until, --------- |   ref == 0   |
>> + *              or flush/stop: sleep                +--------------+
>> + *                                                    |          ^
>> + *                                                    |          |
>> + *                                                    +----------+
>> + *                                         worker before @hold_until: requeue
>> + *
>> + * Once @delayed_enabled is cleared, a final put_delay behaves like a final
>> + * put and DELAYED HOLD becomes unreachable.
>> + *
>> + * ASLEEP:       neither @awake_domains nor @delayed_domains has the domain.
>> + * REFERENCED:   @awake_domains has the domain, @delayed_domains does not.
>> + * DELAYED HOLD: both masks have the domain; @delayed_release_work is
>> + *               pending or running. Each final put_delay moves
>> + *               @hold_until forward.
>>    */
>>   struct xe_force_wake {
>>   	/** @gt: back pointers to GT */
>> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
>> index 98c4464d9cd0..2be58bb09180 100644
>> --- a/drivers/gpu/drm/xe/xe_gt.c
>> +++ b/drivers/gpu/drm/xe/xe_gt.c
>> @@ -1008,7 +1008,7 @@ int xe_gt_suspend(struct xe_gt *gt)
>>   	xe_gt_dbg(gt, "suspending\n");
>>   	xe_gt_sanitize(gt);
>>   
>> -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>> +	CLASS(xe_force_wake_flush, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>>   	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FORCEWAKE_ALL)) {
>>   		xe_gt_err(gt, "suspend failed (%pe)\n", ERR_PTR(-ETIMEDOUT));
>>   		return -ETIMEDOUT;
>> @@ -1031,8 +1031,10 @@ int xe_gt_suspend(struct xe_gt *gt)
>>   
>>   void xe_gt_shutdown(struct xe_gt *gt)
>>   {
>> -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>> -	do_gt_reset(gt);
>> +	xe_with_force_wake(fw_ref, gt_to_fw(gt), XE_FORCEWAKE_ALL)
>> +		do_gt_reset(gt);
>> +
>> +	xe_force_wake_stop(gt_to_fw(gt));
>>   }
>>   
>>   /**
>> @@ -1100,7 +1102,7 @@ int xe_gt_runtime_suspend(struct xe_gt *gt)
>>   {
>>   	xe_gt_dbg(gt, "runtime suspending\n");
>>   
>> -	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>> +	CLASS(xe_force_wake_flush, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>>   	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FORCEWAKE_ALL)) {
>>   		xe_gt_err(gt, "runtime suspend failed (%pe)\n", ERR_PTR(-ETIMEDOUT));
>>   		return -ETIMEDOUT;
>> -- 
>> 2.43.0
>>
