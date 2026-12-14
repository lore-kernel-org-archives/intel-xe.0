Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17797606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kbodenat
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D39C310F69C;
	Mon, 14 Dec 2026 14:28:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADCBB10F69C;
 Mon, 14 Dec 2026 14:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797258496; x=1828794496;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Zx36U0WdcKU0X9YNj7w4N/LeYGfyu20w6lR2KEWkhg8=;
 b=kbodenatJQtFjTugvy6anz+FepV0iNxOTpAgrZ0gD5byklXeCu820FG+
 3qfe7JxX3p5i9I8D/OSVbvL62ZcDmtR+KnMpl0VdwqjFZYZ2nOwsUFosB
 qUGRMyCzyvLj5A6Gxk5E5k2wRvlCJXmiLTPRr0s7mHY9IVK5fA5rvga1E
 BQhJmf2PRtMcn88GMo84eC472yp9mjSMhOA4eGw793fR5MtVjisCQr+zs
 Hp4etBFZkPl6CHkIckCEnr847kQbyBAjpvFW3Y2Wj6ZfbkCV664UMnV2R
 TYAO7CitikBLePMKYirZc4iKqu7T2kZJY+ZJGAI8Q6st2xkWS6AI49ES7 g==;
X-CSE-ConnectionGUID: 1GYHeyzzRwiWJDKF45yIgA==
X-CSE-MsgGUID: mUYJg2p7SpW8qZ6wtEtGzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6163063"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6163063"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:28:16 -0800
X-CSE-ConnectionGUID: ylk0DmKURcqWjL9eH0GQiQ==
X-CSE-MsgGUID: kTcmnTB2QtmtIeNTXRqGHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16684664"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:28:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:28:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:28:14 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.43) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:28:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sk2bTkDENRzhv6WjdvTqMh/vLoboJabcJVwrT+SAEr/ze9BDjJL5C84L2abstYrSLEUrdtTvmHtwGDVaNJUSyiZb99RyX0JYvHrdg5WoEMvZhKISp6Lscz1WibscwyaUsoVsxL2ve0O0kOXc5yARLIKygrY50N47v6oAimGIrY1nNU2vZdeTlt3MfoH6RHtZ+VCycQ/X5Jfg3yBWMOPChbCLERPBIt8V7R37Og+CTcBpFCAqHWI25CW/ATQh/EAtjbxekfTAPYzFdxY7ylqAZGB0Fld+WfoXWIxx4C/c/9SCIWGob1PL5O6F9ydwTw6yFLfc34INrX8KqnMHTPFdDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zx36U0WdcKU0X9YNj7w4N/LeYGfyu20w6lR2KEWkhg8=;
 b=Gdl1ofuADxGd2kRpFXUT73hyjgMEbA1F2HodbjgnpI/+iTN7eHOUsTmI8uRo9LbTYZX4mUZkKv5eKi+QxRamm/Pspib8/I6jQPreEebRFzT+qxLPw8zwZqkLcO3n69HO5XfT3STe88AVdlUu4/OHWJCQkEA8lzN2ug4K7NaJrBvQMPG8pu0cGO3LmdnYL1KyF2gdoOyJ7kEfEKYqR8XKHSaWvGRV4qY7wHMJN3RBMQSryFTRNpbRp/m1fkk5mUAPfKzuV4jhvOpy05tsrWi0EWNEOexWegWuOz7+gBQOfXq08AHvkxeJZlPYVC2kGQQPTzbTtndRPY5HFv+IWYTk2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CH3PR11MB838679.namprd11.prod.outlook.com
 (2603:10b6:610:367::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:28:07 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:28:07 +0000
Message-ID: <5db630ff-2fa4-4101-a563-65a512f8d5bb@intel.com>
Date: Mon, 14 Dec 2026 19:57:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline
 programming when unchanged
To: Gil Dekel <gildekel@google.com>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>
CC: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Vidya Srinivas <vidya.srinivas@intel.com>, "Khaled
 Almahallawy" <khaled.almahallawy@intel.com>, Sasha McIntosh
 <sashamcintosh@google.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
 <20261210204953.1272411-1-gildekel@google.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210204953.1272411-1-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0019.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::13) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CH3PR11MB838679:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e19636d-04f1-496a-3d9a-08df59ee78ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|261026140227099003|10067099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: blvFzkZm/nea7PO54+EDkPZB4904GS2P2zopOBDZznLwztcvgDD1ErVccCpipiNnWjlsE2vjq2ZxXl4e1RBhfze5yyUQGhfsgCbODhbPWHuvldl+4sSBjA+uVUPBRxnP3wkSR0VbG47S/RYIkBsDG+vp7hNoC1zLeCUedzjquY+HRCYQAaRxqZFNG8qveV9dbOh6kkOM5QuXxpogpL/XUOmPyT9CHl5Qq8GKRKFhC1LOKM8PQjdCdPqMLvWH0x8kP1NZURyiS0OkZb6LwfrqapwUXpQPxrP3dHGFJmFskkt4fc37HgOmV+knPLv8CF5EYyaIx7rnCdz436csXPkKlaz+S2OjsOSr3W82hT8seVuaaZ4sjgFhP+Bw2MSvJv8Ythjs/Hsj6z1yYWKiz0mixrF5257KBKDp7KEnPS8U2o7ZgWzzzW86wk6TwOBHqplPUcEaSxHTJUUeoN64m7bc+PMMK9CS1go8rAGoO+uF71kTQrqmz6/C6QBsvFwPkUfoI9alTTB1dE7GUY1dKl2pDrKce5MT5TTMxFqqK2rA6UvVylDit/d/N1qbD0sQi/xMALdzCxu0vBN7BF922eI1xmheXschSWM0zD6+VEzVZ2ODtr1AB5BkcrVdnmr0sBTK
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261026140227099003)(10067099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dXhsM0pOYmhKU1BDb2pxQm91aHpPSWZDOTVscElzTjFMelN4Z3RUWHNqSS9u?=
 =?utf-8?B?V1ljWFE2RXNxOTFDRDVMSVJmcDM0SGg3Qlh2SWM2ZkNFMWlpd20xRGM1am1v?=
 =?utf-8?B?UmI0MFVDK0VhMHJjUlZ0Mm54SE1oejlQbDZqeC9GcFN3azJRSUZBdU1pd2ZI?=
 =?utf-8?B?cnFHNGh3bEFWNFFxeW5sWGZLZHhhZzZqQUZqcHIwRmxhN0FEdWZEQjI1a1Ez?=
 =?utf-8?B?NHNMMHpHdGlRT3NCVFFvMER2cEJnekxKaVdJSkdXbFZXbkpyWHZVbnRDempC?=
 =?utf-8?B?R0p5UVdZUmkwYnByaitzZkRTT1I5a1FtZTYxQmdDK2RNVlc3bE16TkVJdU9s?=
 =?utf-8?B?LzZ5aTNVdGgrYksydTdyQzdGVFR5M1c5bGhNd3JwZ0syTUdWdCtVVnc5QjRi?=
 =?utf-8?B?UE5GRmVmaXQrRzJLNlBNNDJYSjBvSGNoek5wL3k4LzhQVVhSOXpuYktrSnUx?=
 =?utf-8?B?SmYrbkQrVmhvem9aelhYZ2h3T2JmMGtDbDhDNGpndzJIUVgvalNmMUZNY1BP?=
 =?utf-8?B?VHhSaVltUHpYV3FlaGYxVS9hWHdCMVpDUElYWC9XNEROejlpcGxUUWVWckxr?=
 =?utf-8?B?NkFiLzduRU8vSXFHTEdWcUt6YUo1N21jUFV2OTVCRnJVS3RVam5Yc1Azb1NL?=
 =?utf-8?B?eW5qeEpWdHBrVHJqYUZRVXFDMG55Tm81aE1MeFpMYjZkT3NGdUszZjVmNXk2?=
 =?utf-8?B?NG9wMkgyN3pCYXU0dUdoQ1pZMGVWcmNKbU1VYm01SGp0aTNzRHhFclVVNVgy?=
 =?utf-8?B?ZzNCNEZDSzlDZUFJb2YrcmFpMU1LRVEzRGZWYTFXYmxrZGpYTzk2S1pIcm1U?=
 =?utf-8?B?SVA5UGgrcWJadjVLNWFOZGp6NE5oUFUvbHoydkFpdUdIdlhyQncwNlFRZ2ZU?=
 =?utf-8?B?T0NqT3N0SHJRVExQSmhHb3o0SThiNFplc3ZsRXFnVmQxakVoc2tMUUxkNUFT?=
 =?utf-8?B?Y1R0UUxISndXdHpZa1pDNHlucHJaRThBck1OUEdPM0JzcTVybFQwcHduaWtU?=
 =?utf-8?B?SWkrck9GRWtzZUg0dGY1U3N6RXFLYXBEUTdOV0QrdXRuV0JYTDJOSFFLN2dL?=
 =?utf-8?B?cWk0Q2plVStjKzlzWDVsVVNSR2gyS0ovRjg0ZjVIMzFFa3hRWXNPakhvbjRG?=
 =?utf-8?B?cGhxL3FrcC91WFhLbGpHci92NTdmRmFvbEx4N0FxNWs2bE9ORDl1bHdPN2JP?=
 =?utf-8?B?VzB0Nk9WdVo2OU01SEZHY2NmVWd1WFY3dkw0a2ZlK3FhVERRRW03Y0MzVjJ1?=
 =?utf-8?B?MExSTVBKbk9RQ2xlY2s2Y2RoemRUcnJWV1FiazVYWWZxcjBPb0d4QXZ3N3hC?=
 =?utf-8?B?WEJtd2dpNVdtOTZDWHZxOE1RZDdiTU4vL2pkbFRyVzVTbldBN1BXYzhtQm9O?=
 =?utf-8?B?Rm00TUxmZEpISFUzQ1F1YnAyWGtxRDJ5MXQ4OTA1b21xNThDREwvbzNveFgx?=
 =?utf-8?B?NDlqNkRFQVdRYk1HSXhnUzBpMlQ3K1NBOE5oYm9DVDh6cWR5Y2xrSjJvYTVu?=
 =?utf-8?B?MEVIOWxXNGtXNkdEUHNOSk41OWRUQ0JsSm1uM2NkVmVrNEpLRnB6Tkpmai9W?=
 =?utf-8?B?eTQvV2NtODFlQ0FPUWZVZm5ja1ZxR3FOb01PSzh5QkFsSDN6Y3J2aGJ0ZDdq?=
 =?utf-8?B?OWFhZGVNamtpdWltYXJ2NDdvQ1dKdjg3SUhiVjdzNmYzMEYrYS94MGpJS3cv?=
 =?utf-8?B?UXh5VVpjMU5Gb2YwU3ZtME9Ja1hMS2NOT0J0clNZbWZLMVlKaXZFcVVQUCtE?=
 =?utf-8?B?SitJSW5ta1BQWWlUWXE4QWNaWExRTTIrVXVySUx5SEpEcTZZKzdYSE93cDcr?=
 =?utf-8?B?dEpLOWY0U2dINHh4ZnhXZUJDQ2drd1F3N2QwMlNZcExtSUxPS1N4SVlzcEpG?=
 =?utf-8?B?aGFQMTdQL09uRlRqNnpuQmFGVzRRSmRLakduQ3g4b29RQWtyYVZGZTd6QzZu?=
 =?utf-8?B?S3ptRDgySCt6S1kxWVdRV3BlMXdXNkhqL3dKRWlrSDVRdGRGVEFPYWlBMm5l?=
 =?utf-8?B?VTZwS0wvV3Q3YzdydS9hQkpQZ0U5T3ZkQkt0Q09vMW9jalhBdkZ4eHAySVBo?=
 =?utf-8?B?b1JjSTExajJKeW5PbW0yUktQQ1FGVG1GaG5mK294VnExOVFOY1NkZ2NjZkNQ?=
 =?utf-8?B?RWp6N3hoMWJKSGJLeFBWMENCMUVCN1RoZnBmRGpsaFhrU3NId1NPVFRQanVr?=
 =?utf-8?B?anpIaFlNbXNKS3I1ckN0MUVkNVFOM2pIbldvd0pHeVFKTVNPYU45eUpNbEJy?=
 =?utf-8?B?dkdTUU5mU1Z5N3VjQWlIYlpTMnJTMmpUU1VVdTJ0d2RPazBUR2l1YklHRk54?=
 =?utf-8?B?RVFGUnJVWDZaVnBXN0w0aklYN3FJZTdqZU5ob2VRajlseUpJb0FuRUVISENy?=
 =?utf-8?Q?J6rQzrSWSkHk4xgg=3D?=
X-Exchange-RoutingPolicyChecked: ClJNnvb6UcMDGQZ4OcigOYypPtU11kg0hC6rzuu6gH7/76RWy6fPsCOdwtWFUZh3ER7tV5ZlE9l4qU7agMxXoTw/+7t6cVlniR8EWOyfaXikQMwtcX9zOEF/5hbXdr3MvN5g6RWAgk8rZJAxQ1x26H8IqwGr9Z8Hi8XND1iPcYM9sVMuBtBsaqCSc8WUHKnlFEzj/CW1iqMbCUjzzCkxU13zbnHu2rHLtXpsdm0V3Rquw/cRvUIJX4QCbAr/1Rdf+VDzeeZ0r8j8vFjeJx0S7he0+YVCR9CTsxaA4D1U9O8MtyIgh2Gq+6P/xy//YYiMB0FBXN2Hx7lF5v6eDoEPEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e19636d-04f1-496a-3d9a-08df59ee78ab
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:28:07.4808 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qFU9gB8OeDQhlme7wxJiB3FZ7rkBiPL7OiSE1+AkDD9vYIuxCc4NscfMzbbX+pjcvgTboWy4uBGL9GNv0diOj78fSPRRkjgvcU7zXzMMSS8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB838679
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
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 2:19 AM, Gil Dekel wrote:
> Hi Chaitanya,
> 
>> The 3D LUT control register is still written on every update,
>> only the table writes are skipped.
> 
> Unrelated to the gating itself, but worth checking while testing 3D LUT
> on Nova Lake: icl_plane_update_arm() calls
> intel_color_plane_commit_arm() for every universal plane, which writes
> LUT_3D_CTL(pipe) with enable = !!plane_state->hw.lut_3d without
> checking whether that plane owns the 3D LUT colorop. If an overlay is
> armed after the primary (or in an overlay-only commit), it looks like
> it would write 0 and disable the primary's 3D LUT. Worth testing with
> two active planes.
> 

This should be covered by the 3DLUT fixes series.

https://lore.kernel.org/intel-gfx/20261209080642.370926-1-chaitanya.kumar.borah@intel.com/

>> @@ -1580,7 +1580,9 @@ icl_plane_update_noarm(struct intel_dsb *dsb,
>>   	plane_color_ctl = plane_state->color_ctl |
>>   		glk_plane_color_ctl_crtc(crtc_state);
>>   
>> -	intel_color_plane_program_pipeline(dsb, plane_state);
>> +	if (plane_state->uapi.color_mgmt_changed ||
>> +	    intel_crtc_needs_modeset(crtc_state))
>> +		intel_color_plane_program_pipeline(dsb, plane_state);
> 
> Hold off on adding intel_crtc_needs_fastset(crtc_state) here as
> suggested by the bot reply. On runtime fastsets (such as seamless
> refresh-rate switches), commits run via CPU MMIO outside vblank
> evasion, and rewriting plane LUTs during those transitions caused
> visible flashing downstream. Handling inherited firmware state via
> old_crtc_state->inherited in patch 6/8 covers the fastset-resume case
> without regressing runtime fastsets.
> 
> Also, as noted on patch 1/8, folding 1/8 into (or right after) this
> patch avoids the DSB overflow window on unchanged 3D LUT planes.
> 
> Assisted-by: Gemini, Claude

