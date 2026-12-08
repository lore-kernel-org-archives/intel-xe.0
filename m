Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F42F606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WFQ2IKo2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2162210E693;
	Tue,  8 Dec 2026 14:12:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA0BE10E693
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 14:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796739114; x=1828275114;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ex9OFbv4HCppv4j9kqLS5mbjsfHAcwHDG4UXNt8JeiA=;
 b=WFQ2IKo2V9lm5umEMucKU2HCVKTEsYPbjquhA9dXOMHop1EgXNgHCZ8N
 du0KE6bJ+xcxZPE+4VF0JGAeSvYJDf/U2Wde1cmZ8E1B694gRSHk+/GRV
 h0zuB2SI6ku988EtmZJHnaFIdMw5shUfw0YWO/l9ia9m2lNXk34efADo0
 nz+EOtPtyErgFiFgMGr55ZBpg8wgtNoBc/Hz7mzUzMqrHOnfFZjP+oOZC
 X/Q19Vgt1W71NN7vvl3JqJeymRcy/h5QEBbEs1XlZJHSBw4kz9WE5p67+
 lv86xj/G+X1K6OqrW5Xrwq+n65Q8lX1hlQLnzQmreNNq8KP+wI4RoTAmB Q==;
X-CSE-ConnectionGUID: ic9xBudySm+zgRyYyBKYtQ==
X-CSE-MsgGUID: hxUkAqC/R3SfQxeb7E1rvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5665545"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5665545"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:11:53 -0800
X-CSE-ConnectionGUID: zWnaT/veT4qNKIbSZ5lvYw==
X-CSE-MsgGUID: GxPi9Xm2SDa6jj+45F0AFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14931630"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:11:53 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:11:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:11:52 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.62) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:11:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j1s9zWSyWeILGq/bJRD3Jm6cBGcf4EnOjkROPdfRtIgdhC92uLgkeov5DazXVZaiZNJj7LPj0gL/PKttU6P+F5kEciL5dC7/zSp2OSA7w6bFgmCHz55e542Ni/gw0oOjdRXYgpM6foRW1K87CgZ3frPF3LBpDQePBE5X14v5G2I6a1DG3Yeq5UCF6mKgu4OWV+KZBSODcjveGPEkP0umky3ecd7l36nWJzTRVpGRj/mEEd7vVc6zR0vLcP0CdtMpU5in25mKz9qrGSNIgUHpG5g9rK+lv62yk+UtlsWK+glf3KpdI8/zVM2Kxfd5BNryx69h8G2UkmM1eWp+PI/yzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ex9OFbv4HCppv4j9kqLS5mbjsfHAcwHDG4UXNt8JeiA=;
 b=exPG6jgwX0wWsMVJTeijg0fmMMyTTLGVeRNA9qwX/CCJrw0DHMcAI+duunzTKWdaPYUp7suPKtlhkze9W8Wq5eUbibgbh4fKxiHeE9GEF70IM3igwzPaCd4OcQv30sVKF269y4OMnu6lkGbT+U0B/yYu0qQJTEYhUxybMgCWgtajwotpeAvpyhz3UOF/XEOK5KknMLw7BqZ7CEad58781n+ntB20GIxrgrDBqzpyJa2zCCQZZRDpoJtPAXILTUKl+paKBjcTbxIUe6lB6hkSXRD7EgKYyhnNqfFF8Ppb7bTrOYvLRnwqMR1k1Q4m4FVClUMKRtttC9PyALve20f/zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by DS0PR11MB6374.namprd11.prod.outlook.com
 (2603:10b6:8:ca::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 14:11:48 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:11:48 +0000
Message-ID: <38728c55-5ab2-400c-a3f5-534416108ce2@intel.com>
Date: Tue, 8 Dec 2026 19:41:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/15] drm/xe/hwmon: Read the BMG energy and fan PWM as
 PMT samples
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-25-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-25-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0140.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::9) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|DS0PR11MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: fea020de-5858-40ac-a215-08df553532c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: zTIgVQxhSn0hjpT/7NWARGpuMYGvYa4ICu/93uUQ8EVuxv0kc+3TvKyRD+7q7rHf1P9Y1+p+zRTG+P7tB25/+dIuTufNBBIEabYMsu04mOuxUMsUJt65p4S5tJKkKlv5HIacqzvP6BlMjuYZjlp1j00PgezOb7jKl4odyQAgbQTc1WHUzolvblQY/LftY5vDs9L/LHW8iNui2Guvt0zdiKDk7HNKJymIBxHvYFFw2ky8jeeSTrCVQ6XZHoTb018yOcIpwbrX0SIll67cpJ2iiXYXq1cqa8Lo9ZIbcq4sZeoQSPat/QoPfwf15wjjWdvvs/rO24y6ERsi0g/n4vlRJtrkUgod5/AHgO5XJDh0mwgaBtLd1aHccyAXxXSfsDBfc8nyV9D/BSppcyiUA6geVA0ynQL4vVswl2iAjxNp6Hn9uE05Z9kj04GPI/ajKpm9KzCknSB+te3Tla9UZtdw0X3PTL1PHiiwi6iafKSvIrzPva5aklltFs+kUmcZbt1zybM8RxhVBIGAcX9CsVEtGnMa14VUo0RxjPcj1CtWQ5KT4QokfKwjOtq6r8xzhp5KcyzFG7SA007qeZ+oOW3xiMInY5WNmDjH5l9Kep+G7pyplmFRPX0oe1G/2ImeD4B9+ABV4XT2wCZIvgZkf1VvKhq2a9P7YT0TPvmWaotzNmQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dDZPWld4YTJuYVpCeVNNeTYwcEpzOUxGNXVTa1BZUnovQ0tJd3BOaTZDbWNa?=
 =?utf-8?B?cng3TUVFeW5jZEJWQWsyM29pUXkyU24vQVkwVGpobTF6S1JqM0djR0tkWU1L?=
 =?utf-8?B?SW5HTUtVUk0wNnkyUHFsSU5Va3k3OVF0dXkrc2d5SDNxaE02Ukx0WkpiaU9L?=
 =?utf-8?B?RkV5dHFQc245NGdJeWQ4WThhQm5YQ1hnbUZCSmY5R1p6Tmp6SDN0S0t1eWU0?=
 =?utf-8?B?azgvZFNQT3pDcytVcUNhajFUTUs0bytSektBS1YyZ2QxbHRQeVNkK2lCU3Y5?=
 =?utf-8?B?UnN2bkRPajBrUE1oR1hYQjFIY3pONEFTZi9qK1NubCtaejlnYit4M3NwSTB1?=
 =?utf-8?B?OFg0Qi9neWpaaFhoNi9qcFhudGpJOWFYZklsTEJTRXYreG8yVGErV0o5NHo2?=
 =?utf-8?B?bk9Da3h1OGREdHdyK3FRbXZ1Y0lwWG1wbnVzclViTTFkd1IrSmV2a09IRTFT?=
 =?utf-8?B?Mm1YTThHeEkxbWErQXArbW9rN1o5Yi9HcTlLYVF3YUhyM0FXY1RUc1VzU00w?=
 =?utf-8?B?Smw1cVpTek9aUThpMjkwSXMySUU3ajdwNG9vTi8yQ1pheVdRUFZZdzR0VS9O?=
 =?utf-8?B?MWlQUTZGZnFnV2NGLzNVYlVtcEJiL2p6bVNLbzhIRHlyeDFoNEE1YkRaZDlr?=
 =?utf-8?B?M3k3cEpKbGRpdXpsZ1ZTa3NmaUU3bUdncWNuSVNvZi9wZkpCSXhpYVFHVWJ6?=
 =?utf-8?B?MGJEWmFNd09ZRVZycmMveS95WDdpK3F2UGdKYTNtSW5scG5RQ1RtemtoSlNO?=
 =?utf-8?B?aDNjWVNxZVh2M2FlTDlVU2psOU1PdGRjWW5uV0psRzNNTUxpU2N2SC85WkNV?=
 =?utf-8?B?M214WURoMzU3Vk1aelY1cHZReEF2RUU1YnpsTDlPOGFoSkdyQS82dldzZ011?=
 =?utf-8?B?T0ZIdk5YNmx3enFkR2ZYMVJLeTdZOXo3SzJJWStablhiNTdFWmNUdjVXbGxX?=
 =?utf-8?B?SGhHSXkrcW9peDdyeTlmaXJQeGMxS1ppRXVwSjFjTi9rUmxwNGFFSnM2c2dt?=
 =?utf-8?B?Y0xBcVI3RGVsaWxtUGxZVG5QUXNKL0hhc3ZwTjErV1g0Mi8weWZUY2ZOekhs?=
 =?utf-8?B?ejFFR3g3b0UwbVc0ejY5QittMUgwOTlXYnF6S21EcnNYb2poMFJhL1MxK0FD?=
 =?utf-8?B?cHQzc0QrYWhKbDBjcGZWSHRUcDhGOGpzSnd4MC9IbkFwMm1WVVBBMzhnWXM2?=
 =?utf-8?B?TGMwT2dKZjZoZ29QS3dib2hQL0lMODJZWFBVbVFPUjNFbFlFTmc0Q3BjRXdO?=
 =?utf-8?B?bmtUR1p2ZUNTMjZLRnJOdExiSGFzQWRweTVaYlpaK3NxZ1RQVk12dXpvMzI1?=
 =?utf-8?B?ZFdVOGh2b1pUNU9DQWpzUXZsSlhYSEUwTTE1dStPUlZxVWlWR2lUU0FvdUN0?=
 =?utf-8?B?ZElrYit5SDBQSlA1em4yK2dYYVh5SDJtUzVWcG9nYi9aanJJdFpVYWlOYm5Q?=
 =?utf-8?B?TEQ0RitqTkhqUzBxYkVHT0ZkdGhZMTdqVGgrVlpVZ1B2bm5Mdk5Gb2thQUQv?=
 =?utf-8?B?aEhiYmxnRFZlWFZDMW4zOTlYdi9wUW5oSHFveEFNUFE1bVBuZGE1UXJlOEEv?=
 =?utf-8?B?dm94N0ljaSsyTEFQTXVzWVFWaURMeU8yNnE3YTdveDFqQ1FyTXlKRW1wN1py?=
 =?utf-8?B?bDVLTHBScmx0M2Rna2ZKTTRHQzR2eEN0OWw5YWpXelBDMlRXZUZkbkxqTkR2?=
 =?utf-8?B?dzUwOStPWHdPT0MvaWFGYnZlYXZOU3B3djRtK3BRMzUvdDE3aW1HaUorVVMw?=
 =?utf-8?B?Q0Q5VmRLd2JkZ2luMkVUeUFNZ0FSS25HWVR5V0F3dVFURHBCdjEzSWFobWJ1?=
 =?utf-8?B?U09rYnk1UGwxRUN6KzV5WE1jM2ZGTTlkUkF2SlF4a0Y3dFIxN29sb1g0SDZV?=
 =?utf-8?B?eHBiTU5mUkxqcmNUMjM1RVJzVjlScFk0ZVZFenJORHozSlcwQTlIUTY3Sm5q?=
 =?utf-8?B?cEhQTTc2NmVVandOR0xQZllVQzc2RXJCMzFDMmlHSXllSkdLWUpCTTFyL3Rl?=
 =?utf-8?B?RHZVb0ZxM0tqSm9QUzBaS0E0eWtsSXRyMlg5cnVwbnlZS25kbVhyTktCZytm?=
 =?utf-8?B?OXlaVkFMMG9rcE4xZGo0L1RVQXpyS3dNTTZST1A5VklOT2dwQ3BTZGhtallQ?=
 =?utf-8?B?NEF6d0pZaTVZdTZTS0NaeXhYMmdZV0ZjR2I1M2RtakxSRERNSGVQcTBrRzhH?=
 =?utf-8?B?MWxMbGozd3lNWHNNR2EreVpKWGRaTS9kdHozbEF5UHhDWUR1QVdkcG5UZ241?=
 =?utf-8?B?aTVobGI0TUlpSkx5bDcxVnFwZ0xYUlNpRk9TOWJoZ2dXM1c1RXQ1NytiQ0dV?=
 =?utf-8?B?WVdCSGVGdXViUWRFdUdRWmhIRTFzVGpGMW5IRU9Bd2NhZHNYWWZTdz09?=
X-Exchange-RoutingPolicyChecked: HfeB7YxFBxKgstfnvaQOsAIMojwpUnEOi/G3xLotBy/rfMYalKG47qHyrextnhTSWugrP1qZWVoxatJUKeTcRSjWzSB6TzPsKkpstgJNEonyeW7ajYvugnlwe+iKLkOS7yBzH9PMcQ+wnRSMnmYFYXCSGnBC8fzk2Nb8rwOwZSxccHPKPKc5kdMW1tyrVZKrGOC3hQpIKI/HrJPPMMF97FD8GlBkLR3xqteYOTGojIfD4RY5qd2D+4IrZ0H+myGS9OdMrikgenfMKM7nJBMjm6sxmcKV5Wp3OBzxEW5Y4PgLeY3PrgCxjiJPVc4egnXAZrY9Zj6F5ySSqabwLtomGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fea020de-5858-40ac-a215-08df553532c5
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:11:48.6599 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3XObbR6nH3hc/YjvL9zvKI+m+Oc8LxnAl3in49flUgUHom5r9uNw9MfusvUu1Dlu1Q1kFLip58R1V6/vJFaTkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6374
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
> Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
> the qword at a fixed offset and masking it. Add their definitions to the
> BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
> and masks.
>
> No functional change.
>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
>   drivers/gpu/drm/xe/xe_hwmon.c    | 35 ++++++++++++++++----------------
>   drivers/gpu/drm/xe/xe_vsec.c     | 16 +++++++++++++++
>   drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
>   4 files changed, 43 insertions(+), 27 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
> index bf4c3959a91f..4e6f659150b1 100644
> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> @@ -11,15 +11,6 @@
>   #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
>   
>   /* PMT telemetry sample offsets, see xe_pmt_read() */
> -#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
> -#define	ENERGY_PKG			REG_GENMASK64(31, 0)
> -#define	ENERGY_CARD			REG_GENMASK64(63, 32)
> -
> -#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
> -#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
> -#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
> -#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
> -
>   #define PUNIT_VERSION_OFFSET		0xA0
>   
>   #define XE_PMT_BASE_OFFSET		0xE0000
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index e7406337e39e..620e1c59c55b 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -806,18 +806,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
>   	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
>   		u64 pmt_val;
>   
> -		ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_ENERGY_STATUS_PMT_OFFSET,
> -				  &pmt_val, sizeof(pmt_val));
> -		if (ret != sizeof(pmt_val)) {
> +		ret = xe_pmt_read_sample(hwmon->xe, channel == CHANNEL_PKG ?
> +					 XE_PMT_ACCUM_PACKAGE_ENERGY :
> +					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
> +		if (ret) {
>   			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
>   			*energy = 0;
> -			return ret < 0 ? ret : -EIO;
> +			return ret;
>   		}
>   
> -		if (channel == CHANNEL_PKG)
> -			reg_val = REG_FIELD_GET64(ENERGY_PKG, pmt_val);
> -		else
> -			reg_val = REG_FIELD_GET64(ENERGY_CARD, pmt_val);
> +		reg_val = pmt_val;
>   	} else {
>   		reg_val = xe_mmio_read32(mmio, xe_hwmon_get_reg(hwmon, REG_PKG_ENERGY_STATUS,
>   								channel));
> @@ -2625,6 +2623,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
>    */
>   static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
>   {
> +	enum xe_pmt_sample sample;
>   	u64 pmt_val;
>   	u32 pwm;
>   	int ret;
> @@ -2634,27 +2633,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
>   	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
>   		return -EOPNOTSUPP;
>   
> -	ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_FAN_PWM_PMT_OFFSET,
> -			  &pmt_val, sizeof(pmt_val));
> -	if (ret != sizeof(pmt_val)) {
> -		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
> -		return ret < 0 ? ret : -EIO;
> -	}
> -
>   	switch (channel) {
>   	case FAN_1:
> -		pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
> +		sample = XE_PMT_FAN1_PWM;
>   		break;
>   	case FAN_2:
> -		pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
> +		sample = XE_PMT_FAN2_PWM;
>   		break;
>   	case FAN_3:
> -		pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
> +		sample = XE_PMT_FAN3_PWM;
>   		break;
>   	default:
>   		return -EOPNOTSUPP;
>   	}
>   
> +	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
> +	if (ret) {
> +		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
> +		return ret;
> +	}
> +
> +	pwm = pmt_val;
>   	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
>   
>   	*val = pwm;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 136622c2501d..7ff64fee320d 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -788,14 +788,30 @@ struct xe_pmt_sample_def {
>   
>   /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> +	/* Not in this revision, which has the ADM_* samples there */
> +	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
> +	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
> +	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
> +	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
> +	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
> +	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
> +	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
> +	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
> +	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
> +	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
> +	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
> +	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
> +	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
> +	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
> +	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   };
>   
>   /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 82f1ccacc89f..68ceb804096f 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -11,6 +11,11 @@ struct xe_device;
>   
>   /**
>    * enum xe_pmt_sample - PMT telemetry samples read by xe
> + * @XE_PMT_ACCUM_PACKAGE_ENERGY: package energy
> + * @XE_PMT_ACCUM_PSYS_ENERGY: card energy
> + * @XE_PMT_FAN1_PWM: PWM of fan 1
> + * @XE_PMT_FAN2_PWM: PWM of fan 2
> + * @XE_PMT_FAN3_PWM: PWM of fan 3
>    * @XE_PMT_SAMPLE_COUNT: number of samples
>    *
>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -18,6 +23,11 @@ struct xe_device;
>    * read with xe_pmt_read_sample().
>    */
>   enum xe_pmt_sample {
> +	XE_PMT_ACCUM_PACKAGE_ENERGY,
> +	XE_PMT_ACCUM_PSYS_ENERGY,
> +	XE_PMT_FAN1_PWM,
> +	XE_PMT_FAN2_PWM,
> +	XE_PMT_FAN3_PWM,
>   	XE_PMT_SAMPLE_COUNT,
>   };
>   
LGTM.
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
