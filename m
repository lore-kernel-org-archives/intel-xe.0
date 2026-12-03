Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09A2606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 05:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XcfBNokg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75E6110E0A4;
	Thu,  3 Dec 2026 05:34:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07D5A10E0A4
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 05:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796276037; x=1827812037;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=YXNH4TnmsgZZrxzpXWpOzDIWM3482XejATJXzYHaAN4=;
 b=XcfBNokg9Sdx701YlmtvD50YjQY349AjnyJMGYpxfkPq06fNlU/mQJcT
 P3UoAbvviQYVvgcHd4lhbazfIAgZYXjrnQGt6ERofpTz4SsR0iT2e21g2
 3RsFNJ1vphfT21LpUu1dMuyzz6kozWKmVzFRd9Atug8B3teBtslZGQFD+
 IWqS8RMiCie/uIheDcF6my8YWKgnfjI1JqjSxhk1dAjmazXGIUUpAO666
 uOgqhFd0mdNidH5fqES84Pkh7/3FV5pMDatCJtofNbSERDx8hCqNh9byz
 Z+B1dDt9hV01hBMpl8qCVXQfkp6lSz5hG7PzJgwbTb5Yaa0r0/QlQ1fnk g==;
X-CSE-ConnectionGUID: z7aggIPJSB+YATbywD6IYA==
X-CSE-MsgGUID: Dj0rgofWRiym0Z7TRuYnsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5323948"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5323948"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:33:56 -0800
X-CSE-ConnectionGUID: C8l0Y+QDT+eYD3lGNrbJyA==
X-CSE-MsgGUID: trKzYPA2RXWHjJlipDx+RA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13909976"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:33:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:33:55 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 21:33:55 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.14) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:33:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kCnybtR5cNso7jTw/LELA0AXOiIzJzIEgZjE8pdI4WQYZz1fzEOMuySyDyluaiGh78GTIFNs4SqX1KzmKKnGWfay53bHE5Ow8I9X7M+oUXAvWwAoR3lhT85heIkcgFyYP8rW+oFBO6uhGSsI0uhOub5u7om8Omg/PpFY245BKCtCvVmjVMr4l2Rw7VjPNOX35tVoUitDtfOYFuetkwsLSKFMDjTnVxpjafGIRYBAtxKEAgru5CeJLXeEgJOoOqqJ7taHge1MpVodiHp4JaAF7FXlSm6QL/eGwQpkc6XxqU7U487GyKVgxEHWntJqUaGYOAJDnnNhe7lSHTed4tRX0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YXNH4TnmsgZZrxzpXWpOzDIWM3482XejATJXzYHaAN4=;
 b=ApBgptRW/vQtcLmsbHw9f0rw1kABkEZtNJjECRdpLxIrL2piS93lSqsp/y7nDaUsYgRmvhOHcE5n5wzLvZ9u1nWwZJAq8e6Mefrr+8ZJcaZ70PmlG6Comk9B8m9wIkgCLYGZyIccIpq/TWhhCfB1VeeDth64XzaI6f0InRPNBfWDTePE2xPyvrovhRyA/LpJZuOdOit67zzeQRS8eZoerzJPTchmHZaNLFyDEUB7YMlaaPaS2QcE6YXTXyvvsWFUuiwXf1wnh2DD6iQf/G3yg8WFKseqHeL7B1tp25zs0wbz7E1rnjjc7mG4svGjsv2M0eM/9oF4mY4wiQ6mxsupkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SJ5PPF33E90C8BE.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::81f)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 05:33:52 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 05:33:51 +0000
Message-ID: <323ecd49-d53e-49ac-b127-c66fcbd8c12f@intel.com>
Date: Thu, 3 Dec 2026 11:03:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 4/4] drm/xe/ras: Avoid duplicate logging for recurrent
 DB-ECC errors
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-10-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261202115714.2320298-10-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0004.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::16) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SJ5PPF33E90C8BE:EE_
X-MS-Office365-Filtering-Correlation-Id: 656e1524-c010-4179-2d78-08df50ff0359
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|56012099006|10067099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003|261022105027099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: dBdQrljLUh/Xxx8Sgy3hCTTdQedxZmeBZo02MhCiLHjkdEQqhfq2+tPlyVlckxVK5ptHAZR3ohC9X6PtnvJbL6seeJqvLYrH4j0bgZAwcvTDq5SfrQXebRNsGy30+9Mq2/VsA84MV+VbM63uXmJnUG4rA2NeqKbFY+Pjs3oELDzqMYgbwDiJO5kgujlt8ayyRxKagnIj039jjImMkewiX9Izx0iZNfBlSYI+DJWtTPrB+pyynkxz5q3DGvlpPnmfUb0Bp0Fy7Yk3HK3xJRuWHggNjwHidq52oqcw5DLKiQd43xF4Iy3OZKz8lNmlWKZIdiiScyIRWNcmChiJo8BlFKndXRq8mWrol6gno1R7S8mRJiBdVYjyDYVi2QCI5kD9h4OvoP405XHzdZ8haFTCtl7ODV/9iN+qLjge7MJJNPwV7iybOWIS8tChxIUiEDvxsNT5OOtlvJTf9/NtuXT+Xvq3Wp5TfcKxNhb3tNLfiijr5/3nnBB6P9xZG8FQAWAv27LHhQ6oqdSHKb7upheIyiqLPb6zYMNZivNQENYY81PZ0NFXwCuzyweI995ycyi8PK4Ok/wMG0DLoVtLXncbtKXrdqAZ2MEqYI19wk2WFq43RQsgytjATFMjYENjnQAa05zVAHcSeyGo6TfNnL3uYplMm+U0MRG9qECSbH4e8PA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(56012099006)(10067099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261022105027099003)(261102123227099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dVBuT3JTUXgxR0JEMG9NaXV4TlMzeUw4QlFXUlFrYTFsNWFxRGVOZkk4OTlt?=
 =?utf-8?B?UmFSdEhYR3BoZDlSRXpxL1YwL3RwdTIrMjVCTWQ2U0V3dm8vMXBlem4xWGZM?=
 =?utf-8?B?b2o1NHB0OGNKUXNmNThMUVc2ejlnWS9yTU8wTFpDL241YWhuaWxMeHFZbUha?=
 =?utf-8?B?L0xnZnczeHVFdDVuY1J2T2lTVFovMDJkZytTZkY2V1lqVmJ6eE00eUpXbU9B?=
 =?utf-8?B?OGthSG1zNDRqTlVtb1FpTExvSUd3RWltcitOWXlFaUxUbXdBNlNqa3VMeEZY?=
 =?utf-8?B?cEJzSFBoemU3OHI1elViaG5qV0lOdkxLYm9YUytYUytPcEhLYkh1ZWpSazVZ?=
 =?utf-8?B?U09uQXB1blE2b1hVa3F3c21IVVBXZVNZeFlDSk85aUVENzNDa28yTkVVZVVC?=
 =?utf-8?B?YUNZK1RWKzJ1Q2JuSG1Xb05OTmYrTDlyaThvdStTK2MzK09PbGFWeWxjSHNR?=
 =?utf-8?B?TWxtK2o2R1hoT29uTDRlbFZqU2xwWEpOMGFoSjM4eXpzcGo0TlROL0tqRmZL?=
 =?utf-8?B?MEZEWlpKWkE4WGdWY0hXQVBqMzB0WmI4a3crZ2N1QjlpUmNvQTE5dFJpZzNw?=
 =?utf-8?B?NU9LNXlyNndvZUpuQzRvY2cvamozTFJ5VThBbVZsRkp4SEdMVC9waWVVOVRl?=
 =?utf-8?B?enVMU2dUM0lQRHRDN3lGR2tVZ3dFYlVienVSVHhramw1ZkJXNlR4TlA0RXNV?=
 =?utf-8?B?SVZNRDd3WGdzUXY0bk5sU3podVlTS01hT2k4NzlRSEtpT1JIWEQ4bldZTVNX?=
 =?utf-8?B?T281TnVFNXdTcWowUDJ0Q1hTZ1g1MVZVNmIwSXRqQnJFaGlONjNhSlJ4TjFr?=
 =?utf-8?B?K2o3ekprMDdqWGc3V1dSTVhSbTJiMG1lRDNBWE1jTmhqMnlsYmJvbjNnRFV0?=
 =?utf-8?B?WWlrWUFaLzBwQ2I1V2J6bGdJZDdvaXVmUFVlY2NmNGs1ektjVzBsOU9oenJ2?=
 =?utf-8?B?MW4vM3E2clZnREVKRCt0ZVczcS93ei9IMmdFV3AxNXY5OUVNNjhoLytvTEt1?=
 =?utf-8?B?aVF4YXE0UURlZ1NwOEc4Y1hWdDZuU0F6bW1ZbUprZi80eUZZd0w1ek1zZy8v?=
 =?utf-8?B?Z1hqeW1pU2lZZzlYMy81dzhVdWFWYnJiYU51N3FidmpXT2UvUDBPcytIV3gy?=
 =?utf-8?B?V09sblFnNE9OTk1JRndkZk4xeEVqc0xqRWgvL1BEdjFudjMyTnIvYkdEcGNB?=
 =?utf-8?B?aGd0NFNUdlEzRnRRRlNqSkRxU0wyWnRzVmdNVXF4TnYxZWFiT2c5SGhPZUpo?=
 =?utf-8?B?ZS9WbDM5VHEvVDFGaXFVWXMxOXhneFVtMVViYW53ajJxME1MZUlaVnovNXZI?=
 =?utf-8?B?UEZKYzRoR0thUTRTWGJ1cytwVXY5UnlBN0MvQis2eStpMFJjeUg5b1ViY2JF?=
 =?utf-8?B?Zzkyc3JYbmI5dnE0Qkp6czFOdzRmYTlIQm5hTkRtZHRMYklaOGdJYXNmakFB?=
 =?utf-8?B?czBOZmtMU0dtUTlHSUpSMXFuNmllWEVCVm1aTVo3WUpGTS9MbURRUFRLd2Rs?=
 =?utf-8?B?SUgyVDdXeUQreGZmdCt1bWZZNndONElIR2RFejVwUDUyUnU5cEZlMWVXN1RL?=
 =?utf-8?B?MkFBakVoU3BPalk5Ym5odzBBc3ZPdXptazhqM2loNWRRRmVuWHVkNHl2Y2JK?=
 =?utf-8?B?dXJhL21Gc0w2T21lMGJKKytxUmtNSzcxa2tNdFgydTVmQm9DbmNBWWJMMWhx?=
 =?utf-8?B?VWdwYmpad0lET0VlQTdQSFBYaytTa0MvOVZBcWxlYUxDaTJiKzBDd2lVdkY1?=
 =?utf-8?B?V2UyTER3dTJWVEsxZ0lKVmtEZUF0UG5ZdHFnbjNhR0lpOGhtTUQvZDUyUDZi?=
 =?utf-8?B?a0lpZDRZblU2OFEvMUoxM0pPSmI4RklsQlZaMmpOWjlpRHErWGJVMHVKaThN?=
 =?utf-8?B?akxDNlZXMFJZc0JqQ05DaXQxekNvQm5yeU1jdkUydTBTakR6RDZINW44Q2Fn?=
 =?utf-8?B?TDJ4c1A3ZmFOTnhFcnpvTHRXL0JHTnJsaEVISFZNdzNHdzQ5aHFFWmJkSE9z?=
 =?utf-8?B?UkxUNUF2K0dERnVlT0VtNWlaR1RrZzhJbTZvTHNOSCt5czc0MkdRS3AwTWx1?=
 =?utf-8?B?Ly9ycXJGUjNFdHIxdy9XUE9mUStMLzlXVXBQSE5CS1o2aGp3UFRoeFgrSGxo?=
 =?utf-8?B?c2padW1OQThCR0VocmhrTHBQWEpmdnM1Tk1lZmlCVzRuNmRFUmZoTE93aFoz?=
 =?utf-8?B?cTZNSFJENkUxOFhmNHR2SDlxVEdMcW5TWmp6YjJpcUtzTHlxOXcrSklDOTdn?=
 =?utf-8?B?Vyt6bHppdHlodTdUTytPeG05YVZvZk1CenZCekVMc0lsWE5vUnliZXdzSnR2?=
 =?utf-8?B?K2sxOWlsaUVHam9lT0tTazYzMDdKMTlwalhsK0Y0bTNLak16eTFjZz09?=
X-Exchange-RoutingPolicyChecked: eudTem4HhMtNg2K78XYR2JP5YVmyzWJC8s1SpLM+zpgndWSSYN9dC4l7K/ctJIXBo5EMQFmxV64FHrDDHS58stJXHRZ8msw6mpMnjDI4dbhrme63JomiukCpUOAElpW22pOSafHXrOFJFtFAeMQqG4y+wgxZ6/IFLBGQ7iIgL0oypZmirI4QfMKIWZXQvX6lw10eOvXEjItWAzzg8cHAoRjfMyJQ8ppQ5dIj2VOcYiW9OyNw0s+wkBFo9ofl6sdR96kV9/q1v+Jv514MnXbxbT18vcIfPRh6WpfD+Gzg72oo1HlU/m3iMjtsPAg2jB8HPHSs+i+kO+8GyKQrTVxapQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 656e1524-c010-4179-2d78-08df50ff0359
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:33:51.7081 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qh4IUjdesJSr06i1sW36UWdCPtp4TD/JjSk+Vx8dAERQ6f638GrDG/EhDo3iqIKNo/C3hn9kpitZF6ESUqTEag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF33E90C8BE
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


On 02-12-2026 17:27, Mallesh Koujalagi wrote:
> Repeated DB-ECC errors on already hard-offlined pages can generate the
> same log message and CPER record multiple times even though no new
> action is required.
>
> Suppress log and CPER emission when the repeated error is handled
> successfully. Continue to report failures as before.
>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index b92295539499..a36d3ca95fbd 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -655,6 +655,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   {
>   	struct xe_ras_memory_error *info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> +	bool recurrent;
>   	int ret;
>   
>   	/*
> @@ -691,11 +692,13 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			break;
>   		}
>   
> +		recurrent = is_recurrent_db_ecc(xe, arr);
>   		ret = handle_page_offline(xe, info->sw_address, true);
> -		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> -			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Double-bit ECC error detected at sw address 0x%llx\n",
> -			    info->sw_address);
> +		if (ret || !recurrent)
> +			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> +				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> +				    "Double-bit ECC error detected at sw address 0x%llx\n",
> +				    info->sw_address);

Move this to switch case.

is_recurrent_db_ecc will not be needed

You can squash patches.

Thanks
Riana

>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
