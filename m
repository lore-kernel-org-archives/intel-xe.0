Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803C4606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 06:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nl05CLJE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 374CB10E212;
	Mon,  7 Dec 2026 06:51:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B2C810E212
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 06:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796626267; x=1828162267;
 h=message-id:date:subject:from:to:cc:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=NAGbZeO38fbTfv3rPBXYeUWgr1u0vQfGLV8GEh1jaAM=;
 b=nl05CLJEArpiJ9rvg7pV/F3k52Bu//6MU+Q3bTjR7XgSIARReFc64IBK
 fLSoxfL3RPCYE0CeyjG8TZoPYmxM3GNhFJ8zOEQ3OE7yrOE1Q0vdQVnUS
 fla4pR0xT7szlKf7D1cUuOPI7a8NApqqrUt2bJZY2ea7OmLyI8rpdAEuF
 7Ac07BfHkil+Cty+rND250mFxPGuwwGl4wXqbS40VrACmLz8XBrMYHFlH
 KUAtQWgtszqHztvIEfAHSl0LbsarFThMWqhPGeRep22kemA7a0JuWeEGa
 TxDKf1ZQ+/vRfVsBe5cbwfEV2WzHhw4yGhDAqPKwk0BK24fjH1y5cT40e w==;
X-CSE-ConnectionGUID: a8SFHyKtSOqAnBcl8ftv9Q==
X-CSE-MsgGUID: cLaAJXZFQtihw4GWyzgzQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5532351"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5532351"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:40:58 -0800
X-CSE-ConnectionGUID: HPHQPAA0T+CkaHmUzbEySQ==
X-CSE-MsgGUID: srKDVpSpQdSd51pUBY21uA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14919602"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:40:57 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:40:56 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 22:40:56 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.52) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:40:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sgk1/ScQNNRQn5yjRWmUysqQnTDhN9MHCS3AwJQ0xKzCYUO4+epVWW2Kg0lc1ziJtsmPbpztgaVzkgnyLJKKUq2NKyKZn+5yeSWfCLvkes0geUhHuCq5Wb0Y3QoIDqM6mMx5FuSPgCGYoDFWqjaJekOsK23chyi0dmLvwRFWwRvRtuE+cltGvIujXy926YqCcZbBjrgbZNIpB5Ds4TacgOTTMUl4ZWlW04taxNktWwH4+9bEiJFY4UN6aWcyE2DCj39arMn8058bf4drPnnFfbOI+S6DmcjdwBBVtAi72FMha3rIBvEU223c5IfgqFsG7pKo/Y2S9Coh8J/XX6/TTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NAGbZeO38fbTfv3rPBXYeUWgr1u0vQfGLV8GEh1jaAM=;
 b=Rbq6+c+Dil1MO44izCJfDkCw624DnhcJMVRUGAoXIEQAVV03A8sN9V3rTwUxyOGmB2L+h5BaeR6LT/9RZ3H+LGaUfG5odqQAjhplmm2bQENrqbnl0JinbTCFbtu01CRrL8O+JcaTxVwIHkZwgKj6Lk01KjRzj8H4xUsb+RH3zOU4rLzFeivWf2l1vhx0+cyEMhSDd/Zqan1qiuuh0dgX/4CqC0O8wxIVj2scxaXnlMM8Qk/hpft30Ul+iWXYiYinyGFE+4DU+t5Pl4NHVhsA7h3vk++ZFLfF2oIUvMjherpkXmPCumSV/oge4vSGVNEsYvD/gtAkMvACM8tdL63wRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8208.namprd11.prod.outlook.com (2603:10b6:8:165::18)
 by PH0PR11MB5174.namprd11.prod.outlook.com (2603:10b6:510:3b::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:40:54 +0000
Received: from DS0PR11MB8208.namprd11.prod.outlook.com
 ([fe80::ecb0:7475:84de:ca9c]) by DS0PR11MB8208.namprd11.prod.outlook.com
 ([fe80::ecb0:7475:84de:ca9c%3]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 06:40:54 +0000
Message-ID: <4ea7dc98-212b-4dbf-aeba-e09f698a609d@intel.com>
Date: Mon, 7 Dec 2026 12:10:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] drm/xe/bo: Defer the final VM put from BO destroy
From: "Yadav, Sanjay Kumar" <sanjay.kumar.yadav@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Matthew Brost <matthew.brost@intel.com>, =?UTF-8?Q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>, Tejas Upadhyay <tejas.upadhyay@intel.com>
References: <20261126164923.3892097-4-sanjay.kumar.yadav@intel.com>
 <20261126164923.3892097-5-sanjay.kumar.yadav@intel.com>
Content-Language: en-US
In-Reply-To: <20261126164923.3892097-5-sanjay.kumar.yadav@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0228.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::7) To DS0PR11MB8208.namprd11.prod.outlook.com
 (2603:10b6:8:165::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8208:EE_|PH0PR11MB5174:EE_
X-MS-Office365-Filtering-Correlation-Id: a3849d1e-455a-4e57-5c70-08df542d0a90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: SM8iHw+3j+DkuSku2Z5w7Kzd+EHc0XJkQUCp/COOdltJxgXH28VJjLFDssC+gxuJ8UgV/S2U/eWUuHlpxHL7MQ9+Xhs7VAn4tQClqq1ODP72sy8mK/pD6VyxlJPsBvvoZwxH6PymquIZmQ3xVUd6iJMnAreiJbNfL4gdpiFpe+NUcehV2eytT9hij/zwguhTOYnOVUt+I8hhaQnw2X/kY+U2xlMtWbALPadDOtgrYWuIDdCwrKz1TLZ1EYTrWSv89spRig/w8qwdEAYSxBpsGdoc79OKtDGR1HiU+PSkzaTFmhFn0s5hJ3ankZlzqqSsH03mdeEGUSgIY4l3dQR5Ix+1BO/TBsSLRCOHHMZhxSn3vNB9evp5cTQLyYWDxS+7hVZQdWnAq0XD7yzbuDsEWshUxyc12I+5JPbjHNpjgBd9+ksjRXC0zz58VVvEeAWOKNIgIryvaGVR1wNldI5o/vvjv5RASt5zrtzegMSrW7G8un3dsbxhmtH8gqyhNX1JRVbdMOsU62SczXYakzhvyDod5jp1Vvx5MjllMHS9KI6A30y30t1LlXQPrnPCHUbnYHURaGsELI68E0hpQ/fttioAlmRpfxqkzyVQKi3gFF3QjNpEIjlX41A50+vwtLMKJem4IA9oCGXEDXQCY/aizOpPRzig+d8q4qYesvR/GFs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8208.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czdIUGw2R1E5c1NYSERZRENrT2FXdUF0NVAwaVdWdnp3RzEvWEZQTi8wZTY1?=
 =?utf-8?B?U25yN1dqM0orZGZtdnhFTE1MaDZRM0RRM2dUVG9SeUFlR0tPanA1dGVUaDBy?=
 =?utf-8?B?UnoyNGhnaTNITllraEZKOUxaR3VrclB4cFdxUlhnSXI2UTVKRjlsd2VCYTgx?=
 =?utf-8?B?ZGNtdVo0dkRNaFN6Z21xZVd0OW5aTWhKdi9yaUkxZWZ1V0RUWWN0ZHVNTk5G?=
 =?utf-8?B?MlF5L1dXOFl4UmpkMEZ2RUtUVjFqSUZFVHduWCt3WXZsSWtMdlp6SERXdUJJ?=
 =?utf-8?B?a0YwRlA2VGMwVzc5WEMyREFnTVEvTFRIZkhQUFVldGk5VDdybVVuQVc1QURq?=
 =?utf-8?B?c3dzanN1QmZVNXE0OVBzSmNHdmJvano0SXJqWXQ2Yk1nWGdjZWJxZStpUzBy?=
 =?utf-8?B?YVBqSzBvR3F4S042UFJHUWlIbzdPRGJ5VmliTWtHMTZEam95cXVvVlFmVk14?=
 =?utf-8?B?U0lIaVh6NnZ1TTFQL3RFdXVRaTh5R0c4SW1kUG04UWRZMEF4QjhNU3RzWTlV?=
 =?utf-8?B?ay9ydlFaVDVqRjVHUS9qUndvV2RZay9qbkw4VDhieC9XUE5BZllia1R3Lzhs?=
 =?utf-8?B?VHJpeFY5TEIwZXF4NWVBQVlNQldlR1RQRFhpcDRvdDhmam5jTkx3Sy9ZZndI?=
 =?utf-8?B?UXRiVlpkWmN6YTVhQXJjeks0d1RuSllJOUJBakZtdCswTyt2TXBhdXU0NVZr?=
 =?utf-8?B?QWs5b2pnWkJIMmRzbUZXZmVRZmJvdVdEb3ljek01N2Y4NUloYzdncWNvUWNW?=
 =?utf-8?B?ck9xVGV5cDdMQ2xpeWpiKzhFVFZIbzhIb002VDZFOWR5VDlteWZhOGdsanJ0?=
 =?utf-8?B?MmJROERMQWMzOUFJTkhhWmYxYlhrQi9SWEhqays0YjBWT0c0d3l0M2ZhSkRZ?=
 =?utf-8?B?dXF6SHBIdzBEY2hYWHlyeFl3S3dSc0ppNjVZTUtYYkFUNktxQWFPK1RHd2Vj?=
 =?utf-8?B?YXN5NEN2d29yOXY2N0RVSXV2WXhoTDhsL0VLQXdUUURvSmRJTm1KZmFWekpu?=
 =?utf-8?B?K1dKYTd0aGJvdjhiU1VlVHZlUDhXbWRHOEszUlBtSXJSc0VsSFA5bHVhdEtF?=
 =?utf-8?B?ZXdxRkgwYkFJc1NPMGd2NjdwRUs5Yml5S2ZKeGxuWlUyeHNtaFdmWVJVTm5z?=
 =?utf-8?B?bVI3UmJDWk9rY0xwbGR2WDQvYjN5Q3JpNktDRnpYK2p6QU5EeDRLNUpobXJa?=
 =?utf-8?B?OEkyQy85V3FEaElNTE9jY3pBUS8ra1Urak5pSGhNMkVhZ3pmN3NucVZnQk9n?=
 =?utf-8?B?TENuMEhDQzRUYkhHSGp1bW5xNS9QQmhMQ1hnaU8vcHMrL3BXSDkwT1F1Smxr?=
 =?utf-8?B?d0s3OUdLSkdnOEZGcFlTQmQydFZlUEcyWVFXa1hMcWZVdGhYN3VXL2dnSklJ?=
 =?utf-8?B?a3VsaDh6aHN1UUY2bDUxSzNXTWlMSm8wUFhLdi9Nb09KUlQvQnFoa3FoWmgr?=
 =?utf-8?B?aGJLQ2NyRmpicExKYTJYb0VDYVZ2bXd1VTBodWFnSW1jSlU4WjNqcCtrZ1VT?=
 =?utf-8?B?Y1o5clUrYkNkQjJyN3NYOGtPckJ0blhvazFLaTVoZXRpN1oyVkhLeXRneUpt?=
 =?utf-8?B?VTBxMTZwQlB6TEdERWsvdlhzZ093MkxqdWc1OThCeXc0YURhU0RMc20xMHVZ?=
 =?utf-8?B?Y01XWWJ5SHIrQmpjQVR0SjlEZHRqVExkandidHo1bEE2YXVqYkdJZ1Vwd0No?=
 =?utf-8?B?ZDdOZU90TUpDOHk2MHBGTU13bStEM1o1M1psVTFJRHJ3U1JreWdXcDdPWE1l?=
 =?utf-8?B?TGlqTVdNcjBDNVpvaFFmQnMwYmY3ZDh5SHRRVWU1SVdDVXpXVllCZXgvRjdz?=
 =?utf-8?B?a0txQjd0WFF1bWNUcnd0M3NpanprOWVJRnB6MFdhN0VTMEpJdy9YNmhHWnFT?=
 =?utf-8?B?Q2x4ZW1aMnZwSStGYmR1ZXpjUk5uNGpua1RPUERzallDRHRPUUFmS2d1V3Fy?=
 =?utf-8?B?YnVrMi82OU9CMStWUjROajAzMlFUNjVTbjQvSi9ka2I3Rmx5U1RhaEpKUTVY?=
 =?utf-8?B?aitLR3dGUDhTenR4WkpjbC9jWENUNGtGK3M2TEo4Q00xcWFzUlBURmtzenph?=
 =?utf-8?B?TmxkUmZNZk1jL2pSZkl3dml6NUN2VFVxV0xUQldacEJjN254N0tybTBkL0tq?=
 =?utf-8?B?KzduQjIzVUpyM3VXdy9wSjRuQVJBV2NxZ2k2QVMwbDlwMjhIcUJQTzcwcE5v?=
 =?utf-8?B?dWlRRWFBcUc4TzV3bi9ZdStwU2l1ZHNreUdVV0toT3NucThLMWRvMWFWWU1k?=
 =?utf-8?B?aHpVcno1M21mWEYxcHdwQVo4dWZ2cFVVWjh6a2ZubFRTVVU3MzFyRUpTc2pK?=
 =?utf-8?B?dC93RFJPdGY0dUM0cTlzQmlTL0tzM0VMK1VlQi9mb1RubUowbEtobGFRdk9m?=
 =?utf-8?Q?eQmcGblaNvdH8Jjs=3D?=
X-Exchange-RoutingPolicyChecked: AFDnMJ/y9tR5M5jq4cQ5kMBA1iKqS11wNraAwCGcQKyLqqvonhDfhFOaE2sXHa6sk0l9guGJjH/HgTDICOdqjYGvm3jiXS+u7EbvrCHtQlfSFB1lXUtAHL6QgF6sE4qEztLHWB9lwksVBxNU7GTu1VtI0fK/hLC+rrSD5tP1at5VYkOQcB/1PVn8ud7QaKWTEMMfGIZe7SgDGokIF616G5TjD0SobSpp5Se5E+PHx7amzT7JEVZlzPUt97qnxOPGsMQ9II7RyF8R8cImMfwxIV2vR5a16bq5WyubHwqV3OpW4UkYxwG6oCxoI1yKE6t1Q/p8JEfw6pVtwAV8u2Wm2A==
X-MS-Exchange-CrossTenant-Network-Message-Id: a3849d1e-455a-4e57-5c70-08df542d0a90
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8208.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:40:53.9138 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rt8VAJf2WlzvpVL6yPoooSwyN/WqPsqb9srhWxmkcZoOQilGppdaj5qvHlJ7nYayNwVYoal4AOmlR9esfTWKGL5d2hV7y+pr9yAkDnf5BP4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5174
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle Ping

On 26-11-2026 22:19, Sanjay Yadav wrote:
> Since drm_gpuvm holds a device reference, the final VM put from
> xe_ttm_bo_destroy() can drop the last device reference and run device
> teardown in a worker that teardown itself waits for: the async BO free
> worker, flushed by xe_bo_dev_fini(), or the TTM delayed delete worker,
> drained by ttm_device_fini(). The rest of xe_ttm_bo_destroy() would
> also use the freed device.
>
> Add xe_vm_put_async(), which defers the final VM put to the
> module-lifetime xe_destroy_wq, and use it in xe_ttm_bo_destroy(). As
> kref has no put-unless-last helper, it uses refcount_dec_not_one() on
> the embedded refcount. Do the parent BO and VM puts last, as once a
> reference is dropped another context may drop the last device
> reference, so the device must not be used after that.
>
> v3:
> - Defer the final VM put from BO destroy instead of holding a device
>    reference in the async BO free worker, which also covers TTM delayed
>    delete (Sashiko).
> - Drop the inline free in xe_bo_dev_fini() (Sashiko).
> - Add Fixes: c2d72717e0a9.
>
> Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
> Fixes: 0e33330f1238 ("drm/xe: Add struct xe_pt_job_ops")
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_bo.c       | 16 ++++++++++++----
>   drivers/gpu/drm/xe/xe_vm.c       | 28 ++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_vm.h       |  2 ++
>   drivers/gpu/drm/xe/xe_vm_types.h |  3 +++
>   4 files changed, 45 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 353ac1e9a9d6..687d758588a8 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -2009,6 +2009,8 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
>   {
>   	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
>   	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
> +	struct xe_bo *parent = bo->parent_obj;
> +	struct xe_vm *vm = NULL;
>   	struct xe_tile *tile;
>   	u8 id;
>   
> @@ -2030,10 +2032,7 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
>   #endif
>   
>   	if (bo->vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
> -		xe_vm_put(bo->vm);
> -
> -	if (bo->parent_obj)
> -		xe_bo_put(bo->parent_obj);
> +		vm = bo->vm;
>   
>   	mutex_lock(&xe->mem_access.vram_userfault.lock);
>   	if (!list_empty(&bo->vram_userfault_link))
> @@ -2041,6 +2040,15 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
>   	mutex_unlock(&xe->mem_access.vram_userfault.lock);
>   
>   	kfree(bo);
> +
> +	/*
> +	 * Once a reference is dropped, another context may drop the last
> +	 * device reference, so nothing may use @xe after these puts.
> +	 */
> +	if (parent)
> +		xe_bo_put(parent);
> +	if (vm)
> +		xe_vm_put_async(vm);
>   }
>   
>   static void xe_gem_object_free(struct drm_gem_object *obj)
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index dd855876f571..b5dc909521a0 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1625,6 +1625,33 @@ static const struct xe_pt_ops xelp_pt_ops = {
>   
>   static void vm_destroy_work_func(struct work_struct *w);
>   
> +static void vm_put_work_func(struct work_struct *w)
> +{
> +	struct xe_vm *vm = container_of(w, struct xe_vm, put_work);
> +
> +	xe_vm_put(vm);
> +}
> +
> +/**
> + * xe_vm_put_async() - Put a VM reference, deferring the final put
> + * @vm: The VM.
> + *
> + * The final VM put may drop the last device reference and run device
> + * teardown. Defer it to xe_destroy_wq, which device teardown doesn't wait
> + * for, for callers that teardown does wait for, like the async BO free and
> + * TTM delayed delete workers.
> + */
> +void xe_vm_put_async(struct xe_vm *vm)
> +{
> +	/*
> +	 * kref has no put-unless-last helper. Only the holder of the last
> +	 * reference queues put_work, so it can't already be pending. @vm may
> +	 * be freed once queued, so only the return value is checked.
> +	 */
> +	if (!refcount_dec_not_one(&vm->gpuvm.kref.refcount))
> +		WARN_ON(!xe_destroy_wq_queue(&vm->put_work));
> +}
> +
>   /**
>    * xe_vm_create_scratch() - Setup a scratch memory pagetable tree for the
>    * given tile and vm.
> @@ -1766,6 +1793,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>   	ttm_lru_bulk_move_init(&vm->lru_bulk_move);
>   
>   	INIT_WORK(&vm->destroy_work, vm_destroy_work_func);
> +	INIT_WORK(&vm->put_work, vm_put_work_func);
>   
>   	INIT_LIST_HEAD(&vm->preempt.exec_queues);
>   	for (id = 0; id < XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE; ++id)
> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> index b1c5f940bcc5..9aae8c3d5ce0 100644
> --- a/drivers/gpu/drm/xe/xe_vm.h
> +++ b/drivers/gpu/drm/xe/xe_vm.h
> @@ -49,6 +49,8 @@ static inline void xe_vm_put(struct xe_vm *vm)
>   	drm_gpuvm_put(&vm->gpuvm);
>   }
>   
> +void xe_vm_put_async(struct xe_vm *vm);
> +
>   int xe_vm_lock(struct xe_vm *vm, bool intr);
>   
>   void xe_vm_unlock(struct xe_vm *vm);
> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> index fb9305124679..7c2bec7aa1c1 100644
> --- a/drivers/gpu/drm/xe/xe_vm_types.h
> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> @@ -313,6 +313,9 @@ struct xe_vm {
>   	 */
>   	struct work_struct destroy_work;
>   
> +	/** @put_work: worker for the final VM put, see xe_vm_put_async() */
> +	struct work_struct put_work;
> +
>   	/**
>   	 * @rftree: range fence tree to track updates to page table structure.
>   	 * Used to implement conflict tracking between independent bind engines.
