Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2450B606A330
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 01:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tsr8Bki1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD9D310F790;
	Tue,  8 Dec 2026 01:00:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAFC910F764
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 01:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796691605; x=1828227605;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xFu4WgzuNRZMXo8rEbYvf/bxArHeGgft9nsbBA76vj8=;
 b=Tsr8Bki15FiylIDAz98uiMb+/nfXuZ2CvKrAmTyK0pUgTnjPTEtQlQlR
 vxKyunJHPIIu4eCMX41oxjgPSpP6KaL+vEh4+F1hfhRSpIBnoAndNV2qi
 RdbqlTzCrMekqMnbW9qv5HiMg+6mkyIk9XmujgfQwrRj/A9OcysHw932p
 69o6F74G8UnYHWaTrIFz0wqRU9wSnZAhoC7jVffelrAZU17ZL7wL/Z+y9
 GnEJaEUh/nTJnkNheNgvaHbcJiyI27LUjjKYsUX7FXZRUjgWmWjbSzdQX
 ivG6BwFKKznNvHkzpJBmwMESJ1d37FjQhJso6JCJdGrir35Um7FjBB5ru w==;
X-CSE-ConnectionGUID: kwrIsH8ZRXa1HvOGyTBJxQ==
X-CSE-MsgGUID: nMM+nOFBRGWVfKJu/XWk6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5668272"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5668272"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:00:04 -0800
X-CSE-ConnectionGUID: YzovEJT0QWaibHqPP+f7YA==
X-CSE-MsgGUID: 5U9YeUqXT9yhgs+SiE9QFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15363237"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 17:00:04 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:00:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 17:00:03 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.25)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 17:00:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tBzKx+vX5wGP3rg1nyLo2c4zR0fraVCY0H5a8A+HpO/b/kGEM0OPqlinmKcB7K+3Va/CWLuvgu20aCcwuhT+aI2GQWuHBC/taD+FbBcBvlB3TJtFdxtQHogu979yjDuRailfvCOJ7HWqQgqyaJMRM60E8tnPCWTRwRPu/jfQThbUMTnqMDYxRhWxQFArO9Qea4xtJt2/0+AR+dfl3Umy2aVfPORhMKQmJQgB94D6hnSBNoNJN3gfPTWSmFX2zIzj0IfExWknQdAG+V2MJiKohfT4issdOEQPMcJOOmHe8JL1SIccK5z1WpXlkwaR57cN0UyTcR2eiKX4derdQ8AKsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xFu4WgzuNRZMXo8rEbYvf/bxArHeGgft9nsbBA76vj8=;
 b=eow4ifN2CiKyEpLa7I+5VLZQYa6HZN1VkjfZjq0GgsYX2NWusBdLKd6geCd8NrvA7CuTcHGkUT0VOWVTI0xHDIZtfWyRBqZaBWOqfzxpQZyaucdi56QtDLPHStm309AwnOPypj9BnYd43EFvTuwGNcqJuDa2vBR1mNfImkGToYHvpqcvnP3XHpW0h1/Bpx2S2VfCkjMGmer1xafjGkz1xIrkdoDK+KzhK9VhMgMaL1Bb9sERtdVD8+MEaSMStRlBql1j2E3r8jfIOmA8UwncXoOmo044oRRc4kyNDM8WagVoZ1xEOmHgl1BFqYhCw6IZhkPMJkQDlRjQNddVTiQoBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by DS0PR11MB7787.namprd11.prod.outlook.com (2603:10b6:8:de::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:59:59 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:59:59 +0000
Message-ID: <9ce7e56a-5a22-4d85-9127-c8de4709d203@intel.com>
Date: Mon, 7 Dec 2026 16:59:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 11/11] drm/xe/guc: Process VF GuC error state captures
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
 <20261204144712.3520695-24-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-24-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR05CA0010.namprd05.prod.outlook.com
 (2603:10b6:a03:254::15) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|DS0PR11MB7787:EE_
X-MS-Office365-Filtering-Correlation-Id: 89b524f1-43d2-4427-6b88-08df54c69550
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261026135527099003|261026121527099003|56012099006|261026130827099003|261026140227099003|261028144727099003|261022115727099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261021130227099003|261021121427099003|261021135927099003|261021133027099003|261102123227099003|261009223027099003|261009221727099003|261009223327099003|261009221227099003|261009220027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: qEq97iO70ccExkqVT26FUA28V+VhovSosgXFhFF9Lk0K04Lniutk3y7+hGaF/zCkwVYgmw+LmiKxo8P6qWE1PdE7EaVxTVIqp9cPvIIAEYPW8oZwu6eeor43VzdIWrTN8lVWRG/TSVmcLonhMAu4GsXsO7rLyUYDjzkF7fmNsPjCEAUutjvOngX5xgHzEu39Gw8DDucD0ALL2o760se741goMdC6WSui0M0vmaXk7drrK8E+K3grv4jMrBrZnNKN9z63WF45N81taw3iIZF1kh/DtV+BOj+qL2S5usMt7n/hz/QXn2Iol+bhlwRIabcN/ejQky8Vm+OUvJ3EW4v95svAdXnY36vh6l1ORywBTKMNpHmIcZmEjKPVV1+WSZy1QXPyb9WI3tWPKspYk8WZbs54NJSIGQwyFHgY/BIIp5LxD6L6YxKpNPV1o1+MkUQ0z47yClo7a2hWhxVGI7ZxE2QAZ2NwnkmabuRkmvvWrdIuwHD1f2s6rqIMOJElvIF1nrcLU5hT48mLdR9AT92v7RKnSgSbbtVHIk6f64SnhUcRXFMUV0RRSZK+aB7YD2SbojFLIByJxv4GjzSKL4WqMnSk0GnX6xx4hVXNdJSDJ2+EwYk3F+xuIhENgWl+4B9YqjkO/FP7nnFalqq7wIRlDyHIXK13qpCQcGux+pDyXTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026135527099003)(261026121527099003)(56012099006)(261026130827099003)(261026140227099003)(261028144727099003)(261022115727099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021130227099003)(261021121427099003)(261021135927099003)(261021133027099003)(261102123227099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009220027099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cjVTaXBVTTMzQklnUTVMQjl4K0dKRmdkeTZBdVMvSkY1MlQvMXVaU1o3YmZV?=
 =?utf-8?B?V3ZFTnBqU0hXTVZUN0xuemxRRHZlK0Joa0REd3Z6cVVHc1JmK0FPZlVKSW9E?=
 =?utf-8?B?aVBzUE9jRXdBNkYrY2JMckJsWmNBUys0MjVEUm10UVZSZFZDSS9CMXpFM0d2?=
 =?utf-8?B?aHNuK1VaK3lNV2FKNjdabFpQaE1vSW5zVm04TG1WaVlzTmgyNUJ1Z0hmb00v?=
 =?utf-8?B?cFpJUklFUWJiNWs2K21lelFnRmFhQ3hVZ0lFNzVFOFNlMzU3b1JSM1ZFd1lv?=
 =?utf-8?B?SFlQQVRROHFDYlBvT256c0hFVEhsVERYWnFkYVRqL2F1a0FOQ0ZWUEt0dTVp?=
 =?utf-8?B?Znl3N0EzcjJlSUo1K2cvanpjR0JzN0VRSXVpZFRscjJHUFk2UkRuRk5vY1dP?=
 =?utf-8?B?SzYyZnpSaWFpWEp3ZUxyRUNIVEdJTTBrRmcrYnllZEpyK1UzODhZTTNyMzNi?=
 =?utf-8?B?WHdMa0xwcllETjJBKzZjc0xrV2dtM0p6OE15d1k0VURVK1ZYUG8rMktoU3dj?=
 =?utf-8?B?N2FaaVhMNmNoeWtoWXo4T2E2bTJScHB2aVYrd0RiQi9DcG9EdjNhMDlxZHRl?=
 =?utf-8?B?Nng4VkRSK3ozekl0Y3YyZHBEOEsvalN6c1l3TmszU0dEZXZVWXlNSE45aEFt?=
 =?utf-8?B?bElqaVFSdW5EY0ZVOWlka01PMFZjZXRrNWhQZGc4QTBhaU03RThKK0ZMVExK?=
 =?utf-8?B?S2ljMmovektHZTJwa1RIUFVhZmh1bXFSVzZScTRkZDZZcFhocDZicVkvaUdH?=
 =?utf-8?B?SGFBRTZZbHdUM3pXeFZhRVhPZy9rbGtRM3hvQnF6eUFPOTl0NHZMTWNadkRR?=
 =?utf-8?B?NlZwVWtwNFc4a0Z3UzIxL3J5SHpxYzBpNm9hSWZKT3dWVmE4anhPcWxnY0l6?=
 =?utf-8?B?VDd5M2pzS0JCRlU0UWxySTNReTN0WlQxMDBKa1Q2RldqVnNoOUdMOFY0SXhh?=
 =?utf-8?B?VWEvS0FtcC8vNDZMeTNraHlkaXJUaUFJbnZCaVR6YmRDWjRXTzRXaWFtZno0?=
 =?utf-8?B?OHFaazhOMmZxb3dVZ1ZncmU1RldlZFFMM3dlNEJvWnFFTTVWdTFXR3NkdmNW?=
 =?utf-8?B?dEZhSVllYnBkSUpRcjJtU2lJL2FFQ0p3WWlaTjJRU1JDbEJBZnB2d2E0WitB?=
 =?utf-8?B?ay9HQ3VCdUNQSFNGbXlBUUtLbnZwZllsY3lzclNCSlVwT2xBaS9FUlRteEc1?=
 =?utf-8?B?WjdaZVREclgvcWdGZENHejNRM0k3RXFPTHNrMVNLL09RUU8zcVh2QjRWWkhG?=
 =?utf-8?B?bW1EdnJLbHJVcXFOY3hPZklpMEcrUXFmWHY3bWZwWWg1L1pYU2p1eGxpZ1l5?=
 =?utf-8?B?ejlIL1BsOWxZdVhzNXY1RG03MVVtc2FoTVpzSUZQdGMxS2hSVjlVb3JzRTFF?=
 =?utf-8?B?K2swc0tsVk9sOUZVS3pVUDVCTWpTNnZ6SkVLSWFwdjgwSUVZUm1hZFlLRERy?=
 =?utf-8?B?RnhESlA2U1ExNk5JdGpoVUpScjA3VVZGakZaWVllTDNJa0xpZ1ZBY3U5WWtj?=
 =?utf-8?B?SU1VYWxqcHZNeE1XWXlsY0Q1RG9mWjdKYWE4d01VeVFEOGRvaC9qMkVEQlZy?=
 =?utf-8?B?Y3QxL1NpRldpWTJmTSt6OHJOUlY3bTg1SzFGeVhVeVM3VTNwZFF0YVBMNnZ2?=
 =?utf-8?B?a3AvcGVpbjZoTHBnU3p6eGd3MnZIQUdwbkxveVY1OElOT0ZQbGFCYmFjUTg0?=
 =?utf-8?B?djdvU3orVkdleXVsQWFONm9vdUxvUGJLRml5N1E3YjVQTzU4cWdhbHVyZms3?=
 =?utf-8?B?T3BmVGhqK0VqczJXWHppQVYwd2QzRG5qSExsZzFTN0JBS0VIVWx2RXB3RVM4?=
 =?utf-8?B?Uzk4eitKMGFyVmdQbUdkalJyL3ZWUS9ySEdDZTZPaEVwdXZDWjYybSttYnR4?=
 =?utf-8?B?bUZVeC9yUGJ5em1tWUNsNzdUdS9EdkMvclZVOWFFVERvSUZXUHptZkcvYlJM?=
 =?utf-8?B?NzRKU2xsbUFkZWszVXRCa1d1dnlsY0lzOGJkR1piMitmTkpZcy9XOGVSNHNU?=
 =?utf-8?B?emxTZUJvZlRYRHVDUGg0a1dhV3V2L2F6WURENlpoZFRtV2ZXUGgvQytNek9O?=
 =?utf-8?B?QWVhUXo4R0s5ZDBNTW12ZGhrRisxYXdtSFQ1c0FUSEorSGFiR1VjS3hRTmdQ?=
 =?utf-8?B?a3JNSVlsd1NvNUtIc3pwWXVEOUNSSlFLZ3NTNFFyZE5OR29sZFhwNytIay81?=
 =?utf-8?B?YlRqd29FdXREQk5wZlp2TitjNWNKS3pydER6amQwWXMwVi9VVDFJZ2J0UmxB?=
 =?utf-8?B?YnVUdW43UDM1WjJZa3ZuOEVpVTZTTXNYdmo2algxRDl6UzJ2YTI2c2lVc04r?=
 =?utf-8?B?RDQrSUJEU3hWOXdpRVhmTHFVVXpwMXc3V2xZMyt4dzh3OStxNWg4ckR5dzlN?=
 =?utf-8?Q?lk7bIAiuwDMtYkh0=3D?=
X-Exchange-RoutingPolicyChecked: P2CLG4D1enGeLX7liciekGabRFCulfbzbA3mTbKMwA9juK/qc9WBvb3QQuTBlOlQTjHZgsjWXO346rayN9vO1Ay7uPZw+Y0y1vO/QsxLtSbYxL8pKvjNO9Dx+tl5+LKr2L1KFkfjZM9b4KRokbR/CfEslsHFmMUw0bNRRUj7je2Ia1QmmHyupkM1NNpKtglvxdhvzPPYBf3wgaLl7KMyGOMqMBCgnvX6K9Xiei1BUuUlJFh7VYpN2xQTNSK3apYBMMHPqI0H/8YO+c64RcbP/N11MdD9ktpuq4qkJCAzQkbk2HP+eDXZGFMZmgTpLyX5mY6qa+dt39kffxUOIf6bAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 89b524f1-43d2-4427-6b88-08df54c69550
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:59:59.6307 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I7y6sxOohEO96xKq1nMyQKy2S10mopprucAwki+g8OUflmZbncW3PYGbOxUx/rKO9J3o08u6GhMdFijaXTtZvRFz8bnXfxdBD17Y/BhKoIY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7787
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



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> Process the debug error state capture snapshot received from GuC for a VF.
> Initialize the capture preallocated nodes for VFs and allow coredump
> matching and engine snapshot collection to consume captures reported
> for VF queues.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
>   drivers/gpu/drm/xe/abi/guc_log_abi.h | 97 +++++++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_devcoredump.c  |  4 ++
>   drivers/gpu/drm/xe/xe_guc_capture.c  | 76 +++++++++++++++++++---
>   3 files changed, 168 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/abi/guc_log_abi.h b/drivers/gpu/drm/xe/abi/guc_log_abi.h
> index fbf212d59a40..58706b0e80c4 100644
> --- a/drivers/gpu/drm/xe/abi/guc_log_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_log_abi.h
> @@ -9,7 +9,7 @@
>   #include <linux/types.h>
>   
>   /**
> - * DOC: GuC Log buffer Layout
> + * DOC: GuC Log buffer Layout for native / PF
>    *
>    * The in-memory log buffer layout is as follows::
>    *
> @@ -42,6 +42,44 @@
>    *  +===============================+ Total: GUC_LOG_SIZE
>    */
>   
> +/**
> + * DOC: GuC Log buffer and capture dump state Layout for VF
> + *
> + * The in-memory log buffer layout is as follows::
> + *
> + *  +===============================+	      0000h
> + *  |       Debug state header      |		^
> + *  +-------------------------------+ 32B	|
> + *  |                               |           |
> + *  |           Reserved            |		4KB
> + *  |                               |           |
> + *  |                               |		v
> + *  +===============================+ <--- EVENT_DATA_OFFSET
> + *  |                               |		^
> + *  |                               |		|
> + *  |                               |		|
> + *  |     Event logs(raw data)      | EVENT_DATA_BUFFER_SIZE
> + *  |                               |		|
> + *  |                               |		|
> + *  |                               |		v
> + *  +===============================+ Total: GUC_LOG_SIZE
> + *
> + *  +===============================+	      0000h
> + *  |    Crash dump state header    |		^
> + *  +-------------------------------+ 32B	|
> + *  |                               |		|
> + *  |            Reserved           |		4KB
> + *  |                               |		|
> + *  |                               |		v
> + *  +===============================+ <--- STATE_CAPTURE_OFFSET
> + *  |                               |		^
> + *  |                               |		|
> + *  | Error state capture(raw data) | STATE_CAPTURE_BUFFER_SIZE
> + *  |                               |		|
> + *  |                               |		v
> + *  +===============================+ Total: STATE_CAPTURE_SIZE
> + */
> +
>   /* GuC logging buffer types */
>   enum guc_log_type {
>   	GUC_LOG_TYPE_EVENT_DATA,
> @@ -106,4 +144,61 @@ struct guc_log_buffer_state {
>   	u32 version;
>   } __packed;
>   
> +/**
> + * struct guc_debug_snapshot_buffer_state_vf - guc debug capture snapshot
> + *
> + * Below state structure is used for coordination of retrieval of debug state
> + * capture of debug state from GuC firmware. This is a circular buffer where
> + * start_ptr points to the oldest valid byte and end_ptr points to one past
> + * the newest valid byte. In case if the buffer has wrapped around, wrap_offset
> + * indicates the byte offset one past the last valid byte before the wraparound.
> + * The flags field indicates whether the buffer is full or if an overflow has
> + * occurred. The log_entry_version field indicates the version of the log entry
> + * format.
> + */
> +struct guc_debug_snapshot_buffer_state_vf {
> +	/** @marker: buffer state start marker */
> +	u32 marker[2];
> +	/** @version: The version of the this structure */
> +	struct version {
> +		/** @version.minor: Minor version number  */
> +		u32 minor:8;
> +		/** @version.major: Major version number */
> +		u32 major:8;
> +		/** @version.reserved: Reserved for future use */
> +		u32 reserved:16;
> +	} __packed version;
> +	/**
> +	 * @start_ptr: Byte offset of the first (oldest) valid byte of data
> +	 * in the data region.
> +	 */
> +	u32 start_ptr;
> +	/**
> +	 * @end_ptr: Byte offset one past the last (newest) valid byte of data
> +	 * in the data region.
> +	 */
> +	u32 end_ptr;
> +	/** @size: Log buffer size in bytes */
> +	u32 size;
> +	/**
> +	 * @wrap_offset: wraparound offset.
> +	 * Byte offset one past the last valid byte of data before a wraparound.
> +	 * If start_ptr >= end_ptr, the valid data is [start_ptr, wrap_offset)
> +	 * followed by [0, end_ptr).
> +	 */
> +	u32 wrap_offset;
> +	/**
> +	 * @flags: Buffer full or overflow.
> +	 * full: When set, start_ptr == end_ptr means the region is full.
> +	 * When clear, start_ptr == end_ptr means the region is empty.
> +	 * overflow: When set, unread data was overwritten before the snapshot
> +	 * was taken, so data has been lost.
> +	 */
> +	u32 flags;
> +#define	GUC_LOG_BUFFER_STATE_FULL	BIT(0)
> +#define	GUC_LOG_BUFFER_STATE_OVERFLOW	BIT(1)
> +	/** @log_entry_version: The Guc-Log-Entry format version */
> +	u32 log_entry_version;
> +} __packed;
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_devcoredump.c b/drivers/gpu/drm/xe/xe_devcoredump.c
> index 7634246d7725..c9768842c643 100644
> --- a/drivers/gpu/drm/xe/xe_devcoredump.c
> +++ b/drivers/gpu/drm/xe/xe_devcoredump.c
> @@ -678,6 +678,10 @@ static void devcoredump_snapshot(struct xe_devcoredump *coredump,
>   
>   	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
>   
> +	/* We need request GuC log and keep it ready in the buffer */
> +	if (xe_guc_log_vf_supported(&guc->log))
> +		xe_guc_log_vf_request_snapshot(&guc->log);

What happens if a user dumps the debugfs after this completes? If the 
GuC starts overwriting the buffer we might get inconsistent data.

> +
>   	cookie = dma_fence_begin_signalling();
>   
>   	other_gt = gt->tile->media_gt == gt ? gt->tile->primary_gt
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index 7e3b1bb23433..45bbc7cd4893 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -1151,6 +1151,8 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
>   {
>   #define GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX	3
>   
> +	struct iosys_map *src = IS_SRIOV_VF(guc_to_xe(guc)) ?
> +		&guc->ads.bo->vmap : &guc->log.bo->vmap;
>   	int fill_size = 0, tries = GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX;
>   	int copy_size, avail;
>   
> @@ -1175,7 +1177,7 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
>   
>   		/* Only copy to u32 aligned data */
>   		copy_size = avail < bytes_needed ? avail - misaligned : bytes_needed;
> -		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, &guc->log.bo->vmap,
> +		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, src,
>   				   buf->data_offset + buf->rd, copy_size);
>   		buf->rd += copy_size;
>   		fill_size += copy_size;
> @@ -1581,6 +1583,60 @@ static void __guc_capture_process_output(struct xe_guc *guc)
>   	__guc_capture_flushlog_complete(guc);
>   }
>   
> +static void guc_capture_process_output_vf(struct xe_guc *guc)
> +{
> +	struct guc_debug_snapshot_buffer_state_vf log_buf_state_local;
> +	struct xe_uc *uc = container_of(guc, typeof(*uc), guc);
> +	struct __guc_capture_bufstate buf;
> +	u32 log_buf_state_offset;
> +	u32 src_data_offset;
> +	int ret;
> +
> +	log_buf_state_offset = 0;

This is set to zero and never changed. Do we actually need a variable 
for it?

> +	src_data_offset = XE_GUC_LOG_EVENT_DATA_OFFSET;
> +
> +	/*
> +	 * Make a copy of the state structure, inside GuC log buffer
> +	 * (which is uncached mapped), on the stack to avoid reading
> +	 * from it multiple times.
> +	 */
> +	xe_map_memcpy_from(guc_to_xe(guc), &log_buf_state_local, &guc->ads.bo->vmap,
> +			   log_buf_state_offset, sizeof(struct guc_debug_snapshot_buffer_state_vf));
> +
> +	xe_gt_dbg(guc_to_gt(guc),
> +		  "vf log-state: markers = 0x%08x,0x%08x ver = %u.%u start = 0x%08x end = 0x%08x\n",
> +		  log_buf_state_local.marker[0], log_buf_state_local.marker[1],
> +		  log_buf_state_local.version.major, log_buf_state_local.version.minor,
> +		  log_buf_state_local.start_ptr, log_buf_state_local.end_ptr);
> +	xe_gt_dbg(guc_to_gt(guc),
> +		  "size = 0x%08x wrap = 0x%08x flags = 0x%08x logver = 0x%08x\n",
> +		  log_buf_state_local.size, log_buf_state_local.wrap_offset,
> +		  log_buf_state_local.flags, log_buf_state_local.log_entry_version);

This seems a bit too much debug info

> +
> +	/* Overflow and full count are for the dump parser. */
> +	xe_gt_dbg(guc_to_gt(guc), "vf log-state: overflow = %lu full = %lu\n",
> +		  FIELD_GET(GUC_LOG_BUFFER_STATE_FULL, log_buf_state_local.flags),
> +		  FIELD_GET(GUC_LOG_BUFFER_STATE_OVERFLOW, log_buf_state_local.flags));
> +
> +	buf.size = log_buf_state_local.size;
> +	buf.rd = log_buf_state_local.start_ptr;
> +	buf.wr = log_buf_state_local.end_ptr;
> +	buf.data_offset = src_data_offset;
> +
> +	if (!xe_guc_read_stopped(guc)) {
> +		do {
> +			ret = guc_capture_extract_reglists(guc, &buf);
> +			if (ret && ret != -ENODATA)
> +				xe_gt_dbg(guc_to_gt(guc), "Capture extraction failed:%d\n", ret);
> +		} while (ret >= 0);
> +	}
> +
> +	/* Make start_ptr same as end_ptr */
> +	xe_map_wr(guc_to_xe(guc), &guc->ads.bo->vmap,
> +		  log_buf_state_offset + offsetof(struct guc_debug_snapshot_buffer_state_vf,
> +						  start_ptr), u32, log_buf_state_local.end_ptr);
> +}
> +
>   /*
>    * xe_guc_capture_process - Process GuC register captured data
>    * @guc: The GuC object
> @@ -1593,7 +1649,14 @@ static void __guc_capture_process_output(struct xe_guc *guc)
>    */
>   void xe_guc_capture_process(struct xe_guc *guc)
>   {
> -	if (guc->capture)
> +	if (!guc->capture) {
> +		xe_gt_warn(guc_to_gt(guc), "GuC capture not initialized\n");
> +		return;
> +	}
> +
> +	if (IS_SRIOV_VF(guc_to_xe(guc)))
> +		guc_capture_process_output_vf(guc);
> +	else
>   		__guc_capture_process_output(guc);
>   }
>   
> @@ -2024,9 +2087,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
>   	if (!xe_device_uc_enabled(xe))
>   		return NULL;
>   
> -	if (IS_SRIOV_VF(xe))
> -		return NULL;
> -
>   	ss = &xe->devcoredump.snapshot;
>   	if (ss->matched_node && ss->matched_node->source == XE_ENGINE_CAPTURE_SOURCE_GUC)
>   		return ss->matched_node;
> @@ -2079,9 +2139,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q)
>   	enum xe_hw_engine_id id;
>   	u32 adj_logical_mask = q->logical_mask;
>   
> -	if (IS_SRIOV_VF(xe))
> -		return;
> -
>   	for_each_hw_engine(hwe, q->gt, id) {
>   		if (hwe->class != q->hwe->class ||
>   		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {
> @@ -2175,6 +2232,9 @@ int xe_guc_capture_init(struct xe_guc *guc)
>   	INIT_LIST_HEAD(&guc->capture->outlist);
>   	INIT_LIST_HEAD(&guc->capture->cachelist);
>   
> +	if (IS_SRIOV_VF(guc_to_xe(guc)))
> +		guc_capture_create_prealloc_nodes(guc);

This could use a comment to explain why we're doing this here.

Daniele

> +
>   	return 0;
>   }
>   

