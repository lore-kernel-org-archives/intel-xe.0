Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F66606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WHlUh9rU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DE5910E6DF;
	Tue, 29 Dec 2026 06:34:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BAAE10E6DA;
 Tue, 29 Dec 2026 06:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526038; x=1830062038;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=VPzyIOndoVUvcQnUxs4iqkjzju1NKQMV67jl2Vu38GI=;
 b=WHlUh9rUTmVRqDzAIQV6K4EXbxKGi4WZg7X3IpIxawKNAMAENLpPLDh8
 ATyrlWaU8fwjqO1IrPKsh0xyhBv70sSHAFcL6qrcXWs3IPzpALzOUYJf6
 nHDCf1bM6zb758IgMCBudd0BZNIOKMKgtD6gv9LKEM0yII2T1G0gSkBxC
 UnOWT6+OfB7fvAiJV44mVApSzylNteIKNWdUOJK7i0WXSH8sWGTZIVLg7
 Km0hAKuch2bcRubNrILO4uZETzm+andS/6vl8s2UeFFiSH4EGYwzE3JrU
 Mk71xDgEBIWxKjYR9bRRbYftF88GHN4NkEPKzBE61WtVearD4zzAQvBWE A==;
X-CSE-ConnectionGUID: FflCs/T/QJWoXua8/+JSlg==
X-CSE-MsgGUID: +QDR4qXaRPqxnPlOIcmVTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="370481"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="370481"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:33:58 -0800
X-CSE-ConnectionGUID: liogwoY8STCj978X3Sj+pQ==
X-CSE-MsgGUID: uNy8cK7iSTSXgrw6VA9nEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17212703"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:33:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:33:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:33:57 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:33:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yasqEStjoGd+HL0o+K17Bg3cdqy6zveYTlmNUWFCnJgESERrQ25eG7ROWUD8VTmzvYFm9Mm3+DZeM91vT/Es5LSa06FIHnCQZqRUU/bsShps5y4tGrEJnYKqeZKMpa5M/Ej50APUp0ifMpTJq7+KMkm1qCwgBQKL+q0VPp1dFbkFi/6iR+g5cU9d6BRpFe6k4+0yvT865R+uEjfJODJH7fztfbXsBRXT/Eg5lAd2sUWB37JwmqTxn0/6AjYOvhSQi0YMTDUlsupPR4gc0PBcKwJN5SLg3ADtmHTCi7aNisEf61GKMctJMrn4mtQG4LvFxyy12BOXXQAnVN/ZOtGj7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g40PEKEdtHRP5IKUL7UCMNiST/XQBtoBEPWWUACLHA8=;
 b=Ol2lJVP82n7MoF24LtoFDwjM3aYvEb86SF1CMIoMZNLB9GfunG4zJosZyNnmmYPxBKZZajVOw+0PUWqs27uyj2y1qiRFnXJW4kEXa4g7Lp4CpljKdVgdySaiFxCN8UpM3tOKULQzbio17vgf0tdOAnVDSEvOZA4LkOwaPPkMwsWPHyDdEgBFEGm3AK2Kw5vciBtH+YUVQIMJV9gO0Ke2gGpZkdZjaq9ntD3EPhcvwGg6jQFdZYnA+UO2jBatdl5TKYfqGQwQ9kJW4BA1qZvdnz+1krvJz4eSQax+vUQKpGy8SzznQHbV8h5PNmB2+9pgGIiIQtI4KidbAUYAq4Pwug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH8PR11MB6925.namprd11.prod.outlook.com
 (2603:10b6:510:227::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Tue, 29 Dec
 2026 06:33:54 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:33:54 +0000
Message-ID: <5133f024-f176-43be-b352-2984fab094b4@intel.com>
Date: Tue, 29 Dec 2026 12:03:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/16] drm/i915/dp: Account for the MSA WA in DSC mode
 validation
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-14-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-14-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0310.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:220::16) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH8PR11MB6925:EE_
X-MS-Office365-Filtering-Correlation-Id: 79b638b5-18f5-461f-3a9e-08df6575b59c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|261223233116899003|376014|18002099003|22082099003|10067099003|261021121427099003|261028144727099003|261021135927099003|261022105027099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: TYYi/anaEijh+8Y6h58MvU+m7Y9NmcOC0yF2iWsgnKog74y/rsVLFUyUUJNmFH8w+IlH7/u64H/1WkFEU0drEYZ/fWqnWStbuRoV9GVjadNVC0mHldhu2N8N73nc1hmV1SjHS6mh+xzMMgL0fgqdSH2MylG+t0lC9k8E++Gn9lLBrx6OOJK1fMeX7PPFc16tNN5ChJL0vGBf6rnUToatWloqhyp6Dea7bveiB62jAWA+0tpxWj5BS1sQZkeQWiKiRv63M4vqthLxKsqYkR88NnCwtNNXfCuX8oIDDUbbLYpR1rT85Ch80rSmRC9pV9T9BS8L53OPSzt8RqFDXe20BX37RfZmpEO+4sZZn0zQ3OeGDB2qL5fH5UHRJxkF6yOVH46L5xY37kReXJR0pi+cyj3rzq/xpqij9IyPfHy/KjmkwJjGqQlMUbFnwauG9UptKNeoGl79NFFI9Eo5jgV4N+SSV/W6pRZeqD34UJWJR80O3mIlXmMqw+qZHog5ZAcZI/GHwaPfRnnryyvMeH5vruHzl55n8JJ7Qcg+2S6m0nUz1e3NuXTTvY30SFL2b/HDY2L979IEmkYg+XebYaStb2m22OjmaORZaLlRpEx5vcnVV9qpZYhVAmOG61D2eH4bSvcOIctDRM+K68G40YYvpA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(261223233116899003)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261028144727099003)(261021135927099003)(261022105027099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGZWeDBKbktPTzhzaVhTSVlET05TTTBRS1phNDFWNlAyaEZIZlk3QkRZU0h0?=
 =?utf-8?B?TDNCbEFhYk4ySEFaMnhrejU4dVNCTEFROXRUT2RCSXVTcGFjNE42OU9oZTFi?=
 =?utf-8?B?cGdTbUx5UHRDeDFSVk1JbFNDVGZNeHZyaVpiSVhKZ2Y2VDdtbUhibUVYZFpO?=
 =?utf-8?B?eFBMdXE5V25MQXM4WUNheUJxV0dES3JZUUQ0WnhZNGJzd3RmZzRDSXFYYXhi?=
 =?utf-8?B?c0R6Y2M3aFNkZmJOQUw3UWFDZFZqWHNjcGJvRG5FalM0TnFqWUFEdGRIU3h0?=
 =?utf-8?B?UGg4T2FwdHNTcTQvcVlDQm5lYkdRQnBFcTNlNW13SDM3b2tCSmV5ZE52MEF2?=
 =?utf-8?B?ZXljb2s4ZHJkU2NuRnMxN3Y0cVJsZzkyRkJudU1rVlhFenRRSGpPQTBqM1dN?=
 =?utf-8?B?dHRPM1ViZjN2MElUNnhNd21BRUs0N1BDd3hRTzJFSlQ5REZSTUhkRWZVQlN2?=
 =?utf-8?B?TEJyeWQwaHQ3QzFJNS9jNnloUVErUURMZW82OTNJaFhNRFh1d3JaWEVDbTBz?=
 =?utf-8?B?d2E1UHppOWN2NGZsUnc0anZnUnBMVG9XRW1md1JQZ3MxRzJvcXN0RTFOY1NQ?=
 =?utf-8?B?S3ZPdVVrTUMxTTZjNFY2bDhlbmlGZ2NxY2swRHhPM3VTci91Nk5kYklnQXF4?=
 =?utf-8?B?UWZlaUp1R2ErTnNiT2lOMVZSNnN5QldTdWR3OXU0ZE10bU14ZGo5dDdOYnZj?=
 =?utf-8?B?MUd1Ny9CaGhnTUJpclVyUlIxT21SaGtxdHpTN05McG9EVmtobzluZHBUYldh?=
 =?utf-8?B?S0JMTDZuUVhSeEE2Z0NHam9SMFBxdDk0WXI0M1FVQ3BZdEZPNHE0Q1l1amtR?=
 =?utf-8?B?NUhvVnFsc1BkYmcyUTNFczR4Qzg2WXpxeFJsSlRvZHgxck5qVGJRSCs3TENH?=
 =?utf-8?B?eUd3aUE1dFdDZDdNSUM3ZGxrb1V5MWx5TjFoNU1rV3lkNEFIZ0RaY3IwOHF4?=
 =?utf-8?B?cHFvWExNMzBzY2d2RkIyV09yOWR4ZUFRZzFYdzNLeW1wSEdFZ0dGU0ZtUGtU?=
 =?utf-8?B?K2hnQzlvVVRSbWhTZVFYa0RXaWhYdEo2VWxsalVnY1ZqZ0RXNElmTE1lbU8z?=
 =?utf-8?B?U0N5M09aYVJmM01vbkM0ei9pVk5rMklqM3BvQ04rakpWbFpabFFNWmlFbUhx?=
 =?utf-8?B?a2M3TWFRUEU5ZUlmY3FNR0NIeHM1eFovRXRHeS9nMlpVN1pOVTFaa1lNK3JG?=
 =?utf-8?B?UGw0N3VHNTVxU2FvUTNiR3BFam56S1Q2VjVjVzRpaklmaTlJZzB1N3BIaWVS?=
 =?utf-8?B?enBPY251NEoxaUJoa0tnM2ZCOFlyUldYa1hwc2Q1cGpLejUxS3N0aVgwTEN4?=
 =?utf-8?B?SWxSZGl1NktEZHMvRjFvTDcxQUNUTWlkdUw5Qm5wL1JrVlFQT1NlTXNNTlZy?=
 =?utf-8?B?N1ZpU1FyeXFKNzBndk9XREo3S2ZRU21LeVdMQktsRU9rZGx5NnFOWThaU3Bs?=
 =?utf-8?B?ZGRkWGFHTTY0bC85dFBhVVZQZCszVXdxM3pNRGM5ZG5qSklJeS8rWk1aaHVh?=
 =?utf-8?B?ZWhYQzJReGUxTDNEUCszbXl0THdIQnBXaDB1VHZZQ1ZkNm5EZTZ1b1RHTHZv?=
 =?utf-8?B?ajhEcWd4K1VTSFdkbk4zUi9zTG1ZOUIzdG5TcVlla0ttbS92V3c0aUFtUXdV?=
 =?utf-8?B?VGY5NjhEWUpMY1VEQ0xPaEtvdnZ2aTkwcjg5dmZyZVdsUkFIbzVBZ2hoQ1kz?=
 =?utf-8?B?dXFrVWZIdTdnV0QrWXFLNzRad2lSTStwWmRjQVVUeUhzN2lUUmFid2lvS3pF?=
 =?utf-8?B?YXRmaFlFZCtTaS83Q2svbGU0dzJUSjQzcE9YcTNuMDloWDdWcHBrRGVNVjZr?=
 =?utf-8?B?MnVKemdIcGpSYU9XaTBBR3oyV2FESFBSajQxY1pzVndLQW1EbEJVM1V3ZEMx?=
 =?utf-8?B?ckNha3FGaWZPQ3ZzZ2RMYTEyM2w2V1BmTUU0bitEcEJrNE1TNWU3bFhZd2Jl?=
 =?utf-8?B?dGQxbkQ2ZTBubDAyeWJORlJkWGw0YjdLdjZLQ3MzdHlaOG1KNjNHUmZXeVFB?=
 =?utf-8?B?RDRzeXJkT0JVZDVHZTR1M29XWnY2bzdSUXZuMWlrWCtLb2x4azdrN2V1WXhS?=
 =?utf-8?B?dGY2RnQ2MUZ2UnJxSEYwWWMvRDBiQ1dxcHNPUHU5WWlUSmdHUXhXN29mTkhn?=
 =?utf-8?B?c1B5MncxSlp1MmFyVjZDWlBWQmY2aDhEZEN3ekpRRDczNFRFQVNzOHhNK3V6?=
 =?utf-8?B?NnpzbmpQam9nTGRaZ0hYUkdYbWdBcWxIM1U2TnFlQ25jRExNS2ovNHhnUkpU?=
 =?utf-8?B?YWR4QTRyUG1JNDFoMHZYZzF3VEY4T1pHbjFNZUVJOFhGTTZoNXFKbEJYWHZn?=
 =?utf-8?B?Zm55b1YrTWpHR0lhcTVaYUc5elZ0NlZZbnlENFZvRG5tMWxGRU56dy9HVUpV?=
 =?utf-8?Q?/L7kitgclNgRWsZs=3D?=
X-Exchange-RoutingPolicyChecked: R5wNX6PLOvnMn86SgZEMJG12g2wtXFZ/GcC+kImrmfANjPdsP9eg6QUBir6s1nO+PQ+Qz6FrH4iPLNjnKPE/QRArzuMXl9B5G8B00m2gH1r9FNXaf3VofIoU1h+/foghnMIkbDUp2fykCY59+Is8zdqSFgyBSdYI1upSR7raAvNNbJNl4exJiOjl6w7bDHIA9fHIg4e4qehQlRKqjbFG/nHJ5U1aVWILzNpb2o/SEdh92J1k0pU8XpsbQ5yC2XGuWhM61U8xlxmZ8Cn9JXard+x4pngd9xgFb53sv6Fz32GcYVItUWJJnltRMEg/f4NzDGmdLfb3WbrQZg2+AYDciA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 79b638b5-18f5-461f-3a9e-08df6575b59c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:33:54.4965 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iC2ErXKRMlN31IKww6Bwyi2InOFh8haAlT/fcWS42K2W0YTaoHEVtOhr+ZRrR/ro2UtEJYsGLkP3sF1WsvqtjTSPZpOAMfN9yrT+YsxEMBI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6925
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


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> The MSA placement WA can also fail for a mode using DSC. If the WA fails
> for all the compressed bpps fitting the maximum link configuration,
> consider the mode as not supported with DSC.
>
> Start the check with the minimum compressed bpp, which the compressed bpp
> can be lowered to while computing the link configuration and which is
> the most likely to pass, checking the higher bpps only if it fails. The
> WA result isn't monotonic in the bpp, as positioning the end of line
> within the last TU depends on it, so the minimum bpp failing the WA
> doesn't imply the same for a higher bpp. This keeps the cost of the
> validation at a single check in most cases.
>
> No functional changes, since the MSA placement WA isn't enabled yet.
>
> Bspec: 68922
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>


Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 51 +++++++++++++++++++++++++
>   1 file changed, 51 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index e785a1488c1b..add53745ac10 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3101,6 +3101,49 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
>   					       bw_overhead_flags);
>   }
>   
> +/*
> + * Check the MSA placement WA for a DSC mode. Start with the minimum compressed
> + * bpp, the most likely to pass as a lower bpp lowers the Data M/N, checking the
> + * higher bpps fitting the link configuration only if it fails.
> + */
> +static bool intel_dp_msa_wa_mode_valid_with_dsc(struct intel_connector *connector,
> +						const struct drm_display_mode *mode,
> +						int link_clock, int lane_count,
> +						int mode_clock, int num_joined_pipes,
> +						enum intel_output_format output_format,
> +						int pipe_bpp, int dsc_slice_count)
> +{
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +	int min_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector,
> +								  output_format);
> +	int max_bpp_x16 = compute_max_compressed_bpp_x16(connector,
> +							 mode_clock, mode->hdisplay,
> +							 num_joined_pipes,
> +							 output_format,
> +							 pipe_bpp, INT_MAX);
> +	int step_x16 = intel_dp_dsc_bpp_step_x16(connector);
> +	int bpp_x16;
> +
> +	for (bpp_x16 = min_bpp_x16; bpp_x16 <= max_bpp_x16; bpp_x16 += step_x16) {
> +		if (!intel_dp_dsc_valid_compressed_bpp(intel_dp, bpp_x16))
> +			continue;
> +
> +		/* The WA applies only to 8b/10b, always using FEC with DSC */
> +		if (!is_bw_sufficient_for_dsc_config(intel_dp, link_clock, lane_count,
> +						     mode_clock, mode->hdisplay,
> +						     dsc_slice_count, bpp_x16,
> +						     DRM_DP_BW_OVERHEAD_FEC))
> +			break;
> +
> +		if (intel_dp_msa_wa_mode_config_valid(mode, mode_clock, link_clock,
> +						      lane_count, bpp_x16,
> +						      dsc_slice_count))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>   static enum drm_mode_status
>   intel_dp_mode_valid_format(struct intel_connector *connector,
>   			   const struct drm_display_mode *mode,
> @@ -3196,6 +3239,14 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   								   output_format, pipe_bpp,
>   								   bw_overhead_flags);
>   			}
> +
> +			if (dsc && msa_wa_needed)
> +				dsc = intel_dp_msa_wa_mode_valid_with_dsc(connector, mode,
> +									  max_link_clock, max_lanes,
> +									  target_clock,
> +									  num_joined_pipes,
> +									  output_format, pipe_bpp,
> +									  dsc_slice_count);
>   		}
>   
>   		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
