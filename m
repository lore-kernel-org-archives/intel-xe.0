Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FFF4606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 15:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F2w8wi1K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 552E4113794;
	Fri, 18 Dec 2026 15:00:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D548E1137AA
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 15:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797606035; x=1829142035;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=i52M79AX7K5AEylvs0YDE7vbgn2q5t1a8sBAEwV+bto=;
 b=F2w8wi1KoPxpChxklbBcSgRKfK76NsvrSetkLREkNxS51l8o4pWTV/7D
 VnuAgkRbWRDc7a10J+B6BfJx+KgDCkC663/rVXsiM5ywWp2yLBzLxoYqy
 KsoKKkBTvw5bppvY9g4PmfwR8pcEAM5rLJcL1LqDF5oIt+c7OMtJGx/Xq
 1sOK1UDgEgCpnSWJG54BhP/UEP9V1qhvfkg/HD08BOBPKeSvn60095p2d
 kGPAnkkFgN0iqov17HwaLVGD/1sggHyW8PaRJfnHW+++hEFVEP9cloqsQ
 lWe4oJ9dA8TRqJOvcAT26rmYgIUpfEVlQp7WvDuEq0srObA+JNiioKCho w==;
X-CSE-ConnectionGUID: 4ew8Ajq6RpWQPSv1NQIrAw==
X-CSE-MsgGUID: njN+SceSTl6j4NfYoQyzpw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6783976"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6783976"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:00:35 -0800
X-CSE-ConnectionGUID: Fxg+6A2eQUSeoU7Eh6intg==
X-CSE-MsgGUID: WgzFyJIrTP+kQnE4Z7J4IA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18773231"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 07:00:34 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:00:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 07:00:33 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 07:00:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QF1sAhZkw450ZmpYiuyv6RSnN79XVPxG9Trs+jJ8/Wz4uUIFHlYZl8/jaY8UMfcU+peWAoyRWcQCSdxcK9AR6JfvYg1dORMW2gCszzu8wmhjhs8b3vaKbOAyVhtW58wySWFBWs7qmURHZfZX4SmAXlXXaxp+jkg4rlNOFwyvDq1rRMGEe6aB6/Y6c6NQPTC+8XzMXqJ61RCEbnvUjYJFTk8nJXA2hrB2Xi33iZqud7P9+Onfms8nEzusgcTIOgpCv0ShgZmhWiv0Bvqacg6gtEgU2KDbmNoV3re0ONT2IZrJmUEhLGz3J8LEf9yOKWX170Rp+T3FOZE269fXKjHgNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i52M79AX7K5AEylvs0YDE7vbgn2q5t1a8sBAEwV+bto=;
 b=c/YBGClqo2mFdqw2NVHswbahS3+8PKQinu9xY1RAEp1YQBz3EgfpF4prhAKqTnZSRp9ErLF0nxWUSeJADYC9O1UqNu2q8VltqY4MV/yrEiPw7d8FOgoUjnqJssdwWRA5ohgS3cz58hYTb3/FpQKWZtVWxkzeciiSEevNbdMM9rzGTKNyiS5OH6Xo3A7I74jvwPXNp0+3LAKxcbfwl2YEIdpFSfU+D9JkSmXYsNL4kxCw9oP03jaXeoc5dkQMhhLsaE2eQPgcoNZGPTqQwIubiovBFQxiswoM2E5K30gA+pYJ6osUDdkgIlfd99HT7kTWYGcD4m7/51DllbJbHDAiGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by DM3PPF83579A393.namprd11.prod.outlook.com (2603:10b6:f:fc00::f35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 15:00:30 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 15:00:29 +0000
Message-ID: <a534b3f9-50af-4eae-ade6-328a00f94f77@intel.com>
Date: Fri, 18 Dec 2026 16:00:25 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/9] drm/xe/guc: Stop the relay worker on device
 teardown
To: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-7-lukasz.laguna@intel.com>
 <20261218132501.bkpqgvvb4odip5ki@intel.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <20261218132501.bkpqgvvb4odip5ki@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIVP296CA0137.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:359::7) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|DM3PPF83579A393:EE_
X-MS-Office365-Filtering-Correlation-Id: f529d8f6-97b9-4215-f49b-08df5d17a801
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021135927099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261102123227099003|261009223027099003|6133799003|5023799004|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: lLp23INi1W3b8JjKUhp0YTKwCflXUVHra2qPoODhmrFB4Mam9cKBZM24q58ZZvY0lU37dx/iMOMqxf2CDznBlWl33TPRlTtUrD4cYZ17MpBoOPSTmg3w/uCmzyah2C4ZkWtWuZFvHQwbnwYNu7ETLkpMtrrcAmjiO0eyFzeQH03VXO2vRGQ+AiPmgY9taGVnz5rLshEhuT/kLdWeZszIoDe+tOKPFjAoAFhinwCRSqBN4/WuGGp6nLvt4a6AbAXiBCyYDZT0cggeMhgRsQ8AlCCwpxcxFvthhwd5tFE37sufu8qthfk+Nq//SUtjSEp/LFaEulS86s1C08VJEkKHm1G3by0X7lYUOZTmdUGIqDFlGsKwS5tj2EOTHBZ1nflFfZhwKXIkSebcPlBTz/QgLDURx6W+SS1K8pjzx2+JwuGFRokcrhJIUfBFHMuW54VE+YebKVpGEQ7BOO5Mt2zS8xlBfkUDi62C5VYQ/6vP9wuxI/BNIbROda6QdtdO1HAA05aJt8/WyU/RoaIJTyP975o+HMcVqxBOrndL9u5Gn4kbUWuaTHopPNAMVPBywTeaomCYH9cx+mw+Y5uQduspvBJniAgr5PCA1eHsLb9+X5g+Pfst1ydepdo2wOZtlenmw3T2hTweGT5hoP/qyX7ErYceRoQNKmP2Pt0DhKrgfQE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021135927099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Rk1EdThhN1BhTkY1c0NsMlRORWtYTGNuaGcxNFM2ajBibFJsSnRxWTJ2ZW5U?=
 =?utf-8?B?SE1HelI1aUJWTmc5NE54WXB3S3RQNlpHdU5mczFBcGlmaTRwOWpPeHRtQXY5?=
 =?utf-8?B?aTdrZ3hwd29qbmVNZEdHMFh6ckpYMWdQMnp2N2dVOFZ2aHBUSDhzSUE0bTM4?=
 =?utf-8?B?bXp2MjVJUmhQd01uNkFhQW1BVlhvVVhBbjJEL09LeFh5Z0lwWjZjSHJDc21j?=
 =?utf-8?B?MEdmVHV1SVJKUTAzbUdKNW5CRCtQWEFyRWV0ZUd0RVE0L29BamFDVTFpNzd6?=
 =?utf-8?B?S1lLTnZUc2tyRlQ2ditTOWtzQU52TDlweXQ5MVJLbHB1azVPTnhxc3BHN2Jl?=
 =?utf-8?B?SmgzMzM1WmFGVXFSRFVQV2VOOEg3SFhmRVBJU2dsMlNWdmdackpUb0kvN2ZQ?=
 =?utf-8?B?QVFHSHl2V0F4YVhUby80a2I0WmE3eDduVzNzVDdBVGJWL0RVcmkybU5LbVdp?=
 =?utf-8?B?dVpaamhCSytPK3hiQzFqUm43aWlkd2xjS21VMlAwZGVPOWp0UXBVL1gvYUNx?=
 =?utf-8?B?Ym5CUHdMYW1JamczYXlsQmpOYnMyK3BIZ21nb2EyY0dzQmp1bHBMaEN3SzE2?=
 =?utf-8?B?VWU1QXhUTjh0bE5acGtkYjdIMXM4Zi9zT1RucElCTms5ZVpvVHpXRkhGcmV5?=
 =?utf-8?B?eTRma0NwS0tqeGRQYmxBRmhqR2RMdFRXV29nNXBta0JkVVZDeXp0UGU0Uzdz?=
 =?utf-8?B?RVUwcUV2Smx2UHRXcXR0WTJxSDgrRGg2T05oRVZnSUNOVndoVnFNNXVNL0Q4?=
 =?utf-8?B?NVdUbzZXSVJRdmJsaFUranhyaXFSMzR3S2tTc1JFNUpxMDA5bXRQVFpoNU05?=
 =?utf-8?B?ajBuT0lvWk5zUnBMVC90d0lUK096RWdkc0x6citvZ2VweGxrNGZMRWQreUVN?=
 =?utf-8?B?OGxGQ2ZaQkFtM2ErRXVxeWVUbFI5anR1bDZhTEcvNUo0a3RjbWZKRGZmZDR4?=
 =?utf-8?B?bWg1SUxtWHNNQWlMbE81N3kvTkpuWkc0TTRJOWdVanV6c0oxVHpQTXM4RHFC?=
 =?utf-8?B?cWI4WlF3UklqZUtoVlZZL2swSEoyakpyU0FUSXU1cUZEMEJhd2wxTmI3d0ZO?=
 =?utf-8?B?WSszS1pVUlFMeTJZRFVnM2Z6aFphM3NOWUl2OXZ3eDZYeEYva2VZK2ozZ1hN?=
 =?utf-8?B?UXJKL1BTRVNCTG1mc0hndnhFYVNyQ1lCNE9WR1Y1TGRVYVd2aWovTGtLTkk5?=
 =?utf-8?B?aURLUzVRanRPd1dsRUZHUk1xb0hOVU9SMmFRa3owWHZ2ZXNpUHJTZGlpY0Zi?=
 =?utf-8?B?OU9DVXIydnNkSEwwZ1VkM1AwWEN4YnloVXhTaWcwKzdJMWlpcnllTk90bGV6?=
 =?utf-8?B?NVJyWGFaWE1rQVVoNUxHeXFTWW9oMlZ3TkVVTTZMUm15RCtSd1RFS0tKZXFX?=
 =?utf-8?B?T21PZ3czKzN4RWxySmJmejZ4QkNTcm53YmtBS1pFTGZiM0VYaDNhYWNhSkVs?=
 =?utf-8?B?QzNyalMyZE5aK2M1a2VoalNqVTdhMk5VaVdxbnY4dGNUbDhjQTFUVkJCM0ZV?=
 =?utf-8?B?MmVUdXRyS2VlVUVVTThqQzlEemRUZ3RwaVdEV2ZMdWtEQ09odFBsUUE2ZW1v?=
 =?utf-8?B?SXpybXo5UTdteUFldVpkaGloSHArdW83aFhYYzlscmJsQlk3cU1pTmVEY3Iz?=
 =?utf-8?B?WkFzeTQxUTdiNTBoWnoxWmZZMzFwMkdVKzRPTWtyVTVtTjdvR3hCRk82YXhC?=
 =?utf-8?B?MlEzMXFnbTYxblFzUmRZTHgrQXQ4cHNaM2U1WDI3aGJkUENFV0Rqams4YjNF?=
 =?utf-8?B?Tm5vazByUFdFdHRjQzRTdXhRL2xDV1ErMHRLdDBzTkhSeWFGVTB2THFNSFVo?=
 =?utf-8?B?LzlOSkVZN3QyZmZHUXV3RmFpcnRENnpTa2gvWGwvTWFDOTB1MU82YjNrU1Zi?=
 =?utf-8?B?SHhIYWMwMm82YzUrNit4R1NMY2Q4Vko2cHd5MU1KcWo3UVBzUkc0WFVaUjRK?=
 =?utf-8?B?by85cUFhTzZ5ODA2aWJxMVJFNEt3aDE4azkxbUpwcXVISllOYzhoYzhWUkJE?=
 =?utf-8?B?RUFEMU1RNjNMQ0NTLzRwQVZoWUpFNGlEUzY4aTdKaFNlNXI0bUk5dDlMRUpr?=
 =?utf-8?B?VWVvL3lrc1IzUmFmaHpSMjllQ1RmVEV5cGtoeWFTa1RFUU1jMVBIRmdObUtW?=
 =?utf-8?B?RkhUaUJZM3pUZm1kWXlFYkcvck1OTjB1T3FsWGxWb2RmcUJSU1dTNGdMSC9I?=
 =?utf-8?B?cGg0V3ZIaXNKRm9VYVhobHl2Ti9WNkYwSlJhZFVmaWFVVTNyWkQ3YVlqMzMy?=
 =?utf-8?B?N0dVSjZyNlBWaGUwMXFVbXprMnJhZWlEUGZRekdnZ09YZmZKanhCWENzM05N?=
 =?utf-8?B?YXlydkIyVS9RRzVmdENxK2pQczl2Mm1aUjlyS3gwbFFtclFoSkRadz09?=
X-Exchange-RoutingPolicyChecked: A5NPysedOYLgEzP0EPPXa+GQB9Eu7NDEbbUgZKC4Uqj/QZyhivT3u/zkIroJu/JSUlSFkIjZ6u1XOJJTs6sxMullLakVRQVTbEn/6jwBlJHyMF+3spNgXhlBySYXaQrXhQeppOfRkT0t3uTOqdgaJy9CSRBmIdUY2TNz6Fvmu6YCHBzWtpZspxuU5ioL21YXZWWIRGtwIzOAJ7QENRAgW/EqqhZrQd9Ee0HMrkaZA/PWZJiPeTmY3afSUvtrngFK/hdr1mtCJ5BuwQS3GvNiEpDhh0/Q/atzsVZ/zJFsNm7EmrW3++YLotg78WkVIiLoMphE/GOzotLLc+fUMvQ2AA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f529d8f6-97b9-4215-f49b-08df5d17a801
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:00:29.7058 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SLZYhcfSr70GIvFCAwKq++TefMKnt5z/JybMyp2t4/35atE7l+IrsL2vFJRsTa3sRZb5EiwQFqlaeprpqwD4Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF83579A393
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/18/2026 14:25, Piotr Piórkowski wrote:
> Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:09 +0100]:
>> Incoming relay actions are handled by the relay worker, but nothing
>> stops it during the device teardown. The worker runs on the SR-IOV
>> workqueue, which is only drained in fini_sriov(), one of the last drmm
>> actions. A queued action may therefore be handled after other drmm
>> managed resources, used by the action handlers, were already released.
>>
>> Add a devm action that disables the worker and releases all pending
>> incoming transactions. It is registered before the CT, so it runs after
>> the CT is disabled, when no new incoming actions can be queued, and
>> before any drmm cleanup.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> This fixes a pre-existing bug on the PF path as well, so please add:
> Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IOV")
> and consider moving this patch to the beginning of the series so it can be
> backported cleanly without pulling in the rest.

I don't think it deserves a Fixes tag. Before this series nothing can 
queue the worker during teardown, as VFs are disabled before any PF 
cleanup, and the VF never receives requests from the PF. It only becomes 
reachable on VF with PF2VF_OFFLINE_PAGE introduced here.

>> ---
>>   drivers/gpu/drm/xe/xe_guc_relay.c | 20 +++++++++++++++++++-
>>   1 file changed, 19 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
>> index e528d95ba7fe..b37f71cf4a57 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
>> @@ -5,6 +5,7 @@
>>   
>>   #include <linux/bitfield.h>
>>   #include <linux/delay.h>
>> +#include <linux/device.h>
>>   #include <linux/error-injection.h>
>>   
>>   #include <drm/drm_managed.h>
>> @@ -34,6 +35,7 @@
>>   #define RELAY_TIMEOUT_MSEC	(2500)
>>   
>>   static void relays_worker_fn(struct work_struct *w);
>> +static void relay_fini_worker(void *arg);
>>   
>>   static struct xe_guc *relay_to_guc(struct xe_guc_relay *relay)
>>   {
>> @@ -366,7 +368,12 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
>>   
>>   	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_nr);
>>   
>> -	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
>> +	err = drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
>> +	if (err)
>> +		return err;
>> +
>> +	/* stop the worker after CT is disabled, but before drmm cleanup */
>> +	return devm_add_action_or_reset(xe->drm.dev, relay_fini_worker, relay);
>>   }
>
> One question on the teardown ordering: devm actions run only after
> xe_pci_remove() -> xe_device_remove() finishes. That means CT and
> relay->worker remain active while xe_device_remove() executes
> xe_device_force_wake_stop() and xe_bo_pci_dev_remove_all(). Once patch 7
> hooks up PF2VF_OFFLINE_PAGE, can an incoming request race with BO eviction /
> stopped forcewake in xe_device_remove(), or should the relay worker / CT also
> be stopped earlier on device removal?

We can't stop CT earlier, since xe_bo_pci_dev_remove_all() migrates BOs 
to system and that needs GuC submission.

I don't think we have a race there anyway.

First, the PF2VF_OFFLINE_PAGE handler doesn't take forcewake.
Second, it reserves the page in the VRAM manager under vram_mgr->lock 
and purges the owning BO under its resv lock, so it serializes with 
xe_bo_pci_dev_remove_all() like any other TTM user. On PF, the RAS path 
calls the same function from the sysctrl worker, which is also only 
stopped by a devm action.

> Thanks,
> Piotr
>
>>   ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */
>>   
>> @@ -806,6 +813,17 @@ static void relays_worker_fn(struct work_struct *w)
>>   		relay_kick_worker(relay);
>>   }
>>   
>> +static void relay_fini_worker(void *arg)
>> +{
>> +	struct xe_guc_relay *relay = arg;
>> +	struct relay_transaction *txn;
>> +
>> +	disable_work_sync(&relay->worker);
>> +
>> +	while ((txn = relay_dequeue_transaction(relay)))
>> +		relay_release_transaction(relay, txn);
>> +}
>> +
>>   static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin, u32 rid,
>>   				  const u32 *msg, u32 len)
>>   {
>> -- 
>> 2.43.0
>>
