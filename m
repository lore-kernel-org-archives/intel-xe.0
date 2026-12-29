Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E72606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 12:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JQFwQbR0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 416B710E3D3;
	Tue, 29 Dec 2026 12:00:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8826D10E3D3;
 Tue, 29 Dec 2026 12:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798545640; x=1830081640;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=A94mqihvC5BRLFg2lYDFSnIKZM0zLUcIBieULWLKMDA=;
 b=JQFwQbR0qoMwkJvOgO+0/aPKCrxca/ElBAcGAFE3CfyLvek/agLrGmls
 xuslrSHhdHG7XowOnV6MWmCrTCrHDZjdG+7aXhUQFHgGAfS4lyumVv+mr
 3Z5wRRtGXzMuCgmM/fEwVs4qNsGfjrxrTKZgftmm5k09rGqJTc/ofxupT
 /5zBImN80tib6ELsl9MF9tfyomzSrUinf93bkISIQibZp3MA/H/BK89Jq
 I/ljJnFV2xVxDQQ3IULGhxIT5SMXx8TGTmBl1/BQZiZYi3srvdzjlO5j1
 lGUfihwbVw+nHHRcDMyC4KdL276/iCEfrWX1C6tP2S1aI6DielZ7Szf4F A==;
X-CSE-ConnectionGUID: Q8Rv3EHgSYCfuyF1ivkZPw==
X-CSE-MsgGUID: 0r5znswXSwGvz7wOzS04ig==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7389396"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7389396"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:00:40 -0800
X-CSE-ConnectionGUID: seDUWqWWQ/CIFyGXa/DETg==
X-CSE-MsgGUID: RYLqqvEtRpSqeXsaHno2Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="18257630"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:00:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 04:00:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 04:00:39 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 04:00:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S6e8HBfv9m7nefy9fpBWYLQtadYgEWBjyaQw8zG/OfC3Xt68hqfEGs8C5jsetrbLlg8FVyeQM94zeB666sQv4fVvHu0ur864TkpczTlRrsmqwUiqympGbBlb01ZfGY45+GiIMSUvD9octfDMkx/c5ZtnjgvNT9Zd8h3STbjLPqwATREuTJwlv3sEyceuz9DNlaiG+D05tkpLxKGtC7ByR2aQWlMBsHZuxMNesep1ImUrreck+Iira9wl2JUC5PYDJ5+6iQm4d+yXr5u7p7kBXvtkZNkKlSi6XCJc7HHEbSoGJ7UaI8tsGyWTd3OFER/scDWrUJd1uFuP7JkZpzKyqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A94mqihvC5BRLFg2lYDFSnIKZM0zLUcIBieULWLKMDA=;
 b=IDRqs9oI6KVSPprGaDoDbU5wXzig1H9nb0TyACb7XPt/a1AnXWPKAnSquDMNB0ywGqPPtcDv+XJNctu5GPtdKWpl+JQISt6cIKisHDxNgXPcu/FUm3QEjf8hToIPlYUZDetTkBF1TiVqT00KpkAOKEe+PDj3pASZ8mrrURxj1iZ3xJ4b2QGug4xCZTSdWMGa7lmDKPlpQ9zw7syyaUAqsSmZhHK0l9mn/3XuIiIjRDShKfHD8CT6CxaPcRIpmbqZ0EOj9TkdzyLCvXrhTRnTmrl6rfgiBzOIuC4Ejl+9guAm0+wqYkniuM6S6hk7MSTLb/coj9MbiWH1Wj6/Hvpjbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by LVXPR11MB9731.namprd11.prod.outlook.com
 (2603:10b6:408:386::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 12:00:30 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 12:00:29 +0000
Message-ID: <c31d01fe-1ee8-4cd0-a6ae-05e3d03ded81@intel.com>
Date: Tue, 29 Dec 2026 17:30:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/i915/hdcp: Clear hdcp2_encrypted when disabling
 an MST stream
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261209024751.2995308-1-suraj.kandpal@intel.com>
 <20261209024751.2995308-2-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261209024751.2995308-2-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0109.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::14) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|LVXPR11MB9731:EE_
X-MS-Office365-Filtering-Correlation-Id: 91cba5f8-02ab-4861-de21-08df65a35551
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|1800799024|23010399003|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: FXOVy6C1sPXyTMuxtXsZISEcyFrr3HGyIOjdq4gxt/1W1/QpWUwkHhnzIuQHOvoLB6mahLJkjRi/x0IPXUgzRVRn2NEJsnx7eL6an//D4HpVuq9ibhMr8HqeGOVELmPpoBfujm+PIhgjhYtrVMHl3faCtFyEShQKGfWETt5kIM89jRXaMhxFsgvhpeqVPUYcDCNLZMPafBKjxeXJ9EFPh5qh/nfbZWI80QlIlMq06NBENytqA3iN+aBB76V546L0ugyRkykASjdXUoiw5pv3JyxubOHklfFVSqjUBgDIZXaGFrFQLfvRTJXvXPAqTuBKA6aI1d8bw5JR3JEPkvpNtn0rOFCu9ghlHX+Utr8i7GydvXKmruS4SKQ2TIKg62RCo7B6FQpMLHrfD52BVYEzsNbA7xFb7/ungi/PIYUCUUvvgBX3MKnaj8r3Sn4NfSTm2M5adB3p8kzaFVLkKVFGUQH1bv8wvcKMHvMrErE4bgqqKqZIMFPj+AcseBQ/r7cYgzWT2hnfkzrxVUaJJexihpfIJ54X2Jp2l4ZA2+rBJxBdcHCGAKjRN58knKQr+F4P+mMsbXtnRH8m/k4tBXi643yGADC/R1w2wWsUfmrdY3biYJevG+sldhurGZhdeMFr6o7PlnGd3jaNzUNUmtBlugpdLDM+04Th+Zx80qi1uWc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dXhXSVBNbWo3d0hWcTB2SjhnUjhCUzFTMGdnSEtRM3MvL3BhblRqNERJV3dZ?=
 =?utf-8?B?TFF1WWVlbXBORUU4UnEyaGwyTmdtenZKVGhkditMNXpJeUdtNDBSRWMraVQx?=
 =?utf-8?B?dkhITVdJckZ2WWNyYms5Sm1VeHZQSVNOZDFwWGg0UmtpVlVmKzVka1EwcE5p?=
 =?utf-8?B?dHB0bnR0T05SMTVpRWN4ZlRhMjdpVXpsY29DZnNERTQ3b0g5V1NzUWhsY0pi?=
 =?utf-8?B?am1ZQkQ0Kzg2clhKWFpINllSMG42WlV5YXJJeE1TVVRlR2xhRzFVa3AzdmxH?=
 =?utf-8?B?UGlLNXJvcjcxaDZOVGdNMFJOSmFsSXlVM0k2dkwrNmoxVWU0T25SbGFWTnc5?=
 =?utf-8?B?ZUJ4bFd2SXRvcng0dzB6TTFpd1RpNzU0NE9sdUM0Q0Z5OWFxRmpQemtWTGpF?=
 =?utf-8?B?RE83TGRKVm9TSEx5S3Fsc05KMzEwa2RYSWpMeFU5KzZVQ2pQY3U3MTNzc0li?=
 =?utf-8?B?TTMxaWhuZnBRZUswdUM5WWJoZi83WDdJQVdnLzYyWUp3dWxOOXMzazZqN01m?=
 =?utf-8?B?dmpaTFgzakwrRlFidkFsc2d4blp5eU50anpYTXlTa2k5cVlBaGIwVmpKMDI0?=
 =?utf-8?B?NGNHbTBTdUlyQTQ3TmlJZFlqZWFXTy9oMzEwQTNQUzBFRnMvU2xUS2srYVY2?=
 =?utf-8?B?M0JBMkpjSnpUdGdsT2RabFFpZzFrRW13UENPOVFNaEUwaTVqOVIwUFFOZDR2?=
 =?utf-8?B?VzYwSFZrOVNjT1VGQW1NdXMxaXFvenYxS2ZQL3R2b3hSYWRVZ0hOZXZKZ2tP?=
 =?utf-8?B?OExBZUJ6WHRvc2lRbDgyNkhkRTN3MlNZOEo0RXlySUdoN1kybXpnbk1qQXNS?=
 =?utf-8?B?QW1xWDN5VlhKUkdVK3AyRGZaZmFTUS9LZWh0bFBWNzNEbmVRbWZNSFZzRThE?=
 =?utf-8?B?d1kvRlE1Uk1zNkJmUGM5UmczRnAzRTFaNE1zWWNRUlVneVVZTE9TQU4wZVRh?=
 =?utf-8?B?T21YSkU4VVlXVEJDOHY5ZDFQWUJWSXhpb1FNTnBXSUkzK3NMMm5PRHJHZWxQ?=
 =?utf-8?B?SHREb05UWTV0ekxTeXRGY3Vtem1CRTVhRDRPeWZraWc4ZUpULzR1R1JPSTJ2?=
 =?utf-8?B?RUkxSHhxS1dNSkkyanpvTzFaWkFqb0prOVo3ZklVT1NNUU41R2pyNjBmOFhM?=
 =?utf-8?B?UVJZK2VqWkY0cnd4eWVCVzVqRnFiMzk0b1lnYSt5KzI1R3E2akIrbHpBU2Rs?=
 =?utf-8?B?WUttK2ZCOEcrS294eDJFZGpzZ1RhVWYyY2YwUHpJSFJPVU1LVzJzZW1jUWdx?=
 =?utf-8?B?cGZEeWhKc044d0ovQVlpTms3Ly8vZzVjRDVqbCtERkx0NTV2SndWWUxmZ09a?=
 =?utf-8?B?YUVXOHNraFMrKzFLZ0ZXeE02amxVenQwYVBrdXZWZWFlTWw0bXJhWkUxSUV5?=
 =?utf-8?B?andNN0ZwZUtEVlZtRnF3NE5lTGppUWVjd0ZUaHVyZXo1TDdDSnRBVmk5RUZq?=
 =?utf-8?B?a3V6TG1oVmNybThJdEI2YkpCYVdvUDN1RHVORUZ6L0x1cWRqSW00SHpHOEIz?=
 =?utf-8?B?dmdQMnBYN0JueENzM0lpT1FuSFk3QXF6aXNXeXl2dkRReDFwbE00YldmcG5R?=
 =?utf-8?B?Y2xYUUtsRWt3SDg2dXRoUGh5VkNGdEdPcXM2REVQTXBIaEZZRXY3amtCancx?=
 =?utf-8?B?Tm1RQzV1OW9ES3BiSFhpZHNpd0REQUlIKzUyRTkvSWhYVk04VzZESnhEcjFB?=
 =?utf-8?B?WTZ4d3p6ZHRadllCUGZxeVJrZGdoRGVsWlpCZitMblNMdHY2S1BOL05Rd0Iw?=
 =?utf-8?B?YmhJV1FMVE8zdEhlQVdUbkZIY0pVRkRkdWQ1azY5QmVvcEh6ZVVrVU9NU2Jz?=
 =?utf-8?B?WEx4azJaa2FWL2wrVUM3QnBRUGc2aEplV0dYY2FhMkdtQTNFRjZlODhlWWJX?=
 =?utf-8?B?eGtZMGdyMWhublQwRExxT285N1FqSXhadWVIc1BxenhVSjFROXg0UjMva1k3?=
 =?utf-8?B?cHhyd1V0Ni95S3hXeWRLUVNJbHU2a3p3cVBHbFJPbnhQMVZ0YTVEb05lMlBB?=
 =?utf-8?B?ZFZnR1RFd3JOd1htSS8wbHNzVlFwSkFGNmZxdHNzc3RheGxwZ2dmN0NjRXA5?=
 =?utf-8?B?T1IwNm1lZHIrKyt2YlN6T0N6VUNXdXRwMGZiQWJlZ3NDaWozS1Q1MW82djNy?=
 =?utf-8?B?c1hMV1FBTW95ekt4SVBES1R0OGxEM01CSWRVU094djJTQlJBMkhnbi9YTTB5?=
 =?utf-8?B?NGNCSURJTzZodHkzSkVZc0F0RE5nMGt0U0VqR3JZRzZyKzg2azVaVS9hNkdB?=
 =?utf-8?B?dWlnUEFUbU9zTDc5UkxXWE9NRzVnbHVyTVdSUUxzVUxlb3NsL21vbkFHdHFz?=
 =?utf-8?B?dDRqRk9lVmR5R2xOdHhxZ3pOWkpuMzVWWE1XYW9SeTNYNmgvVnN1L1BLWFNu?=
 =?utf-8?Q?PAG1t6ASmHIkU8kg=3D?=
X-Exchange-RoutingPolicyChecked: PZDpv8jsgx6AITggvhlXsLtiuiGpHf1mCwF5lfVqwUZqvHsIpzTYrURAM0QOFYQqUt26dEWLSDpTWfag6HKAdv5/boQUism0YGLHkTdwES4hztw86SR04ha+1+7EV8iiDLzYkTMo8Zhhy9JraCOcBI2RaftvUhWuzIowrdlCqTGe3ggthWPwIFfa1Y5c9Ds1TcqU93PaagqkBTeaCLBW+EBm7tfJCwoYtvxjBGgqGv53dAM6Cjc/5NYiGSJ7FMVLqunMicxawy0GZ+4pInZPQ9+dDO/6DP9WYYyL4SXCM+xFVR7g3wIlBuoKk8HWYUUwfwAkDUSczuL/cuORacjADw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 91cba5f8-02ab-4861-de21-08df65a35551
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 12:00:29.8421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +9E+zG7q/92gHjEhkch7aiI8tcZbBTq3h6kUn9crLwI9jzY3QBwPrwMaKyu39JLnTsAoX4bB3hgvfl78APqJPvrG9R0imlt6p8A7X8+e8SE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9731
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 8:17 AM, Suraj Kandpal wrote:
> When HDCP 2.2 is disabled on one MST stream while other streams on the
> same port are still encrypted, _intel_hdcp2_disable() only turns off
> stream encryption and returns early, keeping the port authenticated.
> That early return also skips clearing connector->hdcp.hdcp2_encrypted,
> so the connector still looks encrypted after its stream encryption is
> gone.
> If that connector later performs a fresh port authentication,
> hdcp2_authentication_key_exchange() resets seq_num_v to 0 and the
> repeater sends its first RepeaterAuth_Send_ReceiverID_List with
> seq_num_v = 0. With the stale flag set,
> hdcp2_authenticate_repeater_topology() treats this as a seq_num_v
> repeat and every attempt fails. Type 0 content then falls back to
> HDCP 1.4, but Type 1 content has no fallback and HDCP cannot be
> enabled.
> Clear hdcp2_encrypted on the early-return path as well.
>
> Fixes: 899c8762f981 ("drm/i915/hdcp: Configure HDCP2.2 MST steram encryption status")
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_hdcp.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
> index 1eb740243bba..7aa4f424d542 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -2136,8 +2136,16 @@ _intel_hdcp2_disable(struct intel_connector *connector, bool hdcp2_link_recovery
>   		drm_dbg_kms(display->drm, "HDCP 2.2 transcoder: %s stream encryption disabled\n",
>   			    transcoder_name(hdcp->stream_transcoder));
>   
> -		if (dig_port->hdcp.num_streams > 0 && !hdcp2_link_recovery)
> +		/*
> +		 * Other streams still keep the port authenticated, but this
> +		 * connector's stream is no longer encrypted. Clear the flag so
> +		 * a later port authentication from this connector doesn't treat
> +		 * the repeater's fresh seq_num_v = 0 as a repeat.
> +		 */
> +		if (dig_port->hdcp.num_streams > 0 && !hdcp2_link_recovery) {
> +			connector->hdcp.hdcp2_encrypted = false;
>   			return 0;
> +		}
>   	}
>   
>   	ret = hdcp2_disable_encryption(connector);
