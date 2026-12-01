Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09E4606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 08:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B9SbJ55Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6607D10E0B6;
	Tue,  1 Dec 2026 08:09:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6629910E0B6
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 08:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796112571; x=1827648571;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=njAHBKYKjq6hsBhVsme6/0d4/heeKD9oIWuseN2uQns=;
 b=B9SbJ55Ya6s6YKhgCQIwPWRGyaP1MivIA5PpUklSe89WmqQxxLL5wLn5
 BLUnmLTP3Xn1VJAhgwnvDQkK877Lc/lEV5S0H6ICsLfNr+B1k3f8BmYDF
 v4VmGrrK9uxE09VuYJYTogYZPh1S+2QpbDXWsdNQWe8HFj3Y0TjZblKqz
 XWQ9hx5IfD7mnU8yVQN6ggSKdKaBUaxCfpgBmdpvBtl/6XeOzKYi2VSbX
 9pJSTX2InxBqsd9FxBxS1zw+208z/3QfQf3srM5Xy5z4/dwcB9YKydOad
 UQVj+OM8hori4fwngaABhf2zxhJZUucR00FsiDk858j4rjqPGk8jZdn3v A==;
X-CSE-ConnectionGUID: siv68vq7RU+oRL5M0G/iFA==
X-CSE-MsgGUID: zz7wVbNmT+aJU34xhUHVkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4915714"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4915714"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:09:30 -0800
X-CSE-ConnectionGUID: 5LpOc3AMTpK/k/MlTOanmA==
X-CSE-MsgGUID: AIECVUGpQdKgDg27I+6ytg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13401174"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:09:30 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:09:30 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 00:09:30 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.24) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:09:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sIdDGd+grTBsMT05tBCD3CMuRHRwyzJu3EdumYRUN1daaeJWAC6ereX2uBHeJF3fbY2YFhS7bXNuXvphZI8ufkK0hOn7KhDI6XmulGjdspnn/EDf5jddrLBFOtwcGpIZci5aLVC1UJ+AqHSR+flf+Znzj93n4rGISGwMEiERpLgwVYCPEHVLpdTDjwTN+vp8PW0YngWABZkyYyQWI2pAEN305/zjHvfCQ+/YkY/JL3mf0qbP9XEA1bcULgLEqTNjkVqN1YEq/Z0c/X7myrF+4aPjipgHgwYXB5gh7QAjMMSDwo4ERxAtzXFI72nTmBIf60C83KMU0fIHRDQ0l3UwQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=njAHBKYKjq6hsBhVsme6/0d4/heeKD9oIWuseN2uQns=;
 b=Nvjh3vtuCcrakOb8P3piKxYViP/MlnUCiDX+eZpzBT5sxChgKmrVhb4gFLUOxScWNbw8SnGahWjtFrMAN4K++C9Ia4QiDp5FGapebBiJu43hAGC7A10jdfOgDPLxI26QqEvVr0SSWe3EHblKTO0klxffpodUmcl1eRfcYZCz9LIm3i4ycfNc/vBVPfdZd7mVPISmYIXUvAhJaMLNc78r4iyZOimg2Q8tDsDmk8K69WxESXZJqwWZBjvvAioTZTjbpmDAVpy4dTnVaVPb5S9g7lznusgSGCn0HNzf5bfyVEMLXfos5Gbm2QjCBszaLpwRXjex77EH/dgl48N/iaeW+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by EAYPR11MB9970.namprd11.prod.outlook.com (2603:10b6:303:2d6::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:09:27 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 08:09:27 +0000
Message-ID: <60b45cd4-1a5e-4fb1-ae90-f2769645f6f1@intel.com>
Date: Tue, 1 Dec 2026 13:39:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 01/10] drm/xe/hwmon: Initialize fan-control backend and
 table cache
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-2-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261130185050.36979-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0171.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::15) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|EAYPR11MB9970:EE_
X-MS-Office365-Filtering-Correlation-Id: 27be607e-dfe8-4ff2-ec00-08df4f826b2a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026135527099003|261026121527099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261026140227099003|261026130827099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: RcDrnlVHoFQdexFEqZjcXvxSsBfw159mhOnbhvEkIh3/fHs7n+pDwCceDcZN1mzyqC43DWXFB8bqwvbm2UJw7Ma+Rp8sugQudhl9Ch4qTkDYPyJrvLge7gU0Puc/xK77Kl/Sw2t65xpPqCbjUfBHSMAJobmvhLSzCoiXjf6KWV1Udcqk4o3rmaJ1n3rw7SWJFhYmRtu2dkYX/+ORSS8ujn8rNYhEOxm4wxmUQ/OE3ZUBq5Wif9okZFLACPe0oPslB9uV+JmkRQQttkc7wP1a+1yGjPEB/lnrpeXldvs0fva35dBihv/b55Xqy7rXsyO0F9T7HAYjWjs9on8FsofSaKUhJhrk0IIAoztvMK+ysHaFHrNKfVIC4hh+EYu3gz6P7C9hhOAYbj9NKI+C37vgz4zCI5JEuuYt3l4vNs20N2JYZ7wbYxwvuseFBdNJtkB3vvpg3MQsK0vIx9Ae1QOKpNgHNQvIFiB/JKoA2rRcIdGfMQW60xVp7yAynyLRmEQBYMICkbbGxyl0cM9ZrZqWZAb9uQvKsjERN7YTl5SASR/EAA/Kc5zv3BRrOfGKj+/qrusNc8ucpqyYNkrx8mwGKl7Wg1DVA2D7PGKLI6/ZURSv0qPi7ymQYrEZxE8g7PijnCcLXczZyWXD/praQAj6sa3JRFyhYF1NZ257ckq6mDg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026135527099003)(261026121527099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026130827099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S1JXZjVOZm1CSzVrSFAzbVltZFJmd1RYZ0RpWHB2WW5INGxqYWxFdDRLMm8w?=
 =?utf-8?B?NWJLY1RBbWsrQ0RqRUtRSi9qUGI5Q1YxN0FXM2hwRFRFTjFTWE4wd0tPZzhJ?=
 =?utf-8?B?SzR0LzNSRDBDVE9oWVRnb3VCdGN5QkdqL3kzelpCYko3KzNyb2ZYV1Y3bnBK?=
 =?utf-8?B?Q0N3a3JMWWFtbWhXTkdvU3JRM1pXNjFxcTR4QmhHbWVMczhyN3p4ZHlFazJS?=
 =?utf-8?B?T29vR3FnMHd3UFJhM2NwVVZhKyt5TTJWVTlENG9acWpYU2JwdmNiUWovUnB1?=
 =?utf-8?B?TmtoUVNMVlg4RkxOVmVBays3dEJwN1QyNFgzNExoMEJzQnF3Mk1iTkdQNlg1?=
 =?utf-8?B?dCthNGdoT0JtZVUxaXpubkpVSjA2SFZza0tOME9SdWFuWE9jdEZZVjRiSmZU?=
 =?utf-8?B?ZGRVM09OK0Z3Nmx3SFBjSW5iREtpalkxTTg5U05wMXpieUl6Z3hCakh6QkJ5?=
 =?utf-8?B?VDY5UkNxaEYwaTBUQ3FtSHZnb3V2d3ExcGVRamtaaFlsSEt5OGYwWUNORnpO?=
 =?utf-8?B?MmFyRDFoY0NtNFNac3NvNHBpQmJ3MFduM00zVjFTTEhDdlVVTlVMb2s4eUZU?=
 =?utf-8?B?TDJXSFJmMVJvZ2tDc0dESnp0cjgyenBKM3k0Y1Z6TVFQa1owWnIxY1BpaXJm?=
 =?utf-8?B?ZFpsSjBlM1haMldGT1JtdDZYdzBKT0tiYkNSZXphZTN6WUJMbVdJenhmZk0v?=
 =?utf-8?B?YmZTa3RJZkU2a1pFbncrVEZnN1pIa1dNMFMrN0N6Nm4vckU0dU5ONW1mRDZN?=
 =?utf-8?B?Q0o3SVgwbFNLWkFGUXZjSjBDL0tUTERkMmRvNWxubnZlSTVZLy9HMTkyc2Qr?=
 =?utf-8?B?WFpyWVJ2WGpoTlZLK3RlblZFUFlWQWZlUEhkUWtVNXgwVjU0VGVZL3pjSjBr?=
 =?utf-8?B?ZVViS04vV1hhY3hRT3NHZmZzbUF1OTR6bkp4S21DQlZGZ3lMU0p0b244bDJj?=
 =?utf-8?B?VzFvbXJXTE1qbzErZFU2TGZoVTM5SnYyaTE3dnFmRWRJY0xRS29JL3lJUGc0?=
 =?utf-8?B?ZHpSRUV3ZzVNaVZubWQ4aXVLaEZQRDQ5VFN1ZHpsc2drQzRMaWlndTIxK0x6?=
 =?utf-8?B?OGcrM3FubFdBY0xlS1d2eXFRclBwcGRldzBIandwMGpReWlYMGJXcjFRMWs3?=
 =?utf-8?B?aEoxdWhhbHpHNVpkenFFa3dHZnNhVEVVOUs5RlkycjNSWFlRUjZrenhYN3Ux?=
 =?utf-8?B?ZEZDMnZIMGNHeE9xam1vV3dHR0hkYytuSFNRQldGYlRUUlZ5WENMdUpBeENl?=
 =?utf-8?B?ZWM4OTNndGhKMThSWUJWcjBSMWhWR2hUeUhwbXlkeldOdlJEelFhVHV2YlRo?=
 =?utf-8?B?QjU1SnhrelZDQlBocGtLTFFnOUpmZW9KOVl4OTdVdG1LUVlBQVlBTWc0TXYr?=
 =?utf-8?B?Z2ZrMWVaSkFCUWFTc0UwNlVEKzg2YXRhMDhYZDgxbXp6aThITFB3VWxDZmw4?=
 =?utf-8?B?c1N4NUdmUkR0SExzdHBWNEx5QzdIckorUzZkRnA5VGp0cDV4YTNUQjBKSk00?=
 =?utf-8?B?dFg2LzdlaEZZQ25KSm5JZm1kVmFGZ1luVDIrdDNIMnQyeUduZnVKUFhIZmRo?=
 =?utf-8?B?dEFoSUhOTVJlZzBtUEtQYnpVK2tsdytQTTN4L3l6ZGlhVUNCNVZSbnc4Rm56?=
 =?utf-8?B?d3VUUDljRmNHdW4xTnJuOVBlVzdramxOdlRFNFRnbC91QmNneC9CSWY1L2pL?=
 =?utf-8?B?T0FNaUVVNGtVQjF3aERCcHdIZkVLUVRSNlB4RzlqVk1QNmRraWV4NGFPSmZL?=
 =?utf-8?B?SSt2bGVrSWlvWmJHaWQwWmZWcS9lQ04xU1QzdVpEc3ZMU3R0RExtSFZndEtM?=
 =?utf-8?B?aEcwWm1tZmVEcUE4eExacFJaMXZvUWFLamxxUGxkQ3Q2WkhTVWJzZStwaENZ?=
 =?utf-8?B?dDltaFNOSUcxMUhlUmUrUmhRd2FObk8vR2Z5aXRpeE9naVJlUkdveDNFYmxW?=
 =?utf-8?B?RW8rcGNDT2IrMGZMc1c3elJ5cnp1N0NoNU05WVV3MGpNY1JGcXlab0RSMXlv?=
 =?utf-8?B?ZTgwVUtyaVRodHFvMlMvcmpUV0tRRTRqN1NRRVo2LzBwaDFVc3ovaVlUakNi?=
 =?utf-8?B?dnVGbnBNWTI5WUF2NDlNdGdSWVdTQ2RBY2g3MFo2eUpOZldVMmJjcFdwL2w4?=
 =?utf-8?B?MnUyNnNadWUvanUwUXFLY3kwTHUreWxlOWpPK25IVGxEV0tQbGRKQTcvbUxW?=
 =?utf-8?B?RkJNczN3ZnFWaFp0MDlGRDZQR1dKTXh4dGxyRkp1S1lwNW1odXdUNys0VW9T?=
 =?utf-8?B?dUpuWXgwb1hZSGlEUWhBOXkxcVFMMmxGUVA5aGpCbGNnUmh3NFVXOE92d3lD?=
 =?utf-8?B?MFhXcmgzU2RacHdULzN1OEhEZU5TVDV2Vmx1WFFwTGp0eEhGRzZiZlR3a3A4?=
 =?utf-8?Q?9Besh6ila2/j4KG0=3D?=
X-Exchange-RoutingPolicyChecked: nPrZACLkfL+lHsC7IAQLGg2obGQ0swYh+sInhGp6v2AXcUjZUfWNVUrwNUxlsP6IvLDnSh9cxy7dTbHZ0qBmVLGztLXzEpXP/pal/LIMYHw6/tq6EADJbXIDFHZuzknQcEOv0cLjcfqx3NvEw+Nj0+/m9mGDBcit8BaGduuo2wZ6y0oLe5VS5RET7iF50ZEzrRb2q4z170UZJ0LT4Dn/eKBoGNFJtgWeyzwlscq4/zv/z4cjBisqNagbL61eJr+RA2Mbl+Zt0LWf/hQ4QYRFkBBGMw8aSBOdGC7zq+zvNggjtUf4mffbvXqdetngNp5mORtloFKsGT0Gk3wKsO9IjA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 27be607e-dfe8-4ff2-ec00-08df4f826b2a
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:09:27.3159 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mmV5W/WRsinfjvAZrLtSLBRwSiEJqXtxgip+oQ3ScF/5FUKyjIrbk1U7vjjmln0Uwql9ULd7Bu7Ln9qo/qmBjw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9970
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


On 01-12-2026 00:20, Karthik Poosa wrote:
> Initialize Xe hwmon fan-control support by detecting enabled fans,
> reading stock fan control points and min PWM.
>
> FSC_READ_NUM_FANS returns a bitmask of enabled fans, so use it as a mask
> when exposing fanN_input.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>
> v2:
>   - Avoid user table initialization during probe. (Badal)
>   - Move unused code to appropriate patches.
>   - Use xe helpers for dmesg logs.
>
> v3:
>   - Rebase.
>   - Refine a few debug log messages and comments.
>   - Update xe_hwmon_read_fan_control_info() to return on any stock table
>     read failures.
>   - Avoid returning when num_fans is 0 in
>     xe_hwmon_get_preregistration_info(), ensuring thermal mailbox
>     initialization is not skipped.
>   - Remove XE_PCODE_FAN_CONTROL_TIMEOUT_MS which is unnecessary as default
>     timeout itself is now 10ms.
>   - Use xe_pcode_read() instead of xe_pcode_read_timeout().
>   - Rename fan_control_point_count to point_count in struct fan_table.
>   - Resolve kernel-doc warnings.
>   - Add valid check for stock table fan point count.
>   - Use the fan-enable bitmap reported by FSC_READ_NUM_FANS when enumerating
>     fans. This avoids assuming contiguous fan indices and allows masks with
>     gaps to be represented correctly in the hwmon interface.
>
> v4:
>   - Clamp unsupported fan masks and oversized stock tables instead of
>     failing initialization. (Soham)
>   - On stock table read failure, mark that fan's table empty and continue
>     with the remaining fans; fan_input stays visible. (Soham)
>   - Clear fan enable mask and min PWM on pcode read failure. (Soham)
>   - Fix FCP_INDEX() type safety and clean up macro usage. (Soham)
>   - Use xe_hwmon_pcode_read_fan_control() for fan mailbox reads. (Soham)
>   - Fix kernel-doc for fan_table_type and nested fan_table members.
>   - Skip min PWM read for fans without a stock table.
>   - Make xe_hwmon_get_fan_enable_mask() return void.
>
> v5:
>   - Remove min_pwm as it is no longer supported by the hardware.
>   - Change xe_hwmon_get_fan_enable_mask() return type from void to int.
>   - Copy the stock table to the fan info only if all points are read
>     successfully.
>
> v6:
>   - Avoid the err variable in xe_hwmon_read_fan_control_info(). (Soham)
>   - Maintain alphabetical ordering for #include "xe_printk.h". (Soham)
>   - Fix parenthesis alignment in xe_hwmon_pcode_read_fan_control(). (Soham)
>
>   drivers/gpu/drm/xe/xe_hwmon.c     | 161 +++++++++++++++++++++++++++---
>   drivers/gpu/drm/xe/xe_pcode_api.h |   4 +
>   2 files changed, 150 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 717845b7e6a1..508219b2d604 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -20,6 +20,7 @@
>   #include "xe_mmio.h"
>   #include "xe_pcode.h"
>   #include "xe_pcode_api.h"
> +#include "xe_printk.h"
>   #include "xe_sriov.h"
>   #include "xe_pm.h"
>   #include "xe_vsec.h"
> @@ -139,13 +140,51 @@ struct xe_hwmon_energy_info {
>   };
>   
>   /**
> - * struct xe_hwmon_fan_info - to cache previous fan reading
> + * enum fan_table_type - fan table types tracked per fan
> + */
> +enum fan_table_type {
> +	/** @STOCK_FAN_TABLE: firmware-provided fan table */
> +	STOCK_FAN_TABLE,
> +	/** @USER_FAN_TABLE: user fan table written through sysfs */
> +	USER_FAN_TABLE,
> +	/** @FAN_TABLE_MAX: number of fan tables tracked per fan */
> +	FAN_TABLE_MAX,
> +};
> +
> +/* Check if a fan is enabled based on the fan_enable_mask got from FSC_READ_NUM_FANS. */
> +#define IS_FAN_ENABLED(hwmon, fan) ((hwmon)->fan_enable_mask & BIT(fan))
> +
> +/* Maximum number of fan control points supported by each fan. */
> +#define MAX_FAN_CONTROL_POINTS	10
> +
> +/* Fan control point index: bit31 selects fan table type; bits30:0 control point index. */
> +#define FCP_INDEX(table_type, point_num) (((u32)(table_type) << 31) | \
> +						((u32)(point_num) & GENMASK(30, 0)))
> +
> +/**
> + * struct xe_hwmon_fan_info - cached fan telemetry and control state
> + *
> + * Each fan keeps the latest tachometer sampling state along with two fan
> + * tables: the stock table discovered from firmware and the user table managed
> + * by hwmon sysfs writes.
>    */
>   struct xe_hwmon_fan_info {
>   	/** @reg_val_prev: previous fan reg val */
>   	u32 reg_val_prev;
>   	/** @time_prev: previous timestamp */
>   	u64 time_prev;
> +	/** @fan_table: fan control tables */
> +	struct fan_table {
> +		/** @fan_table.point_count: number of fan control points */
> +		u8 point_count;
> +		/** @fan_table.fcp: array of fan control points */
> +		struct fan_control_point {
> +			/** @fan_table.fcp.temp: temperature in degree celsius */
> +			u8 temp;
> +			/** @fan_table.fcp.speed: fan speed in percentage */
> +			u8 speed;
> +		} fcp[MAX_FAN_CONTROL_POINTS];
> +	} fan_table[FAN_TABLE_MAX];
>   };
>   
>   /**
> @@ -194,6 +233,8 @@ struct xe_hwmon {
>   	int scl_shift_time;
>   	/** @ei: Energy info for energyN_input */
>   	struct xe_hwmon_energy_info ei[CHANNEL_MAX];
> +	/** @fan_enable_mask: bitmask of available fans */
> +	u32 fan_enable_mask;
>   	/** @fi: Fan info for fanN_input */
>   	struct xe_hwmon_fan_info fi[FAN_MAX];
>   	/** @read_power_limit_from_pcode: pcode accepted power limits write for the channel */
> @@ -1084,17 +1125,105 @@ static int xe_hwmon_pcode_write_i1(const struct xe_hwmon *hwmon, u32 uval)
>   			      (uval & POWER_SETUP_I1_DATA_MASK));
>   }
>   
> -static int xe_hwmon_pcode_read_fan_control(const struct xe_hwmon *hwmon, u32 subcmd, u32 *uval)
> +static int xe_hwmon_pcode_read_fan_control(const struct xe_hwmon *hwmon, u32 subcmd, u8 fan_num,
> +					   u32 *uval)
>   {
>   	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
>   
> +	return xe_pcode_read(root_tile, PCODE_MBOX(FAN_SPEED_CONTROL, subcmd, fan_num), uval, NULL);
> +}
> +
> +static int xe_hwmon_get_fan_enable_mask(struct xe_hwmon *hwmon)
> +{
> +	int ret;
> +
>   	/* Platforms that don't return correct value */
> -	if (hwmon->xe->info.platform == XE_DG2 && subcmd == FSC_READ_NUM_FANS) {
> -		*uval = 2;
> +	if (hwmon->xe->info.platform == XE_DG2) {
> +		hwmon->fan_enable_mask = GENMASK(1, 0);
>   		return 0;
>   	}
>   
> -	return xe_pcode_read(root_tile, PCODE_MBOX(FAN_SPEED_CONTROL, subcmd, 0), uval, NULL);
> +	ret = xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_NUM_FANS, 0,
> +					      &hwmon->fan_enable_mask);
> +	if (ret) {
> +		hwmon->fan_enable_mask = 0;
> +		xe_warn(hwmon->xe, "failed to read number of fans, ret=%d\n", ret);
> +		return ret;
> +	}
> +
> +	/* Check if fan mask exceeds FAN_MAX and log a warning if it does */
> +	if (hwmon->fan_enable_mask & ~GENMASK(FAN_MAX - 1, 0)) {
> +		xe_warn(hwmon->xe, "Fan enable mask exceeds %d supported fans, clamping\n",
> +			FAN_MAX);
> +		hwmon->fan_enable_mask &= GENMASK(FAN_MAX - 1, 0);
> +	}
> +
> +	xe_info(hwmon->xe, "Number of fans detected: %u\n", hweight32(hwmon->fan_enable_mask));
> +
> +	return 0;
> +}
> +
> +static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
> +{
> +	int point;
> +	int fan;
> +	int ret = 0;
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct fan_control_point stock_fcp[MAX_FAN_CONTROL_POINTS];
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		u32 stock_fcp_count = 0;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan))
> +			continue;
> +
> +		ret = xe_hwmon_pcode_read_fan_control(hwmon,
> +						      FSC_READ_STOCK_FAN_CONTROL_POINTS,
> +						      fan, &stock_fcp_count);
> +		if (ret || !stock_fcp_count) {
> +			xe_warn(hwmon->xe,
> +				"fan %d stock table unavailable, ret=%d, point count=%u\n",
> +				fan, ret, ret ? 0 : stock_fcp_count);
> +			continue;
> +		}
> +
> +		if (stock_fcp_count > MAX_FAN_CONTROL_POINTS) {
> +			xe_warn(hwmon->xe,
> +				"fan %d stock table point count %u exceeds maximum %u, clamping\n",
> +				fan, stock_fcp_count, MAX_FAN_CONTROL_POINTS);
> +			stock_fcp_count = MAX_FAN_CONTROL_POINTS;
> +		}
> +
> +		xe_dbg(hwmon->xe, "fan %d stock table point count is %u\n", fan, stock_fcp_count);
> +
> +		/* Cache the stock fan table for later use. */
> +		for (point = 0; point < stock_fcp_count; point++) {
> +			u32 fcp = FCP_INDEX(STOCK_FAN_TABLE, point);
> +
> +			ret = xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_FAN_TABLE, fan, &fcp);
> +			if (ret) {
> +				xe_warn(hwmon->xe, "failed to read fan %d stock point %d, ret=%d\n",
> +					fan, point, ret);
> +				break;
> +			}
> +
> +			stock_fcp[point].temp =	REG_FIELD_GET(FAN_CONTROL_POINT_TEMP_MASK, fcp);
> +			stock_fcp[point].speed = REG_FIELD_GET(FAN_CONTROL_POINT_SPEED_MASK, fcp);
> +			xe_dbg(hwmon->xe, "fan %d stock point %d: temp %u C, speed %u %%\n",
> +			       fan, point, stock_fcp[point].temp, stock_fcp[point].speed);
> +		}
> +
> +		if (point < stock_fcp_count) {
> +			xe_warn(hwmon->xe, "fan %d stock table incomplete, expected %u points, got %d\n",
> +				fan, stock_fcp_count, point);
> +			continue;
> +		}
> +
> +		memcpy(fi->fan_table[STOCK_FAN_TABLE].fcp, stock_fcp,
> +		       stock_fcp_count * sizeof(stock_fcp[0]));
> +		fi->fan_table[STOCK_FAN_TABLE].point_count = stock_fcp_count;
> +	}
> +	return ret;
>   }
>   
>   static int xe_hwmon_power_curr_crit_read(struct xe_hwmon *hwmon, int channel,
> @@ -1632,17 +1761,12 @@ xe_hwmon_energy_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>   static umode_t
>   xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   {
> -	u32 uval = 0;
> -
>   	if (!hwmon->xe->info.has_fan_control)
>   		return 0;
>   
>   	switch (attr) {
>   	case hwmon_fan_input:
> -		if (xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_NUM_FANS, &uval))
> -			return 0;
> -
> -		return channel < uval ? 0444 : 0;
> +		return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
>   	default:
>   		return 0;
>   	}
> @@ -1876,11 +2000,18 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
>   		if (xe_hwmon_is_visible(hwmon, hwmon_energy, hwmon_energy_input, channel))
>   			xe_hwmon_energy_get(hwmon, channel, &energy);
>   
> -	/* Initialize 'struct xe_hwmon_fan_info' with initial fan register reading. */
> -	for (channel = 0; channel < FAN_MAX; channel++)
> -		if (xe_hwmon_is_visible(hwmon, hwmon_fan, hwmon_fan_input, channel))
> -			xe_hwmon_fan_input_read(hwmon, channel, &fan_speed);
> +	if (hwmon->xe->info.has_fan_control) {
> +		xe_hwmon_get_fan_enable_mask(hwmon);
> +
> +		/* Initialize 'struct xe_hwmon_fan_info' with initial fan register reading. */
> +		for (channel = 0; channel < FAN_MAX; channel++)
> +			if (IS_FAN_ENABLED(hwmon, channel))
> +				xe_hwmon_fan_input_read(hwmon, channel, &fan_speed);
>   
> +		/* Fan control tables initialization */
> +		if (xe_hwmon_read_fan_control_info(hwmon))
> +			xe_warn(hwmon->xe, "Fan control tables are not available\n");
> +	}
>   	return xe_hwmon_init_temp_info(hwmon);
>   }
>   
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index f05846931059..387885760205 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -87,6 +87,10 @@
>   
>   #define   FAN_SPEED_CONTROL			0x7D
>   #define     FSC_READ_NUM_FANS			0x4
> +#define     FSC_READ_STOCK_FAN_CONTROL_POINTS	0x5
> +#define     FSC_READ_FAN_TABLE			0x7
> +#define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
> +#define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
>   
>   #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
>   /* PCODE_SCRATCH0 */

LGTM

Reviewed-by: Soham Purkait <soham.purkait@intel.com>

