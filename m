Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E307606A69C
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TobK+0GA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2491910E76C;
	Tue,  8 Dec 2026 14:30:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA32D10E76C
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 14:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796740249; x=1828276249;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yuxEDlEg4iYW6qM6BjQaHZS1d16LxKAY+WKqIMS5yGc=;
 b=TobK+0GAEmkuoHWQtdNYNLFovhLUi7rUdPfrBCxUB15aNjQFpvqSvKMC
 XqEvwNOV/wGfYmcu0KifIPzGMxMTlPckthHXygIfjcLdFXx2qhIfomIyH
 //D10Ujfm5GN/JDU/B0setPlfxUGsCOHMT/9SXQiFWc8JIFPGlijhZWoN
 gbVHZAK5Tkj+QvncRbqtpR+ARLZNoFKPsTZDXCjDHO5cTaRMW3f0uPB7m
 +I8JCczJ+clRDj7BitKmM3kN5HS/WD0y7yVgibiS99kgi25SPzpPuD173
 7gDnwqfu0a7jD9OvnzGAYcupMPTvqslQtVBhCvl22gFAZl8yTBDVpWWBi A==;
X-CSE-ConnectionGUID: K7pU+k8KQTGYeqgyxPheMg==
X-CSE-MsgGUID: qiDBsExbTIyNJPvHDAfvZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5792871"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5792871"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:30:49 -0800
X-CSE-ConnectionGUID: rMVQ8AYFSTWhTpUsp22w5g==
X-CSE-MsgGUID: f4suoKcvQYyemGCiZe6K7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14889275"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:30:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:30:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:30:47 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.68) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:30:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=siTipYjGqFzRbTSPf71gGywXlIUZscqtq0Ssc7Gpr7Nt67U89sgCxqC0D/H/6OgOuaJZtlmdD0wXp1bGVG+APu18+pg07gaKUP60bMuTvYm48dBC4WP5DgtK60Harz1WkMQvg5EFUxexzHcjlN0y+5o/ASRuAvRNiT8/rfXXZhcRqHppv8gr0CmcuAJHdVPVda3s2svYlzIyQv7f1sxLhgDPYla1++Vs9ieh2Faj0YICmJHbP4Xh2Q7MyveyWOinFKzv+GTw8i4j6eT76A3sV99G6s4DxPWpair7gZl5AA2GeZ9EyEgQJ9BYomEP3QAz0sW1lKDle77bCXrpEZaShg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yuxEDlEg4iYW6qM6BjQaHZS1d16LxKAY+WKqIMS5yGc=;
 b=lqqcB1tVEQpIR6hULywaIgAOhMBHu1BJC5Zty7+j3wM0inxIVOe6AEFSi6Nkx38fPYMRNMrhF2LiZOZkyEYNCcG9DTutEa/FjDiaeQjNiBuchHtRgwh3t3xLUnFnUUepbEtOZVOjPIyTr+yvISuGmD5pwd9rTr4teWbILdPiHfrHV/IRmi5/QW/BQLNf5N7K8LuD9a/QdphGNvuIV7iF5Qyfvf9fT6BysNNvnFJrDEIP7AuIZK728dPI+IwaM+XeOGBP7HJudPuv3dgAtp+ZbPJ/HR1eAjH81/+oKwZyCe4ngVKOVkfhGkgO8GYOeHbdtoqabvsXLZJRA1S3v7mvkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by IA0PR11MB8419.namprd11.prod.outlook.com
 (2603:10b6:208:48b::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:30:39 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:30:39 +0000
Message-ID: <d2c34d22-a724-486c-88c2-cba8c2e05249@intel.com>
Date: Tue, 8 Dec 2026 20:00:31 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 09/15] drm/xe/pcode: Read the pcode version as a PMT sample
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-26-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-26-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0100.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2ac::6) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|IA0PR11MB8419:EE_
X-MS-Office365-Filtering-Correlation-Id: b4051c26-839a-4d39-6d67-08df5537d488
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|11063799006|4143699003|261021121427099003|261009223027099003|261021133027099003|261021130227099003|261021135927099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261022113327099003|261022115727099003|261026140227099003|261026135527099003|261026121527099003|261022075727099003|261022105027099003|261026130827099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Alb5Js5EcGDCx27bwOeCWCD5k+v5r13Bj7gY5rD/3xpWpUxtt7CrxtiSJWAMYUe1URhPM8ZujYH70mF1ae9KYZsZwO6vI/cHXGc/zk5rDp8T/uTVheMP9zcniRI/apHmP3XjnIH64a3Ilby4AXbKUTEjkoIuoheqzt0LjsyrAaVazZ7NTy1G+Az9a1rDKGv6tScsslRubRcUnuysqWQEY57iaQd8uE6WFGxKSvt/5HYSzDM4BVhEd9Xiunqjxmj+NkDTawK+GizQS7MrYGFYHDIcRTbBh1M6ZF4flEJg6ewHx0JhNgmIsySQM8rR07FYUr2EN7rVtoe/cPmy9uMxQaeVJMngcS/h8tJl7b8Pr4mLBZsKb9eebjffqiURWigk7V7/yxvPj/BXUuRRqMZRtYt5Y7J8+59DGTKQenz8eCfNlZI22rBZReIZPcbawRy9KsKAMVYvn201qlDjrwAZu9ApVXMl7QjdJOhKt9PGaIV7uiChW1LM4K1OQgtSsqKXQhybvBviOfeoCwIOyf3bFWOd/p6nAsbSRODG/otYSfMpOYvT/g2xd/GkM9wMii8K5frRlldrpOnC1Lfgxgk+85S3T0RUWuU45RHI/GFkYo173BK6mFT7cjACrsU1n91uslsLORDQIs2kicklTaEog4cbO49bG8HuyASBofgWd+Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(4143699003)(261021121427099003)(261009223027099003)(261021133027099003)(261021130227099003)(261021135927099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022113327099003)(261022115727099003)(261026140227099003)(261026135527099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026130827099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1FMdm1RWFZBdHlWeStyL2tEekpGU1l5empQRlpZMUVPY1VYdG5xN0lSSWNa?=
 =?utf-8?B?YzlzRnF6OXg1bzRGa3VBNDdNOEZ2WFNOOGtKemR3VlNJT1IvdXRDR2lwOEph?=
 =?utf-8?B?dkVESEpBNFlncHpVWFJhbVkybDV6NTRWRkdCblRvSGhQQzNQWHZpelJwMmhw?=
 =?utf-8?B?VjVtTHBiSmJzL3V0ZUdjbyttbkttOGR1NnRGSFRQcTBKYlRJMGhHVzJiVXBM?=
 =?utf-8?B?UzJJenlhdWgxazcxQ3VpemlxM1ZDK1EvL002V1ZtcTVDNmdtOFFQM09JdytY?=
 =?utf-8?B?Ykpyd0k1RDBsdlNTdmZvRHRDeWFaLzBadWl2R0lyaldtZk54elR6eGtFNm81?=
 =?utf-8?B?TEZIZGFORkVmV2NsdkwyRTc2d05Rbk52VDUvNlZwS0pyNnFPaFo0S015UE5j?=
 =?utf-8?B?SmpoN0VuOHNvRm5Sa09MSnhONS9tOEpNTHQvNG1WbzRZeUZXVUhha2FWNDFD?=
 =?utf-8?B?ampFT1FKeTBvODZPUnVVL1FIRFJuQnRsbkxVVkdaaHBoL0Y5dUl3WndFWE11?=
 =?utf-8?B?Tmd4Y0dlMXlGMHE0eWcxOHF4aHY4RlB4blc5NHVZaW9mMmNpSndESHNLQjBF?=
 =?utf-8?B?STlWdVFrNHNwdkpSWStQUGJHSGREVFN0eEg4M2NUUERQOWlFUWI4aDlLYTBt?=
 =?utf-8?B?ZGdCUTVQZ1hyWUw0YmVMVWtQVU9EZHZLdjRxdG5sdzZCenpGV3pOVHRveXdt?=
 =?utf-8?B?QzRYNVIveHltdXo0WFdvSFpPQmdWUXlrZWtZMitqRXZWTFgxZ1FtVFF1UEsw?=
 =?utf-8?B?NVN0NURUbVJpd3AzKzhJTUxGc0dGRW4zWWoySzhUbTY4TFc4T0N2c1VYdUY5?=
 =?utf-8?B?OVBFVWozSC9pZzFSWGdBeGJmWkVGcGRHZ2h0VnBhVHNpc3FHelZKQ2pONm1o?=
 =?utf-8?B?MTlEUkNTdzJ6MjBKZFl4UVk1NjNyeEVUL1FXKzBObkYxN2xmWll0bjgwd04x?=
 =?utf-8?B?d3ZvYzMxclRKM2FCQlNWRTdYVVEvczJwL2xKSSt4WCt2d0tnaDVGc29uaEpP?=
 =?utf-8?B?NzdPNmtvYzB3NkM2Vm1zVm56Wko3bE5pUTVkSW1iMFJhejd2WitIWmVoKzM2?=
 =?utf-8?B?RmsyczBvYm1LSkhENlk1OEhDbi9LZUtPRDQ0ZUdIY2svYmhhM0xZWk5STG5n?=
 =?utf-8?B?REdwZ0Vka2EvVTZ2eDJmM2hSbVd5d3JxQUp4VTA3S2RkWU11MnRIeS8wSmdy?=
 =?utf-8?B?UTd5VkN5c3hubVZGS2p4V0p3RVRQUHNEeHNzWitJcmVGZmVOZVVaeE10TFN5?=
 =?utf-8?B?VE1iR0dXVUNMODM0elBsVFE2Rm5IamQ4Z0V5YVZQaXIvenhLTjlueVpiYVdK?=
 =?utf-8?B?Vzh5RmRsdXRpMmNjc1o2ZWpPWWpXNWM1NmNUenNJd0oxdTg2WVpVVHpZRWJw?=
 =?utf-8?B?QlJybm1YNUt4c2xuVmJGRGhkVjNERFhPUzhkek9JWWR0UFN1K2NzUTFZaWdG?=
 =?utf-8?B?Mm80WHMvcFJCRGFyemFOL3Zqbk5WeFB6eTZhcmZxUy9RUXNuSVZkZ3drcG9K?=
 =?utf-8?B?ZGFRZHhRdW9rc2M3dExqbWVxb2IxYlVVRDc4dlVUUmVLbEppQXFRT0FhOWRW?=
 =?utf-8?B?aVRCangrM093UVh1S04rSHl3cWtRWlhiYTZEYnFWbXNnQnJYcGVSRlVoZ1Fw?=
 =?utf-8?B?ZUJoWE1rR2ZrMlgzUXlNaS9TQ3BtWHc1bGxrSG9qUUpSOXJmZ1dtcEZibmcz?=
 =?utf-8?B?cjFKSnQ0WjRtaW1zN1BKVkpyUmd1YzNuTmR6ODZqc0w2dnB4eUowTUNrTWZz?=
 =?utf-8?B?NG5qcHh0Mk0zdG5IMWlrMDFDSWZCazZyMGcvMzhOWE1yamF3N05DZlltU2pn?=
 =?utf-8?B?Z1o0SGNaZ2czYWVtbGlYNndOQm9FdFZEL21yT2QweW9LYkZJdityMHJyRkpC?=
 =?utf-8?B?QzRueVpENStrdHBrUVZOc0VGM3BYWUltTHhTQyttaVJ5L0NGUUpiNkxETGFk?=
 =?utf-8?B?RkZyeVpUQUJ4eWI5d3NOc0hYbUFtb0ovVUdmMVVlYXBCNUN6YnBvOWs3SGdG?=
 =?utf-8?B?UzlVQ01rQ2w5KzdYT1F3SWFqdkdBR204N3I4RGZlTEptREtSWFFESW9FS09W?=
 =?utf-8?B?bG0wdkdkbmFjMkNKTDFPbEtMK3VwM1BNQjlxT00yeTJTNmZWMVNMS1JtQzMy?=
 =?utf-8?B?SjQwdFNNT20yanp0S1ZwSUgxMllsNmYrajdtNi9iQUh6UWQ1alhPUEVROVVw?=
 =?utf-8?B?ckFDRWZ0MFh3aHFNU0QvNUUzQkhnYkpHcFA0UkdwQVVFeHVyTk5TR0J2UGE0?=
 =?utf-8?B?Rm5rZVhlT3VKR1ZsQUU1ay9CanVYUk9MQmNXakJpQlVXekg3cjRVbjlKOWtF?=
 =?utf-8?B?cTRsWExPTSsydGZvMHlzTk1wRjVISkRhVVZuWUtuMjdkZmVFdVFjZz09?=
X-Exchange-RoutingPolicyChecked: ZzDKbBmmdnj4vnNP85E9hGpIUwIcq+As080FzvmjMZG2TY3MZ/nMeaJXO7YH1F5hsmhpHcTV6hepkA+llvOWFjImnc49UpX9oUR1xq680Q1RL/sAyMFaZlS+HOQksXdS0FJV39nAyVKGQEv/AXpl4Peya+701c4WCgvW/cxO/NneEFj2KoFaFIHM415/J+Qb4ekpArztUqBHczAFzIE2hzun3f1H5P7L3DjzUCflLuRcLB19jyKMArGCKxtwb6WoSIcXy1ci5PCAW6VjURFkBQaoovxds7sOogO1gfuEBPRG7rWPozCryGLPgU7sP2A8CQmqfOnDMSB57lEm6Wvq1Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4051c26-839a-4d39-6d67-08df5537d488
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:30:39.0125 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0d8C+HoJ1m1gQBbqS1odUvBfK74DHfeqp4+MwObJ3g6pUgg/Y5HlmoYCvWiJUNjnuBxKo5ZAwb2x3bt56N9buQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8419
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
> Read the pcode version with xe_pmt_read_sample() instead of reading it at
> a fixed offset. Add its definition to the PUNIT GUIDs, as the whole
> SampleGroup read today, and remove the fixed offset.
>
> No functional change.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/regs/xe_pmt.h |  4 +---
>   drivers/gpu/drm/xe/xe_pcode.c    | 11 +++++++----
>   drivers/gpu/drm/xe/xe_vsec.c     |  8 ++++++++
>   drivers/gpu/drm/xe/xe_vsec.h     |  2 ++
>   4 files changed, 18 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
> index 4e6f659150b1..b9e2edb38a50 100644
> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> @@ -10,9 +10,6 @@
>   #define BMG_PMT_BASE_OFFSET		0xDB000
>   #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
>   
> -/* PMT telemetry sample offsets, see xe_pmt_read() */
> -#define PUNIT_VERSION_OFFSET		0xA0
> -
>   #define XE_PMT_BASE_OFFSET		0xE0000
>   
>   #define BMG_TELEMETRY_OFFSET		(SOC_BASE + XE_PMT_BASE_OFFSET)
> @@ -20,6 +17,7 @@
>   /* for CRI discovery and telemetry are in an indexed window */
>   #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
>   
> +/* PMT telemetry sample offsets, see xe_pmt_read() */
>   #define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
>   #define BMG_G2_RESIDENCY_OFFSET		(0x530)
>   #define BMG_G6_RESIDENCY_OFFSET		(0x538)
> diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
> index 7d4901780d7f..58f9044ab1e8 100644
> --- a/drivers/gpu/drm/xe/xe_pcode.c
> +++ b/drivers/gpu/drm/xe/xe_pcode.c
> @@ -413,16 +413,19 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early, ERRNO); /* See xe_pci_probe */
>    */
>   int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version *version)
>   {
> -	int ret = 0;
> +	u64 val;
> +	int ret;
> +
> +	BUILD_BUG_ON(sizeof(*version) != sizeof(val));
>   
>   	guard(xe_pm_runtime)(xe);
>   
> -	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, PUNIT_VERSION_OFFSET,
> -			  (u64 *)version, sizeof(*version));
> -	if (ret != sizeof(*version)) {
> +	ret = xe_pmt_read_sample(xe, XE_PMT_PUNIT_VERSION, &val);
> +	if (ret) {
>   		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n", ERR_PTR(ret));
>   		return ret;
>   	}
> +	memcpy(version, &val, sizeof(*version));
>   	xe_dbg(xe, "pcode version major %u minor %u engg %u\n", version->major,
>   	       version->minor, version->engg);
>   	return 0;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 7ff64fee320d..98d76a8eef65 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -794,6 +794,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> +	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> +	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
> @@ -803,6 +805,8 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> +	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> +	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
> @@ -812,10 +816,14 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> +	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> +	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   };
>   
>   /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
> +	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> +	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   };
>   
>   static const struct {
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 68ceb804096f..80f3117a27fa 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -16,6 +16,7 @@ struct xe_device;
>    * @XE_PMT_FAN1_PWM: PWM of fan 1
>    * @XE_PMT_FAN2_PWM: PWM of fan 2
>    * @XE_PMT_FAN3_PWM: PWM of fan 3
> + * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
>    * @XE_PMT_SAMPLE_COUNT: number of samples
>    *
>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -28,6 +29,7 @@ enum xe_pmt_sample {
>   	XE_PMT_FAN1_PWM,
>   	XE_PMT_FAN2_PWM,
>   	XE_PMT_FAN3_PWM,
> +	XE_PMT_PUNIT_VERSION,
>   	XE_PMT_SAMPLE_COUNT,
>   };
>   
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
