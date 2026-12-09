Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDF4606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 04:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j2wYKj7/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCE0D10E1C5;
	Wed,  9 Dec 2026 04:35:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C98E610E1C5;
 Wed,  9 Dec 2026 04:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796790915; x=1828326915;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=sbaygiqb7omtDAK1x3Te891jHG7RvPo7vsNxpqP/O8s=;
 b=j2wYKj7/7AqBFaT05uCOCHRfkuWvLSd8JA1IAs9Gom/9kB/hv5zqL67c
 kjgogNTcHBw57fhneDdE6cV/jikb4Q5K9rdeAhyyUwyRyhGKH0ySCYoaJ
 fx3z7XlWjZuBzXH54ZFQRGmF2c5dvcXL+k/D61SHHNiCE8iRu4bR588jX
 HuODwbnEnNs89w5nJceFAlS5T+zTw8rRbRfpwu09SC1+3scTwN+tNWh2A
 cPqa+ZynKZWD/ola2CHjbVuvDaoEX9hCR5karj5fVkt1yc9gYnl7qwWnL
 JbC50AxckfiMji9hCkExsx+BeAd+1sjSVTh+B4tcO6ZLNZoQ8+vO+mBPi g==;
X-CSE-ConnectionGUID: eOozG/C1Ta+VikuMFj83oQ==
X-CSE-MsgGUID: ppK2O7ImSNyxTHfPuXhBPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5733243"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5733243"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 20:35:14 -0800
X-CSE-ConnectionGUID: Jl4X4SRVTXuREQIZ53UiHg==
X-CSE-MsgGUID: vQifFTiZSkCnb4nN5N9rNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15309961"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 20:35:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 20:35:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 20:35:14 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.12) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 20:35:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SR2H+B33nRLi8L8RViBqBsDWXGBAeVqNKBagvO7sKBLJkgcknQ0etTiSbg/YWOTzb94yrNBxepNim94n8fM0+2puzmsgSS4AbA0LEpoiVhGFYMMb2EZURav1C9XEx5hpKvGrsyXoMdhfHzmpMA+CJHtC+QENk4RljeYhE+MeCM3XdPvl2qzCW0WmTrDvQpQWRNx6Ufqj1VdW2/ykywUMisrtpcdg6KnVXUAYSzy+NNm1p1SKIXZsP668TDd0F6NN3DNDiYn59sGLxQlduls/r47DrdXrlGGx23m6uFBY28MVRucNcZm+W6W+Nx2jwHT5qkdlJMBzqiJpbDFcufD30w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sbaygiqb7omtDAK1x3Te891jHG7RvPo7vsNxpqP/O8s=;
 b=hqHQ2tof1x6bp2eON2Igf9DxJDScWg+koiG+RbwX/ziPbuDqZSed2hEtQ5U2rVgp1AHHz9+qDTbqPU9AwRN6UNQCRyUtabkTc+5VUf3KW3jM9XAtLEmKpZXviWGti6ImNQEXtNJ2dvRo8naLc4RrYPnBPTmKTHf0zUZLqYajxE1zspVtrb3/gkWjsBZoRJZ9oQnwS6e6vWNQXKfWLxfiRUNx0paWyoT5bbb/e7nBjBHt+QOArxQRPwg2auIiYTAeO0QQd5+sTRlVErL46H0M9/Cb0Geg4d1Gf9qjEnxRy2L2eD27bvVV1GKQNzEI1ZJxpuBy2vzXWd1q33qnFi2GLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH0PR11MB7524.namprd11.prod.outlook.com
 (2603:10b6:510:281::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 04:35:11 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 04:35:11 +0000
Message-ID: <bc762e46-3f62-424e-8102-4e63d0192ce5@intel.com>
Date: Wed, 9 Dec 2026 10:05:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/17] drm/i915/ddi: Program pipelock in
 TRANS_DDI_FUNC_CTL2
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-5-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261209025429.2998691-5-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0277.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::17) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH0PR11MB7524:EE_
X-MS-Office365-Filtering-Correlation-Id: 09c78581-4e9a-453b-3b02-08df55adcf92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021123027099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|10067099003|261009223027099003|5023799004|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: DlFY2R3jcnL2YbedsAyFd0weVJtQrKGWjoJK8uDJHRFKM8TW4/7V3NkjzsE9/03+rh14wkTLjWyIOAOOhudNIeZ8CNK7N3JYfCnMCBctyPag+IRCFSrwDiLUOKeh8VIZtoBvtmnam66wtg1eGAgnOmmgPiYb9I8cCN6CWk9UgDntIv6e+Spuy4vNy6MINXQNKIpXymeI9lhdnw0+MQRPWCksuRsx2StMHeSthEOYouHL7gfH5gO0zHZh2w2R/egzfZHLanAFIQdpy2cgx5swbt84iL9FkCngzpcTw49RBMDLQzxcADNTHkTOwSdIaK7K8rgmnRaiCwemQG5CGkFSNuR3oq0y50+1TiPMgcECL1sjdnbTIxaoDbdHDBx4B14qQg5RO7c3buIG9Tidz4beL1cvr3tUI2CwRfa+rO8EgfAdpG9xO86BiHRI82UHCas718ZjRMqX6vRzZVTt92aLkc3+EkYb5yVwX1XfXp6FMS77bqh8g8x5wN9RovMXfq2hHAPHOKASDYZqW81o8J/k2Crm89P2xvIBcWSZPgisgXjxmxuPW5jXX58zqJqIKqLFmVU8PjoYUD19YOtd5B8HLjx5+agL+SIDAH9DIAunnPgKWkfz3GTtahb4P8web74UfAkI+VgwDREu2v5g5Ytv84T5TIgOeHClInyEO6neHa4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N1ltOEdlMjh2QkQxUS9xWlAvN2hDTHEvYmZsZ2Z3Z1l1KytoL1FIcUFSckZ2?=
 =?utf-8?B?N0VrbUtYOVg0M21KQ2hnSTdLWkc5ZTNoRlZRd0ZHdlM0d0RQbjQ5cDBpMG03?=
 =?utf-8?B?dHhFSWFJUUIzMUhlc09LV1J6TXExRVBpeFhBdlJqbjVyMkZrd3FSLytyQ0pI?=
 =?utf-8?B?YjBBd3BSY0VDUzk3QXJRM2ExZ2JBZnc5OWpsb1E5cFpmVUtacXFMSnZnUExx?=
 =?utf-8?B?NEh1aisxT2NsQ2dlbFRxRlQ0cG9uMlErTnNmLzV0dFkyQU5kRVY4WlNDendn?=
 =?utf-8?B?eVNHSWlwYkpNRzhMNExtL29ZaFNhanN3MTdHMS9GV2dnNm9CSGo0NGN0U0tQ?=
 =?utf-8?B?VGxtNzBZN0l0cVhwSEJvZ1I1cXhIekpzamlKOXF4SHREQW1WSS92UG05cDFa?=
 =?utf-8?B?VnJINjIzaHNFanBvMk1ReThKTC9hVzVyUllOYy84Vzg0dUxBQlZ5bWw3Q2VO?=
 =?utf-8?B?dXpIZ1N5NTdld2IyL1VlMWM4VWJnSTVGbWFna2lGbUJzRXMrMDZDeDh0a1Ri?=
 =?utf-8?B?T2ppZFNUZGVmOVJWZXQ0bEdMSWdoWHI2WWZUZDBua0JqSG9nZHl6ZG0zbC9Y?=
 =?utf-8?B?Syt0bHNwSTZCcGZjdU5ZRkNtWnlVclpPakdGM3BOV3JSUmRSMFRXK25MSmY5?=
 =?utf-8?B?blJOMi85QVpDUWplMnB6UEdmRGVUblpaQTczSWhsMnN6aXdLNXZsL0xnYTRw?=
 =?utf-8?B?dzA2d1BvakkxbTNLRDJjN2tnUTNCdnQwK2FSaGZPMGVBT2xodkNnRzZoWVYy?=
 =?utf-8?B?TGc3QjFTanVnUjBpcG16bVVjNEYvV2d3YTd1aFM1TzE0eWRqaUJBZmZXTXkv?=
 =?utf-8?B?LzFET1h1cFVxNUsvTVR6Uk0zUXp1MkpCcDIvY1RjOEdvR2huck5STnlnVHpq?=
 =?utf-8?B?aTc3bDExVFo2NVd3UnRKb2J2VWlSTkd0ZE9WNTJpbVNaSGdiQ0NpcElBUEtQ?=
 =?utf-8?B?Y1ErMDMzUjNoaVBxSzNEUlYwK01xbHZPMHhKdERJYk5UNm5zdWpmSGtNRkYr?=
 =?utf-8?B?OWhPQjhnME1VcUZaTyt0RDZKSFpqdHk5ZGxud0ZYUEp0ZE1COXJyYTRnRjZp?=
 =?utf-8?B?dURkNnBRTHR6dEVPcE1jbVJrdW5xVzhxeGE4ZnJpVUJyeDlSWVMzRFN6MXJQ?=
 =?utf-8?B?Uk80RjM1TnVqK2R6SEw5RVVoVjJvL2FZbUxvNVV4bzRpUlliOTRDc2NPSWd5?=
 =?utf-8?B?S2ZJbk4xVFhubFBqQndUMXl0QlJKRG9Fc0hyK1lWK3NDQXh5ajVYeENTcE9Y?=
 =?utf-8?B?bzM5ZTZhczdxeTdrWEJxM1U4NU13ZmV0K3VkRFVwME1QZXJrdDRTeTd2OEVh?=
 =?utf-8?B?ZXM4TFlsVGExQlQrOUxUTGsrRFlJVm14T0pFOUlCak1US3BkcFhpa0V4QVVx?=
 =?utf-8?B?N1lhZGFmS1ltUDQ1ZW1VUExzbndtdUwvUzJtY04xUmpzeEs5ejNtQ2xKZnBD?=
 =?utf-8?B?bEtPc3l3WERuTEl5R2ZPajduL2IrR1dkbkNSRDJONWFNMjREQkxNMmVRMFRx?=
 =?utf-8?B?MlBNYmpqeVUwbmZoYWE3RmI1OGswS1dJeFJWYTBCQldFYjdTU0NQdWR4SVow?=
 =?utf-8?B?OFZySzJYZ3FWelZEVGtzSXluOHdsbytONjNQcFBGU0ZsWUlFdk5PdE0zdjBE?=
 =?utf-8?B?K1VmWXhGYnZUWTVoTUcyTnNKUWVrYVg5ZWR2OXdjOTRpa1NBUjNabGpLSkEy?=
 =?utf-8?B?NEc0UDJ4SFFtQWpTSmJkYlpDb2RtRzJVMWN5NTkwUk5IaWcwcE9vYmx2YXVB?=
 =?utf-8?B?QkRRL0o3TGhDYTFEcjJob0ozSDVKRTNsd0c4THJiUlIva29qOWR2ZFgzbU80?=
 =?utf-8?B?aVBKaHFuemJNSVhnQkJxc1JwZmowdWdnNW1TemdCN0V5TTJtNUxKcXJTRTlN?=
 =?utf-8?B?NGNMTExwL0tEeUg5b3AxKzVVMnFjMldSa1kyYjRDeEs0R0xpSkFvaEErY0Zi?=
 =?utf-8?B?ZGxkUWl3SFk2QXdGQ2gvL1lRSlhPZVd2SVlVYjd2M3Q2RHBtejNmWkVrUHIy?=
 =?utf-8?B?Z3JyQy9CRW1tSDZyUndYQjJuKzIwYmVnYmhXeGhyU2QyTWZUWDFvOHFXcnU5?=
 =?utf-8?B?aVFmTTNZZkhDUy9uRWRPVm1ySGprUlVudk8rM25xVHRNdTFKN3NBS1E3bHJ4?=
 =?utf-8?B?M0haK01WK0tOTis2TjNrSjAvblpDRm1QYlBZL1IwdFJIUDhEUGg3U2tOaHhX?=
 =?utf-8?B?ZUFFRW5RNll4cDBsdmsxTkRrTVBDRVRmbUp5TXZhTEFkc3Q2RTB1WC8ydUhS?=
 =?utf-8?B?bEtyNGVTMkhWbjJ4eXZQanhMalNvM0xFdStkN211SUg5L2FwMWVML2NsaGFp?=
 =?utf-8?B?WmQwNjZnZzdza1VSb1lkVkQ0RmdyQXNocWRmTTU0OWFZUzZLUTkwYUYvb21H?=
 =?utf-8?Q?px5q2wz4/kDNeLaQ=3D?=
X-Exchange-RoutingPolicyChecked: Nm5SXIkUjcH+m+IYqBL1gr1ZlgnMdITjTRaw4m0i3J/tA3zUqHG2lzoQ/tLoEHAtDHrH4GX4cMDkfpz8L7Cj6ddw4JMIKcKIURL9q7RjrGPiK1EyVBiikAOWwAlheerafRkVgmQgxfvDtXSDKQnZtPNXgy7Kn6mQZbVOhXmensUh06qvSkTC4bE5tjwCOmJRBijnOgzyac4Bu+4YcX3fRArkEq14vekln4HrP47aDg9Rxk4GgDxUhjYlbAdwqT3RElYg1+zHgo4XT3oBGmfq8TDT9qgKarjr8TTh5VLqKsJXyyFxQkN1bU3lruAue48YF5LEAEeZ6m4ypDdsmB0A9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09c78581-4e9a-453b-3b02-08df55adcf92
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:35:11.1815 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FDLuqTH24hxLIf5gM/HeqliohE3WmAYkEBDL9dlVzE9p60DxTc7ALl5Vy0okxkC5yCmYFYRM/b/fodaLYbd9Gm5PysX29mGc7rOBQXsjeTc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7524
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


On 12/9/2026 8:24 AM, Suraj Kandpal wrote:
> On platforms with pipelock, set up a sync secondary as a local genlock
> secondary of its primary instead of enabling port sync. Track the
> genlock enable separately in the crtc state, so that it can be verified
> on its own. The primary itself needs no programming. This has to be
> done before TRANS_DDI_FUNC_CTL is enabled, which is where the port sync
> config is written today, so reuse that.
>
> Nothing computes a sync group on these platforms yet.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v2 -> v3:
> - Track the genlock enable in pipelock.enable (Ankit)

LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


>
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 24 +++++++++++++++++--
>   .../drm/i915/display/intel_display_types.h    |  7 ++++++
>   2 files changed, 29 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index eb41895988b5..7e813b09391c 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -488,6 +488,22 @@ static u32 bdw_trans_port_sync_master_select(enum transcoder master_transcoder)
>   		return master_transcoder + 1;
>   }
>   
> +static u32 pipelock_ctl2_val_get(const struct intel_crtc_state *crtc_state)
> +{
> +	u32 val;
> +
> +	if (!crtc_state->pipelock.enable)
> +		return 0;
> +
> +	val = GENLOCK_ENABLE | GENLOCK_MODE_LOCAL_SECONDARY |
> +		TG_START_DELAY(crtc_state->pipelock.tg_start_delay);
> +
> +	if (crtc_state->pipelock.per_frame_sync)
> +		val |= PIPELOCK_PER_FRAME_SYNC;
> +
> +	return val;
> +}
> +
>   static void
>   intel_ddi_config_transcoder_dp2(const struct intel_crtc_state *crtc_state,
>   				bool enable)
> @@ -639,8 +655,12 @@ void intel_ddi_enable_transcoder_func(struct intel_encoder *encoder,
>   			u8 master_select =
>   				bdw_trans_port_sync_master_select(primary_transcoder);
>   
> -			ctl2 |= PORT_SYNC_MODE_ENABLE |
> -				PORT_SYNC_MODE_MASTER_SELECT(master_select);
> +			if (HAS_PIPELOCK(display))
> +				ctl2 |= pipelock_ctl2_val_get(crtc_state);
> +			else
> +				ctl2 |= PORT_SYNC_MODE_ENABLE;
> +
> +			ctl2 |= PORT_SYNC_MODE_MASTER_SELECT(master_select);
>   		}
>   
>   		intel_de_write(display,
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 4e42c710ead4..5ecd5f1154f4 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1395,6 +1395,13 @@ struct intel_crtc_state {
>   	/* Bitmask of secondary transcoders synced to this one */
>   	u16 sync_secondaries_mask;
>   
> +	/* Only valid on a pipelock secondary */
> +	struct {
> +		bool enable;
> +		u16 tg_start_delay;
> +		bool per_frame_sync;
> +	} pipelock;
> +
>   	/* Only valid on TGL+ */
>   	enum transcoder mst_master_transcoder;
>   
